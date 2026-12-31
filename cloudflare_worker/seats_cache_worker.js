/**
 * LibSpace — Free Cloudflare Worker Edge Cache for Public `/seats/` Seat Map
 *
 * Eliminates Firestore HTTP 429 quota spikes by caching public Firestore REST
 * responses (library metadata, sections, and seats) at Cloudflare's edge for
 * 45 seconds. 100 public visitors refreshing `/seats/` = 1 Firestore burst per
 * 45s instead of 100 bursts!
 *
 * Deploy (100% Free Tier, 100k req/day):
 *   npx wrangler deploy cloudflare_worker/seats_cache_worker.js --name libspace-seats-cache
 *
 * Usage:
 *   GET https://<your-worker>.workers.dev/seats?project=study-lib-mgmt-2026&lib=aPSMq8xSAjuZQh2fTtuY
 */
const CACHE_TTL_SECONDS = 45;

export default {
  async fetch(request, env, ctx) {
    const url = new URL(request.url);
    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: corsHeaders() });
    }
    if (url.pathname !== '/seats') {
      return new Response('OK', { status: 200, headers: corsHeaders() });
    }

    const projectId = url.searchParams.get('project') || '';
    const libraryId = url.searchParams.get('lib') || '';
    if (!projectId || !libraryId) {
      return jsonResponse({ error: 'Missing project or lib query parameter' }, 400);
    }

    const cache = caches.default;
    const cacheKey = new Request(url.toString(), { method: 'GET' });
    const cached = await cache.match(cacheKey);
    if (cached) {
      return cached;
    }

    const base = `https://firestore.googleapis.com/v1/projects/${encodeURIComponent(projectId)}/databases/(default)/documents/libraries/${encodeURIComponent(libraryId)}`;

    try {
      const [libRes, secRes] = await Promise.all([
        fetch(base),
        fetch(`${base}/sections?pageSize=50`),
      ]);
      if (!libRes.ok) {
        return jsonResponse({ error: 'Upstream Firestore error', status: libRes.status }, libRes.status);
      }

      const libJson = await libRes.json();
      const secJson = secRes.ok ? await secRes.json() : { documents: [] };
      const sections = secJson.documents || [];

      const seatEntries = await Promise.all(
        sections.map(async (sec) => {
          const secId = sec.name.split('/').pop();
          const sRes = await fetch(`${base}/sections/${encodeURIComponent(secId)}/seats?pageSize=300`);
          const sJson = sRes.ok ? await sRes.json() : { documents: [] };
          return [secId, sJson.documents || []];
        })
      );

      const payload = {
        cachedAt: new Date().toISOString(),
        ttlSeconds: CACHE_TTL_SECONDS,
        library: libJson,
        sections,
        seatsBySection: Object.fromEntries(seatEntries),
      };

      const response = new Response(JSON.stringify(payload), {
        status: 200,
        headers: {
          ...corsHeaders(),
          'Content-Type': 'application/json; charset=utf-8',
          'Cache-Control': `public, max-age=${CACHE_TTL_SECONDS}, s-maxage=${CACHE_TTL_SECONDS}`,
        },
      });
      ctx.waitUntil(cache.put(cacheKey, response.clone()));
      return response;
    } catch (err) {
      return jsonResponse({ error: 'Cache worker fetch failed' }, 502);
    }
  },
};

function corsHeaders() {
  return {
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type',
  };
}

function jsonResponse(body, status) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders(), 'Content-Type': 'application/json; charset=utf-8' },
  });
}
