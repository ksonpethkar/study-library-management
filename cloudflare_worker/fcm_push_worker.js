/**
 * StudyHub Free Closed-App FCM HTTP v1 Push Relay (Cloudflare Worker)
 * -------------------------------------------------------------------
 * 100% Free Tier (100,000 requests/day, NO Firebase Blaze upgrade required).
 *
 * Required Cloudflare Worker Secret:
 *   FIREBASE_SERVICE_ACCOUNT_JSON  -> Full JSON from Firebase Console:
 *                                     Project Settings > Service accounts > Generate new private key
 *
 * Optional Secrets / Vars:
 *   PUSH_SHARED_SECRET -> If set, requests must include header `X-Push-Secret`
 *   ALLOWED_ORIGIN     -> CORS origin (default: "*")
 */

const CORS_HEADERS = (env) => ({
  'Access-Control-Allow-Origin': env.ALLOWED_ORIGIN || '*',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, Authorization, X-Push-Secret',
});

let cachedToken = null;
let cachedTokenExpiry = 0;

function base64UrlEncode(input) {
  const bytes = typeof input === 'string' ? new TextEncoder().encode(input) : new Uint8Array(input);
  let binary = '';
  for (let i = 0; i < bytes.byteLength; i++) {
    binary += String.fromCharCode(bytes[i]);
  }
  return btoa(binary).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

function pemToArrayBuffer(pem) {
  const clean = pem
    .replace(/-----BEGIN PRIVATE KEY-----/, '')
    .replace(/-----END PRIVATE KEY-----/, '')
    .replace(/\s+/g, '');
  const binary = atob(clean);
  const bytes = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i++) {
    bytes[i] = binary.charCodeAt(i);
  }
  return bytes.buffer;
}

async function getGoogleAccessToken(serviceAccount) {
  const nowSec = Math.floor(Date.now() / 1000);
  if (cachedToken && cachedTokenExpiry - 60 > nowSec) {
    return cachedToken;
  }

  const header = { alg: 'RS256', typ: 'JWT' };
  const payload = {
    iss: serviceAccount.client_email,
    scope: 'https://www.googleapis.com/auth/firebase.messaging',
    aud: 'https://oauth2.googleapis.com/token',
    iat: nowSec,
    exp: nowSec + 3600,
  };

  const unsignedJwt = `${base64UrlEncode(JSON.stringify(header))}.${base64UrlEncode(JSON.stringify(payload))}`;
  const cryptoKey = await crypto.subtle.importKey(
    'pkcs8',
    pemToArrayBuffer(serviceAccount.private_key),
    { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' },
    false,
    ['sign'],
  );

  const signature = await crypto.subtle.sign(
    'RSASSA-PKCS1-v1_5',
    cryptoKey,
    new TextEncoder().encode(unsignedJwt),
  );
  const signedJwt = `${unsignedJwt}.${base64UrlEncode(signature)}`;

  const tokenRes = await fetch('https://oauth2.googleapis.com/token', {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({
      grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
      assertion: signedJwt,
    }),
  });

  if (!tokenRes.ok) {
    const errText = await tokenRes.text();
    throw new Error(`OAuth token exchange failed (${tokenRes.status}): ${errText}`);
  }

  const tokenJson = await tokenRes.json();
  cachedToken = tokenJson.access_token;
  cachedTokenExpiry = nowSec + (tokenJson.expires_in || 3600);
  return cachedToken;
}

function sanitizeTopic(raw) {
  return String(raw || '').replace(/[^a-zA-Z0-9-_.~%]/g, '_');
}

function resolveTopic(libraryId, targetRole) {
  const safeLib = sanitizeTopic(libraryId);
  const role = String(targetRole || 'all').toLowerCase();
  if (role === 'admin') return `admin-${safeLib}`;
  if (role === 'student') return `student-${safeLib}`;
  return `lib-${safeLib}`;
}

export default {
  async fetch(request, env) {
    const cors = CORS_HEADERS(env);

    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: cors });
    }

    if (request.method !== 'POST') {
      return new Response(JSON.stringify({ ok: false, error: 'Method not allowed' }), {
        status: 405,
        headers: { ...cors, 'Content-Type': 'application/json' },
      });
    }

    // Optional shared secret guard
    if (env.PUSH_SHARED_SECRET) {
      const provided = request.headers.get('X-Push-Secret') || '';
      if (provided !== env.PUSH_SHARED_SECRET) {
        return new Response(JSON.stringify({ ok: false, error: 'Unauthorized' }), {
          status: 401,
          headers: { ...cors, 'Content-Type': 'application/json' },
        });
      }
    }

    if (!env.FIREBASE_SERVICE_ACCOUNT_JSON) {
      return new Response(JSON.stringify({ ok: false, error: 'Missing FIREBASE_SERVICE_ACCOUNT_JSON secret' }), {
        status: 500,
        headers: { ...cors, 'Content-Type': 'application/json' },
      });
    }

    try {
      const body = await request.json();
      const libraryId = String(body.libraryId || '').trim();
      const title = String(body.title || '').trim().slice(0, 140);
      const messageBody = String(body.body || '').trim().slice(0, 400);
      const targetRole = String(body.targetRole || 'admin').trim().toLowerCase();
      const targetToken = body.targetToken ? String(body.targetToken).trim() : '';
      const actionRoute = String(body.actionRoute || '').trim();
      const type = String(body.type || 'general').trim();
      const notificationId = String(body.notificationId || '').trim();

      if (!libraryId || !title || !messageBody) {
        return new Response(JSON.stringify({ ok: false, error: 'libraryId, title, and body are required' }), {
          status: 400,
          headers: { ...cors, 'Content-Type': 'application/json' },
        });
      }

      const serviceAccount = JSON.parse(env.FIREBASE_SERVICE_ACCOUNT_JSON);
      const accessToken = await getGoogleAccessToken(serviceAccount);
      const fcmUrl = `https://fcm.googleapis.com/v1/projects/${serviceAccount.project_id}/messages:send`;

      const message = {
        notification: {
          title,
          body: messageBody,
        },
        android: {
          priority: 'HIGH',
          notification: {
            channel_id: type === 'payment' ? 'payments_channel' : 'general_channel',
            sound: 'default',
          },
        },
        data: {
          libraryId,
          type,
          targetRole,
          actionRoute,
          notificationId,
        },
      };

      if (targetToken) {
        message.token = targetToken;
      } else {
        message.topic = resolveTopic(libraryId, targetRole);
      }

      const fcmRes = await fetch(fcmUrl, {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${accessToken}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ message }),
      });

      const fcmText = await fcmRes.text();
      if (!fcmRes.ok) {
        return new Response(JSON.stringify({ ok: false, status: fcmRes.status, error: fcmText }), {
          status: 502,
          headers: { ...cors, 'Content-Type': 'application/json' },
        });
      }

      return new Response(JSON.stringify({ ok: true, target: targetToken ? 'token' : message.topic }), {
        status: 200,
        headers: { ...cors, 'Content-Type': 'application/json' },
      });
    } catch (err) {
      return new Response(JSON.stringify({ ok: false, error: String(err?.message || err) }), {
        status: 500,
        headers: { ...cors, 'Content-Type': 'application/json' },
      });
    }
  },
};
