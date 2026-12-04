/**
 * Automated Crash Triage & Telegram Alert Script
 * Checks Firestore `system_crashes` for status == 'open' issues,
 * prints structured diagnostics for AI/CI triage, and sends a 1-time Telegram alert per crash.
 */

'use strict';

const admin = require('firebase-admin');

if (!process.env.FIREBASE_SERVICE_ACCOUNT) {
  console.error('FIREBASE_SERVICE_ACCOUNT secret is not configured.');
  process.exit(1);
}

const serviceAccount = JSON.parse(process.env.FIREBASE_SERVICE_ACCOUNT);
admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

const db = admin.firestore();

async function sendTelegramAlert(botToken, chatId, text) {
  if (!botToken || !chatId || !text) return;
  try {
    await fetch(`https://api.telegram.org/bot${botToken}/sendMessage`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        chat_id: chatId,
        text,
        parse_mode: 'HTML',
        disable_web_page_preview: true,
      }),
    });
  } catch (err) {
    console.warn('Telegram send failed (non-fatal):', err?.message || err);
  }
}

async function resolveTelegramConfig(libraryId) {
  const envToken = (process.env.TELEGRAM_BOT_TOKEN || '').trim();
  const envChat = (process.env.TELEGRAM_CHAT_ID || '').trim();
  if (envToken && envChat) return { botToken: envToken, chatId: envChat };

  if (!libraryId) return { botToken: '', chatId: '' };
  try {
    const [commsDoc, secretDoc] = await Promise.all([
      db.collection(`libraries/${libraryId}/settings`).doc('communications').get(),
      db.collection(`libraries/${libraryId}/admin_secrets`).doc('communications').get(),
    ]);
    const enabled = commsDoc.exists && commsDoc.data()?.channels?.telegramEnabled === true;
    if (!enabled || !secretDoc.exists) return { botToken: '', chatId: '' };
    return {
      botToken: (secretDoc.data()?.telegramBotToken || '').trim(),
      chatId: (secretDoc.data()?.telegramChatId || '').trim(),
    };
  } catch (_) {
    return { botToken: '', chatId: '' };
  }
}

async function runCrashTriage() {
  const snap = await db.collection('system_crashes').where('status', '==', 'open').get();
  if (snap.empty) {
    console.log('No open system_crashes found.');
    process.exit(0);
  }

  console.log(`Found ${snap.size} open crash(es):`);
  const nowTs = admin.firestore.FieldValue.serverTimestamp();

  for (const doc of snap.docs) {
    const d = doc.data() || {};
    console.log(JSON.stringify({
      id: doc.id,
      appVersion: d.appVersion,
      buildNumber: d.buildNumber,
      platform: d.platform,
      source: d.source,
      occurrences: d.occurrences,
      userRole: d.userRole,
      libraryId: d.libraryId,
      errorMessage: d.errorMessage,
    }));

    if (!d.notifiedAt) {
      const { botToken, chatId } = await resolveTelegramConfig(d.libraryId);
      if (botToken && chatId) {
        const msg =
          `<b>🚨 New App Crash (${d.platform || 'unknown'} v${d.appVersion || '?'})</b>\n` +
          `<b>ID:</b> <code>${doc.id}</code>\n` +
          `<b>Role:</b> ${d.userRole || 'unknown'} | <b>Count:</b> ${d.occurrences || 1}\n` +
          `<b>Error:</b> ${(d.errorMessage || '').slice(0, 300)}`;
        await sendTelegramAlert(botToken, chatId, msg);
      }
      await doc.ref.set({ notifiedAt: nowTs }, { merge: true });
    }
  }

  process.exit(0);
}

runCrashTriage().catch((err) => {
  console.error('Crash triage FAILED:', err);
  process.exit(1);
});
