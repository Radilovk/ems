import { signToken, sha256Hex, verifyToken } from './crypto.js';
import { sweep } from './sweep.js';
import { resolveEntitlements, PLANS } from './plans.js';
import { catalogSummary, filterMods, filterFeat } from './catalog.js';
import {
  listEmsDevices, addEmsDevice, updateEmsDevice, deleteEmsDevice,
  approvePairedMacs, collectPairedMacs, resolveEmsForLicense, ensureLegacyEmsMigrated,
} from './ems.js';
import { adminHtml } from './admin.js';
import exercisesAdminHtml from './exercises-admin.html';
import exerciseLibrary from '../../branding/exercises/library.json';
import { normalizePick, picksPayload, codeMatches, selectionPayload, APPS, appOf } from './exercises.js';
import { LIMITS, limitsSummary } from './limits.js';
import { handleUnitUpdate, handleUnitPack, handleUnitLog, handleUnitLogRead, adminUnits } from './units.js';
import { handleVrlogPut, handleVrlogGet } from './vrlog.js';
import { handleCertIssue } from './cert.js';
import { brief, BRIEF_MAX_BYTES } from './aibrief.js';
import { coach, workout, command, liveTurn } from './aicoach.js';
import { devlogRow, logDevice } from './devlog.js';
import { decodeAudio, secondsOf, takeSeconds, azureHear, STT_MAX_BYTES, STT_RATE, peakOf, logStt } from './stt.js';
import { cleanText, pickVoice, pickRate, cacheKey, takeChars, usedChars, azureSpeak, FREE_CHARS, STOP_SHARE, isChirp, azureTwin,
  googleSpeak, googleKey } from './tts.js';
import certHtml from '../../branding/certificate/index.html';
import { joinByStudioCode } from './studiojoin.js';
import { handleWiemsUpdate, handleWiemsApk, handleWiemsSeen } from './wiemsapp.js';
import {
  sessionId, validSummary, validRec, putSession, historyJson, SESSION_MAX_BYTES,
} from './history.js';
import {
  cardId, isCardId, normClientKey, validCardData, renderCard, cardGonePage, lookupHash, lookupMatches,
  CARD_MAX_BYTES, CARD_TTL_SEC,
} from './card.js';
import cardTemplate from '../../branding/report/client-card.html';
import reportTemplate from '../../branding/report/session-report.html';
import { renderReport } from './report.js';
import { putPart, listSnaps, getPart, SNAP_PART_MAX } from './snapshot.js';
import { putClients, pullClients, CLIENT_MAX_BYTES, CLIENTS_PUSH_MAX } from './clients.js';
import {
  validMeasure, putMeasures, measuresJson, findBodyCard, MEASURE_MAX_BYTES, MEASURES_PUSH_MAX,
} from './measures.js';
import { putGuest, getGuest, cleanGuestData, withSignUp, guestGonePage } from './guest.js';
import { validReport, putReport, dropReport, reportAt, getReport, REPORT_CSP, REPORT_MAX_CHARS, noReportPage } from './bodyreport.js';
import {
  studioCode, isStudioCode, cleanProfile, publicProfile, allowHit,
  PROFILE_MAX_BYTES, INBOX_KEEP_SEC, INBOX_MAX_PER_STUDIO, INBOX_BATCH, INBOX_TOKEN_MAX_AGE_SEC,
} from './profile.js';
import {
  putUsage, usageFilter, queryUsage, usageCsv, keyOk, newUsageKey, KEY_FAILS_PER_HOUR, USAGE_MAX_BYTES, STUDIO_MAX_DAYS,
} from './usage.js';
import {
  helloHeadset, headsetFor, putVrUsage, vrFilter, queryVr, listHeadsets, vrCsv, VR_HEADSET_RE, VR_MAX_BYTES,
} from './vrusage.js';
import { ACTIVITY_MAX_BYTES, ACTIVITY_KEEP_SEC, ACTIVITY_BATCH, cleanActivity, todayHints, isDay } from './activity.js';
import {
  now, normKey, normDevice, normMacList, parseMacList,
  parseTokenBody, parseTokenLic, isHttpsUrl,
  generateLicenseKey, generateLicenseId, activationStale,
  encryptLicenseKey, decryptLicenseKey,
} from './utils.js';

const JSON_HEADERS = { 'Content-Type': 'application/json; charset=utf-8' };
// /v1/card/find is called from the client's browser (the booking PWA on another origin)
const CORS_HEADERS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type',
  'Access-Control-Max-Age': '86400',
};

function cors(res) {
  for (const [k, v] of Object.entries(CORS_HEADERS)) res.headers.set(k, v);
  return res;
}

export default {
  async scheduled(event, env, ctx) {
    ctx.waitUntil(sweep(env));
  },

  async fetch(request, env, ctx) {
    const url = new URL(request.url);
    const path = url.pathname;

    try {
      if (path === '/health') return json({ ok: true, service: 'xems-license', ts: now() });

      if (path === '/v1/license/activate' && request.method === 'POST') {
        return handleActivate(request, env);
      }
      if (path === '/v1/license/refresh' && request.method === 'POST') {
        return handleRefresh(request, env);
      }
      if (path === '/v1/license/auto' && request.method === 'POST') {
        return handleAuto(request, env);
      }
      if (path === '/v1/app/update' && request.method === 'GET') {
        return handleUpdate(url, env, ctx);
      }
      if (path === '/v1/exercises/selection' && (request.method === 'GET' || request.method === 'OPTIONS')) {
        return handleSelection(request, env);
      }
      if (path === '/v1/exercises' && request.method === 'GET') {
        return handleExercises(env);
      }
      if (path === '/v1/catalog' && request.method === 'GET') {
        return json({ ok: true, ...catalogSummary() });
      }

      if (path === '/v1/ai/brief' && request.method === 'POST') {
        return handleAiBrief(request, env);
      }
      if (path === '/v1/tts' && request.method === 'POST') {
        return handleTts(request, env, ctx);
      }
      if (path === '/v1/stt' && request.method === 'POST') {
        return handleStt(request, env);
      }
      if (path === '/v1/devlog' && request.method === 'POST') {
        return handleDevlog(request, env);
      }
      if (path === '/v1/stt/selftest' && request.method === 'GET') {
        return handleSttSelftest(request, env);
      }
      if (path === '/v1/card' && request.method === 'POST') {
        return handleCardPut(request, env);
      }
      if (path === '/v1/card/find') {
        if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: CORS_HEADERS });
        if (request.method === 'POST') return handleCardFind(request, env);
      }
      if (path === '/v1/session' && request.method === 'POST') {
        return handleSessionPut(request, env);
      }
      if (path === '/v1/measures' && request.method === 'POST') {
        return handleMeasuresPut(request, env);
      }
      // A tablet's whole data for another tablet of the studio (src/snapshot.js, docs/xems-tablet-transfer.md)
      if (path === '/v1/snapshot/put' && request.method === 'POST') return handleSnapshot(request, env, 'put');
      if (path === '/v1/snapshot/list' && request.method === 'POST') return handleSnapshot(request, env, 'list');
      if (path === '/v1/snapshot/get' && request.method === 'POST') return handleSnapshot(request, env, 'get');
      if (path === '/v1/measures/report' && request.method === 'POST') {
        return handleReportPut(request, env);
      }
      if (path === '/v1/guest/report' && request.method === 'POST') {
        return handleGuestPut(request, env);
      }
      if (path.startsWith('/v1/guest/')) {
        if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: CORS_HEADERS });
        if (request.method === 'GET') return handleGuestData(request, env, path.slice('/v1/guest/'.length));
      }
      if (path.startsWith('/v1/history/')) {
        if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: CORS_HEADERS });
        if (request.method === 'GET') return handleHistory(request, env, ctx, path.slice('/v1/history/'.length));
      }
      if (path.startsWith('/r/') && request.method === 'GET') {
        return serveReport(path.slice(3));
      }
      if (path.startsWith('/g/') && request.method === 'GET') {
        return serveGuest(request, env, path.slice(3));
      }
      if (path.startsWith('/b/') && request.method === 'GET') {
        return serveBodyReport(request, env, path.slice(3));
      }
      if (path.startsWith('/c/') && request.method === 'GET') {
        return serveCard(request, env, ctx, path.slice(3));
      }
      if (path === '/v1/profile/find') {
        if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: CORS_HEADERS });
        if (request.method === 'POST') return handleProfileFind(request, env);
      }
      if (path === '/v1/profile') {
        if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: CORS_HEADERS });
        if (request.method === 'POST') return handleProfile(request, env);
      }
      if (path === '/v1/clients' && request.method === 'POST') {
        return handleClientsPut(request, env);
      }
      if (path === '/v1/activity' && request.method === 'POST') {
        return handleActivityPut(request, env);
      }
      if (path === '/v1/inbox' && request.method === 'POST') {
        return handleInbox(request, env);
      }

      // The XBody unit's mod (xems-net): only when a trainer asks on the unit — update check, its pack, a log.
      if (path === '/v1/unit/update' && request.method === 'GET') return handleUnitUpdate(url, env);
      if (path === '/v1/unit/pack' && request.method === 'GET') return handleUnitPack(url, env);
      // The WiEMS tablet app's self-update from the repo's main (src/wiemsapp.js).
      if (path === '/v1/wiems/update' && request.method === 'GET') return handleWiemsUpdate(url, fetch, env, request);
      if (path === '/v1/wiems/seen' && request.method === 'GET') return handleWiemsSeen(env, url);
      if (path === '/v1/wiems/apk' && request.method === 'GET') return handleWiemsApk();
      if (path.startsWith('/v1/unit/log/') && request.method === 'GET') {
        return handleUnitLogRead(env, url, path.slice('/v1/unit/log/'.length));
      }
      if (path === '/v1/unit/log' && request.method === 'POST') {
        return handleUnitLog(request, env, url, (k, max, sec) => rateLimit(env, k, max, sec));
      }
      // The machine's use for the studio's accounting (src/usage.js, src/vrusage.js): append-only.
      if (path === '/v1/usage' && request.method === 'POST') return handleUsagePut(request, env);
      if (path === '/v1/usage/studio' && request.method === 'GET') return handleUsageStudio(request, env, url);
      if (path === '/v1/vr/hello' && request.method === 'POST') {
        return handleVrHello(request, env, (k, max, sec) => rateLimit(env, k, max, sec));
      }
      if (path === '/v1/vr/usage' && request.method === 'POST') return handleVrUsage(request, env);
      // The VR game's leg recordings, under a code the player passes on (src/vrlog.js).
      if (path === '/v1/vrlog' && request.method === 'POST') {
        return handleVrlogPut(request, env, url, (k, max, sec) => rateLimit(env, k, max, sec));
      }
      if (path.startsWith('/v1/vrlog/') && request.method === 'GET') return handleVrlogGet(env, path.slice('/v1/vrlog/'.length));

      // Trainer certificate: the page, and its serial number (src/cert.js).
      if ((path === '/cert' || path === '/cert/') && request.method === 'GET') {
        return new Response(certHtml, { headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'public, max-age=300', 'X-Robots-Tag': 'noindex' } });
      }
      if (path === '/v1/cert' && request.method === 'POST') {
        return handleCertIssue(request, env, (k, max, sec) => rateLimit(env, k, max, sec));
      }

      if (path.startsWith('/releases/')) {
        return serveRelease(request, env, path);
      }

      if (path === '/admin' || path === '/admin/') {
        return adminPage(env);
      }
      if (path === '/admin/exercises' || path === '/admin/exercises/') {
        return new Response(exercisesAdminHtml, { headers: { 'Content-Type': 'text/html; charset=utf-8' } });
      }
      if (path === '/admin/exercises/library.json') {
        return json(exerciseLibrary);
      }
      if (path === '/admin/api/exercises' || path === '/admin/api/exercises/set') {
        return exercisesApi(request, env, path);
      }
      if (path.startsWith('/admin/api/')) {
        return adminApi(request, env, path);
      }

      return json({ ok: false, error: 'not_found' }, 404);
    } catch (e) {
      console.error(e);
      return json({ ok: false, error: 'internal' }, 500);
    }
  },
};

// ─── Public API ───────────────────────────────────────────────────────────────

async function handleActivate(request, env) {
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!(await rateLimit(env, `activate:ip:${ip}`, LIMITS.activatePerMinutePerIp, 60))) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many attempts' }, 429);
  }

  const body = await readJsonBody(request);
  if (!body) return err('invalid_request', 'Invalid JSON body');

  const key = normKey(body.key);
  const deviceId = normDevice(body.device_id);
  if (!key || !deviceId || deviceId.length !== 16) {
    return err('invalid_request', 'Missing or invalid key or device_id');
  }

  if (!(await rateLimit(env, `activate:dev:${deviceId}`, LIMITS.activatePerDayPerDevice, 86400))) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many attempts for this device' }, 429);
  }

  // The admin password typed on a tablet (Достъп и лиценз): one credential for everything. It approves the tablet
  // into the owner's studio when it waits (or is new) and opens its setup — no admin panel needed.
  if (isAdminPassword(env, body.key)) {
    let act = await env.DB.prepare(
      "SELECT * FROM activations WHERE device_id = ? AND status IN ('active', 'pending') ORDER BY (status = 'active') DESC LIMIT 1",
    ).bind(deviceId).first();
    const ts = now();
    if (act && act.status === 'active') {
      await env.DB.prepare('UPDATE activations SET setup = 1, last_seen = ? WHERE license_id = ? AND device_id = ?')
        .bind(ts, act.license_id, deviceId).run();
    } else {
      if (!env.OWNER_LICENSE) return err('unknown', 'No owner license');
      await env.DB.prepare("DELETE FROM activations WHERE device_id = ? AND status = 'pending'").bind(deviceId).run();
      await env.DB.prepare(
        `INSERT OR REPLACE INTO activations (license_id, device_id, device_model, android, app_version, app_code, lang, first_seen, last_seen, status, ems_local, setup)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'active', ?, 1)`,
      ).bind(
        env.OWNER_LICENSE, deviceId, body.device_model || '', body.android || 0,
        body.app_version || '', body.app_code || 0, body.lang || 'bg', ts, ts, JSON.stringify(normMacList(body.ems_local)),
      ).run();
      act = { license_id: env.OWNER_LICENSE };
    }
    const owned = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(act.license_id).first();
    if (!owned) return err('unknown', 'No license for this device');
    await audit(env, 'admin_on_tablet', owned.id, deviceId, null);
    return json({
      ok: true, token: await mintToken(env, owned, deviceId), phase: 'setup', setup_code: true,
      studio: await ensureStudioCode(env, owned),
    });
  }

  // the studio's id on XB-Studio typed instead of a key (e.g. "ergoline"): the studio's own licence, the tablet on it
  const joined = await joinByStudioCode(env, body, deviceId, { studioById, mintToken, touchActivation, audit, uniqueLicenseId, json, err });
  if (joined) return joined;

  const keyHash = await sha256Hex(key);
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE key_hash = ?').bind(keyHash).first();
  if (!lic) return err('invalid_key', 'License key not found');
  if (lic.status === 'disabled' || lic.status === 'revoked') return err('disabled', 'License disabled');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');

  const existing = await env.DB.prepare(
    'SELECT * FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(lic.id, deviceId).first();

  let setup = 0;
  if (existing) {
    if (existing.status === 'pending') {
      // the key is the customer's own: the waiting row becomes this licence's tablet
      await env.DB.prepare("UPDATE activations SET status = 'active' WHERE license_id = ? AND device_id = ?")
        .bind(lic.id, deviceId).run();
    } else if (existing.status !== 'active') {
      return err('revoked', 'Device removed');
    }
    await touchActivation(env, existing, body);
    setup = body.setup_done ? 0 : (existing.setup || 0);
  } else {
    const active = await env.DB.prepare(
      "SELECT COUNT(*) AS n FROM activations WHERE license_id = ? AND status = 'active'",
    ).bind(lic.id).first();
    if ((active?.n || 0) >= lic.max_devices) {
      return err('device_limit', 'Maximum devices reached');
    }
    const ts = now();
    await env.DB.prepare(
      `INSERT INTO activations (license_id, device_id, device_model, android, app_version, app_code, lang, first_seen, last_seen, status, ems_local, setup)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'active', ?, ?)`,
    ).bind(
      lic.id, deviceId, body.device_model || '', body.android || 0,
      body.app_version || '', body.app_code || 0, body.lang || 'bg', ts, ts,
      JSON.stringify(normMacList(body.ems_local)), 0,
    ).run();
    // a key typed on a tablet that was waiting for approval: the waiting row is not needed any more
    await env.DB.prepare("DELETE FROM activations WHERE device_id = ? AND status = 'pending' AND license_id != ?")
      .bind(deviceId, lic.id).run();
  }

  const token = await mintToken(env, lic, deviceId);
  await audit(env, 'activate', lic.id, deviceId, body.device_model);
  return json({ ok: true, token, phase: setup ? 'setup' : 'locked' });
}

/**
 * A tablet without a license asks by its own id (stable across a reinstall):
 * - it already has an active activation → that license again (reinstall keeps everything);
 * - it was removed in the admin panel → stays locked;
 * - pending (new, not approved yet) → still waiting;
 * - new → waits for the admin (Таблети → Одобри, with the studio it belongs to). Until then it runs the base
 *   app: no modules, no client data. (Before 1.1.329 a new device joined OWNER_LICENSE at once — anyone could
 *   mint the owner's token and read every client.)
 */
async function handleAuto(request, env) {
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!(await rateLimit(env, `activate:ip:${ip}`, LIMITS.activatePerMinutePerIp, 60))) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many attempts' }, 429);
  }
  const body = await readJsonBody(request);
  if (!body) return err('invalid_request', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  if (!deviceId || deviceId.length !== 16) return err('invalid_request', 'Missing or invalid device_id');
  if (!(await rateLimit(env, `activate:dev:${deviceId}`, LIMITS.activatePerDayPerDevice, 86400))) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many attempts for this device' }, 429);
  }

  const act = await env.DB.prepare(
    "SELECT * FROM activations WHERE device_id = ? ORDER BY (status = 'active') DESC, last_seen DESC LIMIT 1",
  ).bind(deviceId).first();
  if (act && act.status === 'pending') return err('pending', 'Waiting for approval');
  if (act && act.status !== 'active') return err('revoked', 'Device locked');
  if (!act) {
    // parked under the owner's licence (the activation needs one) until the admin approves it and picks the studio
    if (!env.OWNER_LICENSE) return err('unknown', 'No license for this device');
    const ts = now();
    await env.DB.prepare(
      `INSERT OR IGNORE INTO activations (license_id, device_id, device_model, android, app_version, app_code, lang, first_seen, last_seen, status, ems_local, setup)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'pending', ?, ?)`,
    ).bind(
      env.OWNER_LICENSE, deviceId, body.device_model || '', body.android || 0,
      body.app_version || '', body.app_code || 0, body.lang || 'bg', ts, ts,
      JSON.stringify(normMacList(body.ems_local)), body.setup ? 1 : 0,
    ).run();
    await audit(env, 'auto_pending', env.OWNER_LICENSE, deviceId, body.device_model);
    return err('pending', 'Waiting for approval');
  }

  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(act.license_id).first();
  if (!lic) return err('unknown', 'No license for this device');
  if (lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License disabled');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');

  // the server's phase: the setup is open only when the admin opened it (approval, setup code, admin panel)
  const phase = phaseAfter(act, body);
  // no audit row per call: /auto runs at every app start
  await touchActivation(env, act, { ...body, ems_local: undefined });
  const token = await mintToken(env, lic, deviceId);
  return json({ ok: true, token, phase, studio: await ensureStudioCode(env, lic), app_latest: await latestFor(env, body.app_code) });
}

/**
 * The newest stable XEMS this tablet may install (0 = none newer). Sent with the licence answer, so the tablet
 * does not ask /v1/app/update on its own — only when there is something to download.
 */
async function latestFor(env, appCode) {
  const code = parseInt(appCode || 0, 10) || 0;
  try {
    const rel = await env.DB.prepare(
      `SELECT version_code FROM releases
       WHERE channel = 'stable' AND version_code > ? AND (min_code IS NULL OR min_code <= ?)
       ORDER BY version_code DESC LIMIT 1`,
    ).bind(code, code).first();
    return rel ? rel.version_code : 0;
  } catch {
    return -1;                                  // unknown: the tablet asks the usual way
  }
}

async function handleRefresh(request, env) {
  const body = await readJsonBody(request);
  if (!body) return err('unknown', 'Invalid JSON body');

  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || deviceId.length !== 16) return err('unknown', 'Invalid token');

  // Token must belong to this device — prevents replay with stolen token payload.
  if (normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Token device mismatch');

  if (!allowHit(`refresh:dev:${deviceId}`, LIMITS.refreshPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many refresh attempts' }, 429);
  }
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');

  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');

  const act = await env.DB.prepare(
    'SELECT * FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');

  if (activationStale(act, body, now())) await touchActivation(env, act, body);
  const newToken = await mintToken(env, lic, deviceId);
  return json({
    ok: true, token: newToken, phase: phaseAfter(act, body),
    studio: await ensureStudioCode(env, lic), app_latest: await latestFor(env, body.app_code),
    reporting: act.reporting ? 1 : 0,
    deepwave: act.deepwave >= 1 && act.deepwave <= 3 ? act.deepwave : 0,
  });
}

// ─── The machine's use (src/usage.js, src/vrusage.js) ─────────────────────────

/** POST {token, device_id, rows:[…]} → {ok, stored, reporting}. A tablet's procedures, about once a day. */
async function handleUsagePut(request, env) {
  const body = await readJsonBody(request, USAGE_MAX_BYTES);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  if (!allowHit(`usage:dev:${deviceId}`, LIMITS.usagePerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many' }, 429);
  }
  // an expired or stopped license still reports what was done: the log is the studio's accounting, not a feature
  const act = await env.DB.prepare('SELECT status, reporting FROM activations WHERE license_id = ? AND device_id = ?')
    .bind(licId, deviceId).first();
  if (!act) return err('revoked', 'Device removed');
  const stored = await putUsage(env.DB, licId, deviceId, body.rows, now(), Date.now());
  return json({ ok: true, stored, reporting: act.reporting ? 1 : 0 });
}

/**
 * The booking server (aidiet, the studio's admin) reads its studio's use: GET /v1/usage/studio?studio=<code>&from&to
 * with `Authorization: Bearer <the studio's report code>` (licenses.usage_key, shown in the XEMS admin and typed once
 * into the studio's settings). After KEY_FAILS_PER_HOUR wrong codes for a studio it is closed for the hour.
 */
async function handleUsageStudio(request, env, url) {
  const auth = (request.headers.get('Authorization') || '').replace(/^Bearer\s+/i, '').trim().toUpperCase();
  const code = String(url.searchParams.get('studio') || '').toLowerCase();
  if (!isStudioCode(code)) return err('bad_request', 'studio');
  const failKey = `usagestudio:fail:${code}`;
  const fails = await env.DB.prepare('SELECT count, window_start FROM rate_limits WHERE key = ?').bind(failKey).first();
  if (fails && now() - fails.window_start < 3600 && fails.count >= KEY_FAILS_PER_HOUR) {
    return json({ ok: false, error: 'rate_limit' }, 429);
  }
  const lic = await env.DB.prepare('SELECT id, usage_key FROM licenses WHERE studio_code = ?').bind(code).first();
  if (!lic || !keyOk(auth, lic.usage_key || '')) {
    await rateLimit(env, failKey, KEY_FAILS_PER_HOUR, 3600);
    return json({ ok: false, error: lic ? 'unauthorized' : 'not_found' }, lic ? 401 : 404);
  }
  const q = new URLSearchParams(url.searchParams);
  q.set('lic', lic.id);
  q.delete('dev');
  q.set('tests', '1');
  const f = usageFilter(q);
  if (f.from === null || f.to === null || f.to - f.from > STUDIO_MAX_DAYS * 86400000) return err('bad_request', 'range');
  const vq = new URLSearchParams({ lic: lic.id, from: q.get('from'), to: q.get('to') });
  const [u, v] = await Promise.all([queryUsage(env.DB, f), queryVr(env.DB, vrFilter(vq))]);
  return json({ ok: true, usage: u.rows, vr: v.rows });
}

/** POST {id, model, serial, agent} → {ok, key}. The VR agent's first run. */
async function handleVrHello(request, env, limit) {
  const body = await readJsonBody(request, 4096);
  if (!body) return err('unknown', 'Invalid JSON body');
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!(await limit(`vrhello:${ip}`, 10, 3600))) return json({ ok: false, error: 'rate_limit' }, 429);
  const r = await helloHeadset(env.DB, body, now());
  if (r.error) return err('bad_request', r.error);
  return json({ ok: true, key: r.key });
}

/** POST {id, key, rows:[{kind, id, end, pkg?, label?}], covered, gap?, agent} → {ok, stored}. */
async function handleVrUsage(request, env) {
  const body = await readJsonBody(request, VR_MAX_BYTES);
  if (!body) return err('unknown', 'Invalid JSON body');
  if (!allowHit(`vrusage:${String(body.id).slice(0, 16)}`, LIMITS.usagePerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit' }, 429);
  }
  const h = await headsetFor(env.DB, body.id, body.key);
  if (!h) return json({ ok: false, error: 'unknown_headset' }, 401);
  const stored = await putVrUsage(env.DB, h, body, now(), Date.now());
  return json({ ok: true, stored });
}

// ─── Client card (a phone page the studio sends to its client) ───────────────

/** POST {token, device_id, client_key, data} → {ok, url}. Same client → same link, new data. */
/**
 * The coach's voice (src/tts.js): POST {token, device_id, text, voice?} → raw 24 kHz 16-bit mono PCM, streamed as
 * Azure makes it; a phrase made before comes from the cache (no characters counted). 429 tts_quota near the month's
 * free characters: the tablet speaks with its own engine.
 */
async function handleTts(request, env, ctx) {
  const body = await readJsonBody(request, 4096);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const text = cleanText(body.text);
  if (!text && body.usage !== true) return err('bad_request', 'text');
  const voice = pickVoice(body.voice, env);
  const rate = pickRate(body.rate);
  // the tablet's settings ask only how much is used this month (no text, nothing spoken)
  if (body.usage === true) {
    const limit = Math.floor((Number(env.TTS_FREE_CHARS) || FREE_CHARS) * STOP_SHARE);
    return json({ ok: true, used: await usedChars(env), limit });
  }
  const key = new Request(await cacheKey(voice, text, rate));
  const cache = caches.default;
  const hit = await cache.match(key);
  if (hit) {
    return new Response(hit.body, { headers: { 'Content-Type': 'audio/L16; rate=24000', 'X-Tts': 'cache', 'X-Voice': voice } });
  }
  if (!allowHit(`tts:dev:${deviceId}`, LIMITS.ttsPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many requests' }, 429);
  }
  // Chirp 3 HD (Google): the whole phrase at once (no streaming); any failure → the same words by Microsoft's voice
  let voiceUsed = voice;
  if (isChirp(voice)) {
    const g = googleKey(env) ? await takeChars(env, text.length, Date.now(), true) : { ok: false };
    if (g.ok) {
      try {
        const pcm = await googleSpeak(env, text, voice, fetch, rate);
        ctx?.waitUntil?.(cache.put(key, new Response(pcm.slice(), {
          headers: { 'Content-Type': 'audio/L16; rate=24000', 'Cache-Control': 'public, max-age=31536000' },
        })).catch(() => {}));
        return new Response(pcm, { headers: { 'Content-Type': 'audio/L16; rate=24000', 'X-Tts': 'google', 'X-Voice': voice,
          'X-Tts-Used': String(g.used), 'X-Tts-Limit': String(g.limit) } });
      } catch (e) {
        console.warn('chirp', String(e?.message || e).slice(0, 80));
      }
    }
    voiceUsed = azureTwin(voice);
  }
  const quota = await takeChars(env, text.length);
  if (!quota.ok) return json({ ok: false, error: 'tts_quota', used: quota.used, limit: quota.limit }, 429);
  let res;
  try {
    res = await azureSpeak(env, text, voiceUsed, fetch, rate);
  } catch (e) {
    return json({ ok: false, error: 'tts_unavailable', message: String(e?.message || e).slice(0, 80) }, 503);
  }
  if (!res.ok || !res.body) {
    return json({ ok: false, error: 'tts_unavailable', message: `azure ${res.status}` }, 503);
  }
  // to the tablet as it comes, and a copy into the cache (a year: the same words, the same sound)
  // a Chirp phrase said by Microsoft's stand-in is not kept under the Chirp voice (the next time Google says it)
  if (voiceUsed !== voice) {
    return new Response(res.body, { headers: { 'Content-Type': 'audio/L16; rate=24000', 'X-Tts': 'azure', 'X-Voice': voiceUsed,
      'X-Tts-Used': String(quota.used), 'X-Tts-Limit': String(quota.limit) } });
  }
  const [toTablet, toCache] = res.body.tee();
  ctx?.waitUntil?.(cache.put(key, new Response(toCache, {
    headers: { 'Content-Type': 'audio/L16; rate=24000', 'Cache-Control': 'public, max-age=31536000' },
  })).catch(() => {}));
  return new Response(toTablet, { headers: { 'Content-Type': 'audio/L16; rate=24000', 'X-Tts': 'azure', 'X-Voice': voice,
    'X-Tts-Used': String(quota.used), 'X-Tts-Limit': String(quota.limit) } });
}

/**
 * A device's diagnostic log (src/devlog.js): POST {token, device_id, kind: "scale", text} → {ok}. Licensed tablets
 * only, a few a minute.
 */
async function handleDevlog(request, env) {
  const body = await readJsonBody(request, 80000);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  if (!tokenBody?.lic || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const row = devlogRow(body);
  if (!row) return err('bad_request', 'kind / text');
  if (!allowHit(`devlog:${deviceId}`, 6, 60, now())) return json({ ok: false, error: 'rate_limit' }, 429);
  try {
    await logDevice(env, deviceId, row);
  } catch (e) {
    return json({ ok: false, error: 'unavailable' }, 503);
  }
  return json({ ok: true });
}

/**
 * The trainer's words as text (src/stt.js): POST {token, device_id, audio: base64 16 kHz 16-bit mono PCM} →
 * {ok, text}. 429 stt_quota near the month's free audio: the tablet uses the system recognizer.
 */
async function handleStt(request, env) {
  const body = await readJsonBody(request, Math.ceil(STT_MAX_BYTES / 3) * 4 + 4096);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const pcm = decodeAudio(body.audio);
  if (!pcm) return err('bad_request', 'audio');
  if (!allowHit(`stt:dev:${deviceId}`, LIMITS.sttPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many requests' }, 429);
  }
  const quota = await takeSeconds(env, secondsOf(pcm));
  const row = { device: deviceId, seconds: Math.round(pcm.length / (STT_RATE * 2) * 10) / 10, peak: peakOf(pcm) };
  if (!quota.ok) {
    await logStt(env, { ...row, status: 'quota' });
    return json({ ok: false, error: 'stt_quota', used: quota.used, limit: quota.limit }, 429);
  }
  const t0 = Date.now();
  let r;
  try {
    r = await azureHear(env, pcm, fetch);
  } catch (e) {
    await logStt(env, { ...row, status: 'error', text: String(e?.message || e), ms: Date.now() - t0 });
    return json({ ok: false, error: 'stt_unavailable', message: String(e?.message || e).slice(0, 80) }, 503);
  }
  await logStt(env, { ...row, status: r.ok ? (r.text ? 'text' : 'nothing') : `azure ${r.status} ${r.why || ''}`.trim(),
    text: r.text || '', ms: Date.now() - t0 });
  if (!r.ok) return json({ ok: false, error: 'stt_unavailable', message: `azure ${r.status}` }, 503);
  return json({ ok: true, text: r.text, used: quota.used, limit: quota.limit });
}

/**
 * The cloud ear checked end to end without a tablet: Microsoft's voice says "Окей треньор, пауза" (16 kHz) and the same
 * Azure speech-to-text the tablets use writes it down. GET → {ok, text, ms}. 3 a minute (it spends a few seconds of the
 * month's free audio and ~20 characters of the voice).
 */
async function handleSttSelftest(request, env) {
  const ip = request.headers.get('cf-connecting-ip') || 'x';
  if (!allowHit(`stt:selftest:${ip}`, 3, 60, now())) return json({ ok: false, error: 'rate_limit' }, 429);
  const phrase = 'Окей треньор, пауза.';
  try {
    const res = await azureSpeak(env, phrase, 'bg-BG-BorislavNeural', fetch, 'normal', 'raw-16khz-16bit-mono-pcm');
    if (!res.ok) return json({ ok: false, error: `tts ${res.status}` }, 503);
    const pcm = new Uint8Array(await res.arrayBuffer());
    const t0 = Date.now();
    const r = await azureHear(env, pcm, fetch);
    await logStt(env, { device: 'selftest', seconds: Math.round(pcm.length / 3200) / 10, peak: peakOf(pcm),
      status: r.ok ? (r.text ? 'text' : 'nothing') : `azure ${r.status} ${r.why || ''}`.trim(), text: r.text || '',
      ms: Date.now() - t0 });
    return json({ ok: r.ok, said: phrase, text: r.text || '', status: r.status || 200, ms: Date.now() - t0 });
  } catch (e) {
    return json({ ok: false, error: String(e?.message || e).slice(0, 120) }, 503);
  }
}

/**
 * How long each AI answer took (owner, 2026-11-29: "the dialogue answers very slowly"): one row per answer in ai_log —
 * kind, the route (fast / careful / command / cache), the model, ms, words asked. No text is kept. Best effort.
 */
async function aiDone(env, body, deviceId, t0, r, response) {
  const ms = Date.now() - t0;
  try {
    const live = body?.context?.session === 'RUNNING' ? 1 : 0;
    const what = r.command && !r.coach ? 'command' : String(body.kind || 'brief');
    const words = String(body.text || '').trim().split(/\s+/).filter(Boolean).length;
    await env.DB.prepare('INSERT INTO ai_log (ts, device, kind, live, route, model, ms, words) VALUES (?, ?, ?, ?, ?, ?, ?, ?)')
      .bind(Math.floor(t0 / 1000), String(deviceId || '').slice(0, 40), what.slice(0, 20), live,
        String(r.route || '').slice(0, 20), String(r.model || '').slice(0, 60), ms, words).run();
    if (Math.random() < 0.05) {
      await env.DB.prepare('DELETE FROM ai_log WHERE ts < ?').bind(Math.floor(t0 / 1000) - 14 * 86400).run();
    }
  } catch {
    // the table not migrated yet: the answer still goes out
  }
  response.headers.set('Server-Timing', `ai;dur=${ms}`);
  return response;
}

/** The AI layer over the planner (docs/xems-ai-brief.md): the trainer's text → a validated patch of its inputs. */
async function handleAiBrief(request, env) {
  const body = await readJsonBody(request, BRIEF_MAX_BYTES);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  if (typeof body.text !== 'string' || !body.text.trim()) return err('bad_request', 'text');
  if (!allowHit(`brief:dev:${deviceId}`, LIMITS.briefPerMinutePerDevice, 60, now())
      || !(await rateLimit(env, `brief:lic:${licId}`, LIMITS.briefPerDayPerLicense, 86400))) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many requests' }, 429);
  }
  const lic = await env.DB.prepare('SELECT status, expires_at FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const t0 = Date.now();
  try {
    if (body.kind === 'command') {
      const r = await command(env, body);
      return aiDone(env, body, deviceId, t0, r, json({ ok: true, model: r.model, command: r.command }));
    }
    if (body.kind === 'workout') {
      const r = await workout(env, body);
      return aiDone(env, body, deviceId, t0, r, json({ ok: true, model: r.model, coach: r.coach }));
    }
    if (body.kind === 'coach' && body.reader === true && body.context && body.context.session === 'RUNNING') {
      // one round trip for a live phrase (1.1.558): the cheap reader, then the coach only if it is not a command
      const r = await liveTurn(env, body);
      if (r.command) return aiDone(env, body, deviceId, t0, r, json({ ok: true, model: r.model, command: r.command }));
      return aiDone(env, body, deviceId, t0, r, json({ ok: true, model: r.model, coach: r.coach }));
    }
    if (body.kind === 'coach') {
      const r = await coach(env, body);
      return aiDone(env, body, deviceId, t0, r, json({ ok: true, model: r.model, coach: r.coach }));
    }
    const r = await brief(env, body);
    return aiDone(env, body, deviceId, t0, r, json({ ok: true, model: r.model, patch: r.patch }));
  } catch (e) {
    return json({ ok: false, error: 'ai_unavailable', message: String(e?.message || e).slice(0, 80) }, 503);
  }
}

async function handleCardPut(request, env) {
  const body = await readJsonBody(request, CARD_MAX_BYTES);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  // a card is public: only a token this server signed may create or change one
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const clientKey = normClientKey(body.client_key);
  if (!clientKey) return err('bad_request', 'client_key');
  const bad = validCardData(body.data);
  if (bad) return err('bad_request', 'data: ' + bad);

  if (!allowHit(`card:dev:${deviceId}`, LIMITS.cardPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many cards' }, 429);
  }
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const act = await env.DB.prepare(
    'SELECT status FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');

  const ts = now();
  const data = JSON.stringify(body.data);
  // hashes of the client's e-mail / phone (from the tablet) so the client can find the card in the PWA
  const ek = lookupHash(body.ek);
  const pk = lookupHash(body.pk);
  const row = await env.DB.prepare(
    'SELECT id FROM client_cards WHERE license_id = ? AND client_key = ?',
  ).bind(licId, clientKey).first();
  let id = row?.id;
  if (id) {
    await env.DB.prepare(
      'UPDATE client_cards SET data = ?, updated_at = ?, expires_at = ?, email_hash = ?, phone_hash = ? WHERE id = ?',
    ).bind(data, ts, ts + CARD_TTL_SEC, ek, pk, id).run();
  } else {
    id = cardId();
    await env.DB.prepare(
      'INSERT INTO client_cards (id, license_id, client_key, data, created_at, updated_at, expires_at, email_hash, phone_hash) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
    ).bind(id, licId, clientKey, data, ts, ts, ts + CARD_TTL_SEC, ek, pk).run();
  }
  const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
  try {
    await caches.default.delete(new Request(`${base}/c/${id}`));   // this colo shows the new data at once
  } catch { /* no cache API (tests) */ }
  return json({ ok: true, url: `${base}/c/${id}` });
}

/** The booking PWA asks for the client's card: {ek, pk} → the newest matching card's link. */
async function handleCardFind(request, env) {
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`cardfind:ip:${ip}`, LIMITS.cardFindPerMinutePerIp, 60, now())) {
    return cors(json({ ok: false, error: 'rate_limit' }, 429));
  }
  const body = await readJsonBody(request);
  const ek = lookupHash(body?.ek);
  const pk = lookupHash(body?.pk);
  if (!ek && !pk) return cors(err('bad_request', 'ek / pk'));
  // only the studio's own cards: a phone number alone never opens another studio's client
  if (!isStudioCode(body?.studio)) return cors(err('bad_request', 'studio'));
  const lic = await env.DB.prepare('SELECT id FROM licenses WHERE studio_code = ?').bind(body.studio).first();
  if (!lic) return cors(json({ ok: false, error: 'not_found' }, 404));
  const { results } = await env.DB.prepare(
    `SELECT id, email_hash, phone_hash, updated_at, json_extract(data, '$.n') AS n FROM client_cards
     WHERE license_id = ? AND expires_at > ? AND (email_hash = ? OR phone_hash = ?)
     ORDER BY updated_at DESC LIMIT 20`,
  ).bind(lic.id, now(), ek || '-', pk || '-').all();
  let hit = (results || []).find((r) => lookupMatches(r, ek, pk));
  // measured on the studio's scale, not trained yet: the card of the body is made now (once)
  if (!hit) {
    try { hit = await findBodyCard(env.DB, lic.id, ek, pk, now(), cardId(), CARD_TTL_SEC); } catch { hit = null; }
  }
  if (!hit) return cors(json({ ok: false, error: 'not_found' }, 404));
  const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
  // at: the card's last update — the PWA shows a report it has not opened yet as news;
  // n: the trainings on it (0 = the scale's measurements only: the PWA words it so)
  return cors(json({ ok: true, url: `${base}/c/${hit.id}`, at: hit.updated_at, n: hit.n ?? null }));
}

/**
 * The card page. Kept 5 min in the edge cache (a repeat view costs no D1 read and no render); the tablet's
 * update drops the copy in its colo, other colos show the new data within 5 min. No write per view.
 */
async function serveCard(request, env, ctx, id) {
  const headers = {
    'Content-Type': 'text/html; charset=utf-8',
    'Cache-Control': 'private, max-age=60',
    'X-Robots-Tag': 'noindex, nofollow',
    'Referrer-Policy': 'no-referrer',
  };
  if (!isCardId(id)) return new Response(cardGonePage(), { status: 404, headers });
  const key = new Request(new URL(request.url).origin + '/c/' + id);
  let cache = null;
  try {
    cache = caches.default;
    const hit = await cache.match(key);
    if (hit) return new Response(hit.body, { headers });
  } catch { cache = null; }
  const row = await env.DB.prepare('SELECT data, expires_at FROM client_cards WHERE id = ?').bind(id).first();
  if (!row || row.expires_at < now()) return new Response(cardGonePage(), { status: 404, headers });
  const html = renderCard(cardTemplate, JSON.parse(row.data));
  if (cache && ctx) {
    ctx.waitUntil(cache.put(key, new Response(html, {
      headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'public, max-age=300' },
    })));
  }
  return new Response(html, { headers });
}

// ─── Full training records (R2) ──────────────────────────────────────────────

/** POST {token, device_id, client_key, id, sum, data} → {ok, count}. One training's record from the tablet. */
async function handleSessionPut(request, env) {
  const body = await readJsonBody(request, SESSION_MAX_BYTES);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const clientKey = normClientKey(body.client_key);
  if (!clientKey) return err('bad_request', 'client_key');
  const id = sessionId(body.id);
  if (!id) return err('bad_request', 'id');
  const bad = validSummary(body.sum, id);
  if (bad) return err('bad_request', 'sum: ' + bad);
  const badRec = validRec(body.z);
  if (badRec) return err('bad_request', 'z: ' + badRec);

  if (!allowHit(`session:dev:${deviceId}`, LIMITS.sessionPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many records' }, 429);
  }
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const act = await env.DB.prepare(
    'SELECT status FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');

  await putSession(env.DB, licId, clientKey, id, body.sum, body.z, now());
  // the client's history in this colo shows the new training at once (other colos within HISTORY_CACHE_SEC)
  const card = await env.DB.prepare('SELECT id FROM client_cards WHERE license_id = ? AND client_key = ?')
    .bind(licId, clientKey).first();
  if (card) {
    const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
    try { await caches.default.delete(new Request(`${base}/v1/history/${card.id}`)); } catch { /* no cache API */ }
  }
  return json({ ok: true });
}

/**
 * POST /v1/snapshot/put  {token, device_id, part, parts, sha, clients, app_version, data} → {ok, done}
 * POST /v1/snapshot/list {token, device_id} → {ok, items:[{device, mine, model, created_at, size, clients}]}
 * POST /v1/snapshot/get  {token, device_id, from, part} → {ok, parts, sha, size, data}
 * Any active tablet of the licence; the snapshots never leave it.
 */
async function handleSnapshot(request, env, op) {
  const body = await readJsonBody(request, SNAP_PART_MAX + 4096);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  if (!allowHit(`snap:dev:${deviceId}`, 240, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many requests' }, 429);
  }
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const act = await env.DB.prepare(
    'SELECT status FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');
  let r;
  if (op === 'put') r = await putPart(env.DB, licId, deviceId, body, now());
  else if (op === 'list') r = { ok: true, items: await listSnaps(env.DB, licId, deviceId) };
  else r = await getPart(env.DB, licId, normDevice(body.from), body.part);
  if (r.error) return err(r.error === 'not_found' ? 'not_found' : 'bad_request', r.error);
  return json(r);
}

/** POST {token, device_id, client_key, items:[weigh-in…]} → {ok, n}. The client's scale measurements. */
async function handleMeasuresPut(request, env) {
  const body = await readJsonBody(request, MEASURE_MAX_BYTES);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const clientKey = normClientKey(body.client_key);
  if (!clientKey) return err('bad_request', 'client_key');
  const items = body.items;
  if (!Array.isArray(items) || items.length === 0 || items.length > MEASURES_PUSH_MAX) return err('bad_request', 'items');
  for (let i = 0; i < items.length; i++) {
    const bad = validMeasure(items[i]);
    if (bad) return err('bad_request', `items[${i}]: ${bad}`);
  }
  if (!allowHit(`measures:dev:${deviceId}`, LIMITS.measuresPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many measurements' }, 429);
  }
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const act = await env.DB.prepare(
    'SELECT status FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');

  await putMeasures(env.DB, licId, clientKey, items, now());
  for (const m of items) {
    if (m.del) { try { await dropReport(env.DB, licId, clientKey, m.t); } catch { /* table not migrated yet */ } }
  }
  const card = await env.DB.prepare('SELECT id FROM client_cards WHERE license_id = ? AND client_key = ?')
    .bind(licId, clientKey).first();
  if (card) {
    const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
    try { await caches.default.delete(new Request(`${base}/v1/history/${card.id}`)); } catch { /* no cache API */ }
  }
  return json({ ok: true, n: items.length });
}

/** POST {token, device_id, client_key, t, html} → {ok}. The detailed body analysis of the latest weigh-in. */
async function handleReportPut(request, env) {
  const body = await readJsonBody(request, REPORT_MAX_CHARS * 3 + 4096);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const clientKey = normClientKey(body.client_key);
  if (!clientKey) return err('bad_request', 'client_key');
  const bad = validReport(body.t, body.html);
  if (bad) return err('bad_request', 'report: ' + bad);
  if (!allowHit(`breport:dev:${deviceId}`, LIMITS.reportPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many reports' }, 429);
  }
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const act = await env.DB.prepare(
    'SELECT status FROM activations WHERE license_id = ? AND device_id = ?',
  ).bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');

  await putReport(env.DB, licId, clientKey, body.t, body.html, now());
  const card = await env.DB.prepare('SELECT id FROM client_cards WHERE license_id = ? AND client_key = ?')
    .bind(licId, clientKey).first();
  if (card) {
    const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
    try { await caches.default.delete(new Request(`${base}/v1/history/${card.id}`)); } catch { /* no cache API */ }
  }
  return json({ ok: true });
}

/** POST {token, device_id, t, html, data} → {ok, id, url}. A guest's weigh-in (no client): the page + the numbers. */
async function handleGuestPut(request, env) {
  const body = await readJsonBody(request, REPORT_MAX_CHARS * 3 + 16384);
  if (!body) return err('unknown', 'Invalid JSON body');
  const deviceId = normDevice(body.device_id);
  const tokenBody = parseTokenBody(body.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const bad = validReport(body.t, body.html);
  if (bad) return err('bad_request', 'report: ' + bad);
  const data = cleanGuestData(body.data);
  if (!data) return err('bad_request', 'data');
  if (!allowHit(`guest:dev:${deviceId}`, LIMITS.reportPerMinutePerDevice, 60, now())) {
    return json({ ok: false, error: 'rate_limit', message: 'Too many reports' }, 429);
  }
  const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const act = await env.DB.prepare('SELECT status FROM activations WHERE license_id = ? AND device_id = ?').bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');
  const id = await putGuest(env.DB, licId, body.t, body.html, data, now());
  const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
  return json({ ok: true, id, url: `${base}/g/${id}` });
}

/** The studio on XB-Studio that has this tablet's studio code (its id), for the sign-up link; '' when none. */
async function studioOf(env, code) {
  if (!code) return '';
  try {
    const r = await fetch(`${(env.STUDIO_API || 'https://aidiet.radilov-k.workers.dev').replace(/\/+$/, '')}/api/s/by-xems?code=${encodeURIComponent(code)}`,
      { cf: { cacheTtl: 300, cacheEverything: true } });
    if (!r.ok) return '';
    const d = await r.json();
    return typeof d?.id === 'string' && /^[a-z0-9-]{2,40}$/.test(d.id) ? d.id : '';
  } catch { return ''; }
}

/** A studio on XB-Studio by its id (the one typed on the tablet), if it is there; '' when not. */
async function studioById(env, id) {
  if (!/^[a-z0-9-]{2,40}$/.test(id || '')) return '';
  try {
    const r = await fetch(`${(env.STUDIO_API || 'https://aidiet.radilov-k.workers.dev').replace(/\/+$/, '')}/api/s/config?studio=${encodeURIComponent(id)}`,
      { cf: { cacheTtl: 300, cacheEverything: true } });
    if (!r.ok) return '';
    const d = await r.json();
    return d && d.brand ? id : '';
  } catch { return ''; }
}

/** The guest's page from the QR: the tablet's detailed analysis + "Създай безплатен профил" (no script runs in it). */
async function serveGuest(request, env, id) {
  const headers = { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'private, max-age=60', 'Content-Security-Policy': REPORT_CSP,
    'X-Robots-Tag': 'noindex, nofollow', 'Referrer-Policy': 'no-referrer' };
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`history:ip:${ip}`, LIMITS.historyPerMinutePerIp, 60, now())) return new Response('rate limit', { status: 429 });
  let row = null;
  try { row = await getGuest(env.DB, id, now()); } catch { /* table not migrated yet */ }
  if (!row) return new Response(guestGonePage(), { status: 404, headers });
  let goal = '', own = '';
  try { const d = JSON.parse(row.data); goal = d.goal || ''; own = d.studio || ''; } catch { /* old row */ }
  const studio = (own && (await studioById(env, own))) || (await studioOf(env, row.studio_code))   // the tablet's studio first
    || (await studioById(env, row.studio_code));   // a studio's own licence (joined by its code): its code is the studio's id
  const href = studio ? `${(env.STUDIO_PAGE || 'https://biocode.website/studio.html')}?s=${studio}&g=${id}` : '';
  return new Response(withSignUp(row.html, href, goal), { headers });
}

/** The numbers of a guest's weigh-in, for the studio's sign-up (XB-Studio): who, the goal, the measurement. */
async function handleGuestData(request, env, id) {
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`history:ip:${ip}`, LIMITS.historyPerMinutePerIp, 60, now())) return cors(json({ ok: false, error: 'rate_limit' }, 429));
  let row = null;
  try { row = await getGuest(env.DB, id, now()); } catch { /* table not migrated yet */ }
  if (!row) return cors(json({ ok: false, error: 'not_found' }, 404));
  return cors(json({ ok: true, t: row.t, studio: row.studio_code || '', ...JSON.parse(row.data) }));
}

/** The client's detailed body analysis, by their card id (no script runs in it). */
async function serveBodyReport(request, env, id) {
  const headers = {
    'Content-Type': 'text/html; charset=utf-8',
    'Cache-Control': 'private, max-age=60',
    'Content-Security-Policy': REPORT_CSP,
    'X-Robots-Tag': 'noindex, nofollow',
    'Referrer-Policy': 'no-referrer',
  };
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`history:ip:${ip}`, LIMITS.historyPerMinutePerIp, 60, now())) return new Response('rate limit', { status: 429 });
  if (!isCardId(id)) return new Response(cardGonePage(), { status: 404, headers });
  const card = await env.DB.prepare('SELECT license_id, client_key, expires_at FROM client_cards WHERE id = ?').bind(id).first();
  if (!card || card.expires_at < now()) return new Response(cardGonePage(), { status: 404, headers });
  let row = null;
  try { row = await getReport(env.DB, card.license_id, card.client_key); } catch { /* table not migrated yet */ }
  if (!row) return new Response(noReportPage(), { status: 404, headers });
  return new Response(row.html, { headers });
}

const HISTORY_CACHE_SEC = 300;

/**
 * The client's analysis data, by the id of their card: GET /v1/history/<cardId> → one JSON with the summaries
 * and the newest full records. Kept 5 min in the edge cache (a repeat view costs no D1 read); a new training
 * drops the copy in the tablet's colo.
 */
async function handleHistory(request, env, ctx, cid) {
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`history:ip:${ip}`, LIMITS.historyPerMinutePerIp, 60, now())) {
    return cors(json({ ok: false, error: 'rate_limit' }, 429));
  }
  if (!isCardId(cid)) return cors(json({ ok: false, error: 'not_found' }, 404));
  const headers = { ...JSON_HEADERS, 'Cache-Control': 'private, max-age=60', 'X-Robots-Tag': 'noindex, nofollow' };
  const base = (env.PUBLIC_URL || new URL(request.url).origin).replace(/\/+$/, '');
  const key = new Request(`${base}/v1/history/${cid}`);
  let cache = null;
  try {
    cache = caches.default;
    const hit = await cache.match(key);
    if (hit) return cors(new Response(hit.body, { headers }));
  } catch { cache = null; }
  const card = await env.DB.prepare(
    'SELECT license_id, client_key, expires_at, data FROM client_cards WHERE id = ?',
  ).bind(cid).first();
  if (!card || card.expires_at < now()) return cors(json({ ok: false, error: 'not_found' }, 404));
  let name = '';
  try { name = String(JSON.parse(card.data).name || '').slice(0, 60); } catch { /* no name */ }
  const hist = await historyJson(env.DB, card.license_id, card.client_key, name);
  // the scale's measurements ride along (the card's "Тяло" block): one more indexed read, same cache
  let bodyJson = '[]';
  try { bodyJson = await measuresJson(env.DB, card.license_id, card.client_key); } catch { /* table not migrated yet */ }
  let rep = 0;
  try { rep = await reportAt(env.DB, card.license_id, card.client_key); } catch { /* table not migrated yet */ }
  const body = hist.slice(0, -1) + ',"body":' + bodyJson + ',"bodyReport":' + rep + '}';
  if (cache && ctx) {
    ctx.waitUntil(cache.put(key, new Response(body, {
      headers: { ...JSON_HEADERS, 'Cache-Control': `public, max-age=${HISTORY_CACHE_SEC}` },
    })));
  }
  return cors(new Response(body, { headers }));
}

/** The training analysis page (same for every client; the records are fetched by the page itself). */
let reportHtml = null;
function serveReport(id) {
  const headers = {
    'Content-Type': 'text/html; charset=utf-8',
    'Cache-Control': 'public, max-age=86400',
    'X-Robots-Tag': 'noindex, nofollow',
    'Referrer-Policy': 'no-referrer',
  };
  if (!isCardId(id)) return new Response(cardGonePage(), { status: 404, headers });
  if (!reportHtml) reportHtml = renderReport(reportTemplate);
  return new Response(reportHtml, { headers });
}

// ─── Client profiles: booking PWA → the studio's tablets ─────────────────────

/** The license's public studio code (made on first use). */
async function ensureStudioCode(env, lic) {
  if (lic.studio_code) return lic.studio_code;
  for (let i = 0; i < 5; i++) {
    const code = studioCode();
    try {
      const r = await env.DB.prepare('UPDATE licenses SET studio_code = ? WHERE id = ? AND studio_code IS NULL')
        .bind(code, lic.id).run();
      if (r?.meta?.changes === 0) {
        const again = await env.DB.prepare('SELECT studio_code FROM licenses WHERE id = ?').bind(lic.id).first();
        return again?.studio_code || null;
      }
      return code;
    } catch { /* taken: try another */ }
  }
  return null;
}

/**
 * POST {studio, key, profile} from the PWA, only when the client saves the profile. `key` = the PWA's
 * lookup hash (e-mail, else phone): the same person's newer profile replaces the pending one.
 */
async function handleProfile(request, env) {
  const ts = now();
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`profile:ip:${ip}`, LIMITS.profilePerMinutePerIp, 60, ts)) {
    return cors(json({ ok: false, error: 'rate_limit' }, 429));
  }
  const body = await readJsonBody(request, PROFILE_MAX_BYTES);
  if (!body || !isStudioCode(body.studio)) return cors(err('bad_request', 'studio'));
  const key = lookupHash(body.key);
  if (!key) return cors(err('bad_request', 'key'));
  const p = cleanProfile(body.profile, ts);
  if (typeof p === 'string') return cors(err('bad_request', 'profile: ' + p));
  const lic = await env.DB.prepare('SELECT id, status, expires_at FROM licenses WHERE studio_code = ?')
    .bind(body.studio).first();
  if (!lic || lic.status !== 'active' || (lic.expires_at && lic.expires_at < ts)) {
    return cors(json({ ok: false, error: 'unknown_studio' }, 404));
  }
  const n = await env.DB.prepare('SELECT COUNT(*) AS n FROM client_inbox WHERE license_id = ? AND updated_at > ?')
    .bind(lic.id, ts - INBOX_KEEP_SEC).first();
  if ((n?.n || 0) >= INBOX_MAX_PER_STUDIO) return cors(json({ ok: false, error: 'full' }, 429));
  await env.DB.batch([
    env.DB.prepare(
      `INSERT INTO client_inbox (license_id, pkey, data, updated_at) VALUES (?, ?, ?, ?)
       ON CONFLICT (license_id, pkey) DO UPDATE SET data = excluded.data, updated_at = excluded.updated_at`,
    ).bind(lic.id, key, JSON.stringify(p), ts),
    env.DB.prepare('DELETE FROM client_inbox WHERE license_id = ? AND updated_at < ?').bind(lic.id, ts - INBOX_KEEP_SEC),
  ]);
  return cors(json({ ok: true }));
}

/**
 * POST {studio, ek, pk} from the client's app → {ok, profile} with the training data of their own profile, so a client who
 * filled it in elsewhere (the PWA, the web page) does not type it again. Only the fields of publicProfile (no contact,
 * no health answers). The newest profile the client sent (client_inbox, 14 days), else the studio's dossier (clients).
 * Read only: two indexed D1 reads.
 */
async function handleProfileFind(request, env) {
  const ts = now();
  const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
  if (!allowHit(`profilefind:ip:${ip}`, LIMITS.cardFindPerMinutePerIp, 60, ts)) {
    return cors(json({ ok: false, error: 'rate_limit' }, 429));
  }
  const body = await readJsonBody(request);
  const ek = lookupHash(body?.ek);
  const pk = lookupHash(body?.pk);
  if (!ek && !pk) return cors(err('bad_request', 'ek / pk'));
  if (!isStudioCode(body?.studio)) return cors(err('bad_request', 'studio'));
  const lic = await env.DB.prepare('SELECT id FROM licenses WHERE studio_code = ?').bind(body.studio).first();
  if (!lic) return cors(json({ ok: false, error: 'not_found' }, 404));
  const inbox = await env.DB.prepare(
    'SELECT data FROM client_inbox WHERE license_id = ? AND pkey IN (?, ?) ORDER BY updated_at DESC LIMIT 1',
  ).bind(lic.id, ek || '-', pk || '-').first();
  const dossier = await env.DB.prepare(
    'SELECT data FROM clients WHERE license_id = ? AND deleted = 0 AND (ek = ? OR pk = ?) ORDER BY t DESC LIMIT 1',
  ).bind(lic.id, ek || '-', pk || '-').first();
  const parse = (r) => { try { return r && r.data ? JSON.parse(r.data) : null; } catch { return null; } };
  const profile = publicProfile(parse(inbox), parse(dossier));
  if (!Object.keys(profile).length) return cors(json({ ok: false, error: 'not_found' }, 404));
  return cors(json({ ok: true, profile }));
}

/**
 * POST {token, device_id, since} from a tablet → the profiles newer than `since` (oldest first, ≤ 100).
 * Checked by the token's signature and age only: one indexed D1 read per poll, nothing written.
 */
async function handleInbox(request, env) {
  const ts = now();
  const body = await readJsonBody(request);
  const deviceId = normDevice(body?.device_id);
  const tokenBody = parseTokenBody(body?.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!(tokenBody.iat > ts - INBOX_TOKEN_MAX_AGE_SEC) || (tokenBody.exp && tokenBody.exp < ts)) {
    return err('expired', 'Token too old');
  }
  if (!allowHit(`inbox:dev:${deviceId}`, LIMITS.inboxPerMinutePerDevice, 60, ts)) {
    return json({ ok: false, error: 'rate_limit' }, 429);
  }
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const since = Number.isInteger(body.since) && body.since > 0 ? body.since : 0;
  const { results } = await env.DB.prepare(
    `SELECT pkey, data, updated_at FROM client_inbox
     WHERE license_id = ? AND updated_at > ? ORDER BY updated_at ASC LIMIT ?`,
  ).bind(licId, Math.max(since, ts - INBOX_KEEP_SEC), INBOX_BATCH).all();
  const items = (results || []).map((r) => ({ k: r.pkey, t: r.updated_at, p: JSON.parse(r.data) }));
  const out = { ok: true, items, more: items.length === INBOX_BATCH };
  // the phone's activity before a training rides on the same request too (src/activity.js; the tablet sends its cursor)
  if (body.activity && typeof body.activity === 'object') {
    const aSince = Number.isInteger(body.activity.since) && body.activity.since > 0 ? body.activity.since : 0;
    const { results: acts } = await env.DB.prepare(
      `SELECT ek, pk, day, data, checkin, updated_at FROM client_activity
       WHERE license_id = ? AND updated_at > ? ORDER BY updated_at ASC, day = 'forget' DESC LIMIT ?`,
    ).bind(licId, Math.max(aSince, ts - ACTIVITY_KEEP_SEC), ACTIVITY_BATCH).all();
    out.activity = (acts || []).map((r) => {
      if (r.day === 'forget') return { ek: r.ek, pk: r.pk, t: r.updated_at, forget: true };
      const a = JSON.parse(r.data);
      return { ek: r.ek, pk: r.pk, day: r.day, t: r.updated_at, checkin: r.checkin || 0, a, hints: todayHints(a, ts * 1000) };
    });
  }
  // the studio's client dossiers changed by other tablets ride on the same request (the tablet sends its cursor)
  if (body.clients && typeof body.clients === 'object') {
    const c = await pullClients(env.DB, licId, body.clients.since, body.clients.after);
    out.clients = c.items;
    out.clients_next = c.next;
    out.clients_more = c.more;
  }
  return json(out);
}

/**
 * POST {studio, ek, pk, day, data, checkin} from the booking server (aidiet) when a client's phone sent its activity
 * (src/activity.js) — or {studio, ek, pk, forget: true} when the client stopped it / deleted their data.
 * One row per client and day, replaced; rows older than 3 days go with the next write.
 */
async function handleActivityPut(request, env) {
  const ts = now();
  const body = await readJsonBody(request, ACTIVITY_MAX_BYTES);
  if (!body || !isStudioCode(body.studio)) return err('bad_request', 'studio');
  const ek = lookupHash(body.ek) || '';
  const pk = lookupHash(body.pk) || '';
  if (!ek && !pk) return err('bad_request', 'ek / pk');
  if (!allowHit(`activity:studio:${body.studio}`, LIMITS.activityPerMinutePerStudio, 60, ts)) {
    return json({ ok: false, error: 'rate_limit' }, 429);
  }
  const lic = await env.DB.prepare('SELECT id, status, expires_at FROM licenses WHERE studio_code = ?').bind(body.studio).first();
  if (!lic || lic.status !== 'active' || (lic.expires_at && lic.expires_at < ts)) {
    return json({ ok: false, error: 'unknown_studio' }, 404);
  }
  if (body.forget === true) {
    // the days go; a "forget" row (day = 'forget') tells the tablets that already took them to drop theirs too
    await env.DB.batch([
      env.DB.prepare('DELETE FROM client_activity WHERE license_id = ? AND ((? != \'\' AND ek = ?) OR (? != \'\' AND pk = ?))')
        .bind(lic.id, ek, ek, pk, pk),
      env.DB.prepare(
        `INSERT INTO client_activity (license_id, ek, pk, day, data, checkin, updated_at) VALUES (?, ?, ?, 'forget', '{}', 0, ?)`,
      ).bind(lic.id, ek, pk, ts),
    ]);
    return json({ ok: true });
  }
  if (!isDay(body.day)) return err('bad_request', 'day');
  const data = cleanActivity(body.data);
  if (!data) return err('bad_request', 'data');
  await env.DB.batch([
    env.DB.prepare(
      `INSERT INTO client_activity (license_id, ek, pk, day, data, checkin, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?)
       ON CONFLICT (license_id, ek, pk, day) DO UPDATE SET data = excluded.data,
         checkin = MAX(client_activity.checkin, excluded.checkin), updated_at = excluded.updated_at`,
    ).bind(lic.id, ek, pk, body.day, JSON.stringify(data), body.checkin === true ? ts : 0, ts),
    env.DB.prepare('DELETE FROM client_activity WHERE license_id = ? AND updated_at < ?').bind(lic.id, ts - ACTIVITY_KEEP_SEC),
  ]);
  return json({ ok: true });
}

/** POST {token, device_id, clients:[…]} — the tablet's changed clients (only on a change). → {ok, ids:[{key, cid}]} */
async function handleClientsPut(request, env) {
  const ts = now();
  const body = await readJsonBody(request, CLIENT_MAX_BYTES * CLIENTS_PUSH_MAX + 4096);
  const deviceId = normDevice(body?.device_id);
  const tokenBody = parseTokenBody(body?.token);
  const licId = tokenBody?.lic;
  if (!licId || !deviceId || normDevice(tokenBody.dev) !== deviceId) return err('unknown', 'Invalid token');
  if (!Array.isArray(body.clients) || body.clients.length === 0) return err('bad_request', 'clients');
  if (!allowHit(`clients:dev:${deviceId}`, LIMITS.clientsPerMinutePerDevice, 60, ts)) {
    return json({ ok: false, error: 'rate_limit' }, 429);
  }
  if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, body.token))) return err('unknown', 'Invalid token');
  const lic = await env.DB.prepare('SELECT status, expires_at FROM licenses WHERE id = ?').bind(licId).first();
  if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return err('revoked', 'License revoked');
  const act = await env.DB.prepare('SELECT status FROM activations WHERE license_id = ? AND device_id = ?')
    .bind(licId, deviceId).first();
  if (!act || act.status !== 'active') return err('revoked', 'Device removed');
  const ids = await putClients(env.DB, licId, body.clients, Date.now());
  return json({ ok: true, ids });
}

async function handleUpdate(url, env, ctx) {
  const app = url.searchParams.get('app') || 'xems';
  const channel = url.searchParams.get('channel') || 'stable';
  const code = parseInt(url.searchParams.get('code') || '0', 10);
  if (app !== 'xems') return json({ ok: true, version_code: 0 });
  // the answer is the same for every tablet on this version: kept 10 min at the edge (no D1 read per tablet);
  // the key leaves the device id out. A new release reaches the tablets within those 10 min.
  const key = new Request(`${url.origin}/v1/app/update?channel=${encodeURIComponent(channel)}&code=${code}`);
  let cache = null;
  try {
    cache = caches.default;
    const hit = await cache.match(key);
    if (hit) return new Response(hit.body, { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
  } catch { cache = null; }
  const res = await updateAnswer(url, env, channel, code);
  if (cache && ctx) {
    const body = await res.clone().text();
    ctx.waitUntil(cache.put(key, new Response(body, {
      headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'public, max-age=600' },
    })));
  }
  return res;
}

async function updateAnswer(url, env, channel, code) {

  const rel = await env.DB.prepare(
    `SELECT * FROM releases
     WHERE channel = ? AND version_code > ?
       AND (min_code IS NULL OR min_code <= ?)
     ORDER BY version_code DESC LIMIT 1`,
  ).bind(channel, code, code).first();

  if (!rel) return json({ ok: true, version_code: 0 });

  const base = env.PUBLIC_URL || url.origin;
  const apkUrl = rel.object_key.startsWith('https://')
    ? rel.object_key
    : `${base}/releases/${rel.object_key}`;

  if (!isHttpsUrl(apkUrl)) return json({ ok: true, version_code: 0 });

  return json({
    ok: true,
    version_code: rel.version_code,
    version_name: rel.version_name,
    url: apkUrl,
    sha256: rel.sha256,
    size: rel.size,
    notes: rel.notes || '',
    mandatory: rel.mandatory === 1,
  });
}

async function serveRelease(request, env, path) {
  const key = path.replace(/^\/releases\//, '');
  if (!key || key.includes('..')) return new Response('Not found', { status: 404 });
  const rel = await env.DB.prepare(
    'SELECT object_key FROM releases WHERE object_key = ? OR object_key LIKE ?',
  ).bind(key, `%${key}`).first();
  if (rel?.object_key?.startsWith('https://')) {
    return Response.redirect(rel.object_key, 302);
  }
  return new Response('Not found', { status: 404 });
}

// ─── Admin API ──────────────────────────────────────────────────────────────

async function adminApi(request, env, path) {
  if (!checkAdmin(request, env)) {
    return new Response('Unauthorized', {
      status: 401,
      headers: { 'WWW-Authenticate': 'Basic realm="XEMS Admin"' },
    });
  }

  const route = path.replace('/admin/api/', '');
  if (route === 'units' || route.startsWith('units/')) {
    const r = await adminUnits(request, env, route, json, readJsonBody);
    if (r) return r;
  }

  if (route === 'licenses' && request.method === 'GET') {
    const rows = await env.DB.prepare('SELECT * FROM licenses ORDER BY created_at DESC LIMIT 200').all();
    // the studio code (for the booking page) is made here too, so the admin sees it before any tablet refreshes
    for (const lic of rows.results) {
      if (!lic.studio_code) lic.studio_code = await ensureStudioCode(env, lic);
      if (!lic.usage_key) {
        lic.usage_key = newUsageKey();
        await env.DB.prepare('UPDATE licenses SET usage_key = ? WHERE id = ? AND usage_key IS NULL').bind(lic.usage_key, lic.id).run();
      }
      // the key itself is opened one at a time (licenses/:id/key), never sent with the whole list
      lic.key_viewable = Boolean(lic.key_enc);
      delete lic.key_enc;
    }
    return json({ ok: true, licenses: rows.results });
  }

  if (route === 'licenses/create' && request.method === 'POST') {
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);

    const rawKey = generateLicenseKey();
    const keyHash = await sha256Hex(normKey(rawKey));
    const id = await uniqueLicenseId(env);
    const plan = b.plan || 'pro';
    const preset = PLANS[plan] ?? PLANS.custom;
    const mods = JSON.stringify(b.mods || preset?.mods || []);
    const feat = JSON.stringify(b.feat || preset?.feat || []);
    const ems = JSON.stringify(normMacList(b.ems));
    const expiresAt = b.expires_days ? now() + b.expires_days * 86400 : (b.expires_at || null);

    await env.DB.prepare(
      `INSERT INTO licenses (id, key_hash, key_hint, key_enc, customer, plan, mods, feat, ems, max_devices, expires_at, status, created_at, note)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'active', ?, ?)`,
    ).bind(
      id, keyHash, rawKey.slice(-4), await encryptLicenseKey(rawKey, env.LICENSE_PRIVATE_KEY), b.customer || '', plan, mods, feat, ems,
      b.max_devices || 1, expiresAt, now(), b.note || '',
    ).run();
    await audit(env, 'create_license', id, null, b.customer);
    return json({ ok: true, id, key: rawKey });
  }

  // The admin sees a key again. Keys made before key_enc existed can't be read back → key: null, legacy: true.
  const keyMatch = route.match(/^licenses\/([^/]+)\/key$/);
  if (keyMatch && request.method === 'GET') {
    const lic = await env.DB.prepare('SELECT id, key_enc FROM licenses WHERE id = ?').bind(keyMatch[1]).first();
    if (!lic) return json({ ok: false, error: 'not_found' }, 404);
    const key = await decryptLicenseKey(lic.key_enc, env.LICENSE_PRIVATE_KEY);
    await audit(env, 'view_license_key', lic.id, null, key ? null : 'legacy');
    return json({ ok: true, id: lic.id, key, legacy: !key });
  }

  // A new key for the same licence (lost / old unreadable key). Tablets already activated keep working
  // (refresh goes by device, not by key); only the old key stops activating new tablets.
  const rekeyMatch = route.match(/^licenses\/([^/]+)\/rekey$/);
  if (rekeyMatch && request.method === 'POST') {
    const lic = await env.DB.prepare('SELECT id FROM licenses WHERE id = ?').bind(rekeyMatch[1]).first();
    if (!lic) return json({ ok: false, error: 'not_found' }, 404);
    const rawKey = generateLicenseKey();
    await env.DB.prepare('UPDATE licenses SET key_hash = ?, key_hint = ?, key_enc = ? WHERE id = ?').bind(
      await sha256Hex(normKey(rawKey)), rawKey.slice(-4), await encryptLicenseKey(rawKey, env.LICENSE_PRIVATE_KEY), lic.id,
    ).run();
    await audit(env, 'rekey_license', lic.id, null, null);
    return json({ ok: true, id: lic.id, key: rawKey });
  }

  if (route.startsWith('licenses/') && request.method === 'PATCH') {
    const id = route.split('/')[1];
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);

    const sets = [];
    const vals = [];
    for (const [k, col] of [['status', 'status'], ['plan', 'plan'], ['max_devices', 'max_devices'], ['customer', 'customer'], ['note', 'note']]) {
      if (b[k] !== undefined) { sets.push(`${col} = ?`); vals.push(b[k]); }
    }
    if (b.mods) { sets.push('mods = ?'); vals.push(JSON.stringify(b.mods)); }
    if (b.feat) { sets.push('feat = ?'); vals.push(JSON.stringify(b.feat)); }
    if (b.ems !== undefined) { sets.push('ems = ?'); vals.push(JSON.stringify(normMacList(b.ems))); }
    if (b.studio_code !== undefined) {
      const code = String(b.studio_code || '').trim().toLowerCase();
      if (!isStudioCode(code)) return json({ ok: false, message: 'Кодът: 4–24 малки латински букви, цифри или тире' }, 400);
      const taken = await env.DB.prepare('SELECT id FROM licenses WHERE studio_code = ? AND id != ?').bind(code, id).first();
      if (taken) return json({ ok: false, message: 'Този код вече е на друг ключ' }, 409);
      sets.push('studio_code = ?'); vals.push(code);
    }
    if (b.expires_days !== undefined) {
      sets.push('expires_at = ?');
      vals.push(b.expires_days ? now() + b.expires_days * 86400 : null);
    }
    if (!sets.length) return json({ ok: false }, 400);
    vals.push(id);
    await env.DB.prepare(`UPDATE licenses SET ${sets.join(', ')} WHERE id = ?`).bind(...vals).run();
    await audit(env, 'update_license', id, null, JSON.stringify(b));
    return json({ ok: true });
  }

  if (route.match(/^activations\/[^/]+\/[^/]+\/remove$/) && request.method === 'POST') {
    const parts = route.split('/');
    const licId = parts[1];
    const deviceId = parts[2];
    await env.DB.prepare(
      "UPDATE activations SET status = 'removed' WHERE license_id = ? AND device_id = ?",
    ).bind(licId, deviceId).run();
    await audit(env, 'remove_device', licId, deviceId, null);
    return json({ ok: true });
  }

  if (route.match(/^activations\/[^/]+\/[^/]+\/approve$/) && request.method === 'POST') {
    const [, licId, deviceId] = route.split('/');
    const b = (await readJsonBody(request)) || {};
    const target = String(b.license_id || licId);
    const lic = await env.DB.prepare('SELECT id FROM licenses WHERE id = ?').bind(target).first();
    if (!lic) return json({ ok: false, error: 'not_found', message: 'Няма такъв ключ' }, 404);
    const r = await env.DB.prepare(
      "UPDATE activations SET status = 'active', setup = 1, license_id = ? WHERE license_id = ? AND device_id = ? AND status = 'pending'",
    ).bind(target, licId, deviceId).run();
    if (!r?.meta?.changes) return json({ ok: false, error: 'not_pending' }, 409);
    await audit(env, 'approve_device', target, deviceId, null);
    return json({ ok: true });
  }

  if (route.match(/^activations\/[^/]+\/[^/]+\/setup$/) && request.method === 'POST') {
    const [, licId, deviceId] = route.split('/');
    await env.DB.prepare("UPDATE activations SET setup = 1 WHERE license_id = ? AND device_id = ? AND status = 'active'")
      .bind(licId, deviceId).run();
    await audit(env, 'open_setup', licId, deviceId, null);
    return json({ ok: true });
  }

  if (route.startsWith('activations/') && request.method === 'GET') {
    const licId = route.split('/')[1];
    const rows = await env.DB.prepare(
      'SELECT * FROM activations WHERE license_id = ? ORDER BY last_seen DESC',
    ).bind(licId).all();
    return json({ ok: true, activations: rows.results });
  }

  if (route === 'catalog' && request.method === 'GET') {
    return json({ ok: true, ...catalogSummary() });
  }

  if (route === 'limits' && request.method === 'GET') {
    return json({ ok: true, limits: limitsSummary() });
  }

  const emsListMatch = route.match(/^licenses\/(.+)\/ems-devices$/);
  if (emsListMatch && request.method === 'GET') {
    const licId = emsListMatch[1];
    const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
    if (!lic) return json({ ok: false, error: 'not_found' }, 404);
    await ensureLegacyEmsMigrated(env, licId, lic);
    const devices = await listEmsDevices(env, licId);
    const paired = await collectPairedMacs(env, licId);
    return json({ ok: true, devices, paired });
  }

  if (emsListMatch && request.method === 'POST') {
    const licId = emsListMatch[1];
    const lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(licId).first();
    if (!lic) return json({ ok: false, error: 'not_found' }, 404);
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);
    const result = await addEmsDevice(env, licId, b);
    if (!result.ok) return json(result, 400);
    await audit(env, 'add_ems_device', licId, null, `${result.mac} ${b.label || ''}`);
    return json({ ok: true, device: result });
  }

  const emsApproveMatch = route.match(/^licenses\/(.+)\/ems-devices\/approve-paired$/);
  if (emsApproveMatch && request.method === 'POST') {
    const licId = emsApproveMatch[1];
    const result = await approvePairedMacs(env, licId);
    await audit(env, 'approve_paired_ems', licId, null, `added:${result.added.length}`);
    return json({ ok: true, ...result });
  }

  const emsOneMatch = route.match(/^licenses\/(.+)\/ems-devices\/(\d+)$/);
  if (emsOneMatch && request.method === 'PATCH') {
    const [, licId, deviceId] = emsOneMatch;
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);
    const result = await updateEmsDevice(env, licId, +deviceId, b);
    if (!result.ok) return json(result, 400);
    await audit(env, 'update_ems_device', licId, null, String(deviceId));
    return json({ ok: true });
  }

  if (emsOneMatch && request.method === 'DELETE') {
    const [, licId, deviceId] = emsOneMatch;
    await deleteEmsDevice(env, licId, +deviceId);
    await audit(env, 'delete_ems_device', licId, null, String(deviceId));
    return json({ ok: true });
  }

  const entMatch = route.match(/^licenses\/(.+)\/entitlements$/);
  if (entMatch && request.method === 'PATCH') {
    const licId = entMatch[1];
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);
    const mods = filterMods(b.mods || []);
    const feat = filterFeat(b.feat || []);
    await env.DB.prepare('UPDATE licenses SET mods = ?, feat = ?, plan = ? WHERE id = ?').bind(
      JSON.stringify(mods), JSON.stringify(feat), 'custom', licId,
    ).run();
    await audit(env, 'update_entitlements', licId, null, JSON.stringify({ mods, feat }));
    return json({ ok: true, mods, feat });
  }

  if (route === 'releases' && request.method === 'GET') {
    const rows = await env.DB.prepare('SELECT * FROM releases ORDER BY version_code DESC').all();
    return json({ ok: true, releases: rows.results });
  }

  if ((route === 'releases/upload' || route === 'releases/register') && request.method === 'POST') {
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);

    const version_code = +b.version_code;
    const version_name = String(b.version_name || '').trim();
    const object_key = String(b.object_key || b.url || '').trim();
    if (!version_code || !version_name || !object_key) {
      return json({ ok: false, error: 'missing_fields', message: 'version_code, version_name and url are required' }, 400);
    }
    if (!isHttpsUrl(object_key) && !object_key.match(/^[\w.-]+\.apk$/)) {
      return json({ ok: false, error: 'invalid_url', message: 'APK URL must be HTTPS' }, 400);
    }

    let sha256 = String(b.sha256 || '').trim().toLowerCase();
    let size = +b.size || 0;
    if (!sha256 || !size) {
      const fetched = await fetchReleaseMeta(object_key);
      if (!fetched.ok) return json({ ok: false, error: fetched.error, message: fetched.message }, 400);
      sha256 = fetched.sha256;
      size = fetched.size;
    }

    const min_code = b.min_code != null ? +b.min_code : null;
    await env.DB.prepare(
      `INSERT OR REPLACE INTO releases (version_code, version_name, channel, object_key, sha256, size, notes, mandatory, min_code, published_at)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
    ).bind(
      version_code, version_name, b.channel || 'stable', object_key, sha256, size,
      b.notes || '', b.mandatory ? 1 : 0, min_code, now(),
    ).run();
    return json({ ok: true, version_code, version_name, sha256, size });
  }

  if (route === 'devices' && request.method === 'GET') {
    const rows = await env.DB.prepare(
      `SELECT a.*, l.customer, l.plan, l.status AS license_status
       FROM activations a JOIN licenses l ON l.id = a.license_id
       ORDER BY a.last_seen DESC LIMIT 300`,
    ).all();
    return json({ ok: true, devices: rows.results });
  }

  if (route.match(/^activations\/[^/]+\/[^/]+\/reporting$/) && request.method === 'POST') {
    const [, licId, deviceId] = route.split('/');
    const b = (await readJsonBody(request)) || {};
    const on = b.on ? 1 : 0;
    await env.DB.prepare('UPDATE activations SET reporting = ? WHERE license_id = ? AND device_id = ?')
      .bind(on, licId, deviceId).run();
    await audit(env, on ? 'reporting_on' : 'reporting_off', licId, deviceId, null);
    return json({ ok: true });
  }

  if (route.match(/^activations\/[^/]+\/[^/]+\/deepwave$/) && request.method === 'POST') {
    const [, licId, deviceId] = route.split('/');
    const b = (await readJsonBody(request)) || {};
    const mode = b.mode === 1 || b.mode === 2 || b.mode === 3 ? b.mode : 0;
    await env.DB.prepare('UPDATE activations SET deepwave = ? WHERE license_id = ? AND device_id = ?')
      .bind(mode, licId, deviceId).run();
    await audit(env, 'deepwave_' + ['off', 'menu', 'only', 'studio'][mode], licId, deviceId, null);
    return json({ ok: true, mode });
  }

  if ((route === 'usage' || route === 'usage.csv') && request.method === 'GET') {
    const params = new URL(request.url).searchParams;
    const r = await queryUsage(env.DB, usageFilter(params));
    if (route === 'usage.csv') {
      return new Response(usageCsv(r.rows), { headers: {
        'Content-Type': 'text/csv; charset=utf-8', 'Content-Disposition': 'attachment; filename="xems-usage.csv"' } });
    }
    return json({ ok: true, ...r });
  }

  if ((route === 'vr' || route === 'vr.csv') && request.method === 'GET') {
    const params = new URL(request.url).searchParams;
    const r = await queryVr(env.DB, vrFilter(params));
    if (route === 'vr.csv') {
      return new Response(vrCsv(r.rows), { headers: {
        'Content-Type': 'text/csv; charset=utf-8', 'Content-Disposition': 'attachment; filename="xems-vr.csv"' } });
    }
    return json({ ok: true, ...r });
  }

  if (route === 'vr/headsets' && request.method === 'GET') {
    return json({ ok: true, headsets: await listHeadsets(env.DB, now()) });
  }

  if (route.match(/^vr\/headsets\/[0-9a-f]{16}$/) && request.method === 'POST') {
    const id = route.split('/')[2];
    if (!VR_HEADSET_RE.test(id)) return err('bad_request', 'id');
    const b = (await readJsonBody(request)) || {};
    const lic = b.license_id ? await env.DB.prepare('SELECT id FROM licenses WHERE id = ?').bind(String(b.license_id)).first() : null;
    if (b.license_id && !lic) return json({ ok: false, error: 'not_found', message: 'Няма такъв ключ' }, 404);
    await env.DB.prepare('UPDATE vr_headsets SET license_id = ?, label = ? WHERE id = ?')
      .bind(lic ? lic.id : null, String(b.label || '').slice(0, 40), id).run();
    await audit(env, 'vr_headset', lic ? lic.id : null, id, String(b.label || '').slice(0, 40));
    return json({ ok: true });
  }

  if (route === 'audit' && request.method === 'GET') {
    const rows = await env.DB.prepare('SELECT * FROM audit ORDER BY ts DESC LIMIT 150').all();
    return json({ ok: true, audit: rows.results });
  }

  if (route === 'releases/verify' && request.method === 'POST') {
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);

    const object_key = String(b.object_key || b.url || '').trim();
    if (!object_key) return json({ ok: false, error: 'missing_url', message: 'URL is required' }, 400);
    if (!isHttpsUrl(object_key)) {
      return json({ ok: false, error: 'invalid_url', message: 'URL must be HTTPS' }, 400);
    }
    const fetched = await fetchReleaseMeta(object_key);
    if (!fetched.ok) return json({ ok: false, error: fetched.error, message: fetched.message }, 400);
    return json({ ok: true, sha256: fetched.sha256, size: fetched.size });
  }

  if (route.match(/^releases\/\d+$/) && request.method === 'PATCH') {
    const version_code = +route.split('/')[1];
    const b = await readJsonBody(request);
    if (!b) return json({ ok: false, error: 'invalid_json' }, 400);

    const sets = [];
    const vals = [];
    if (b.mandatory !== undefined) { sets.push('mandatory = ?'); vals.push(b.mandatory ? 1 : 0); }
    if (b.notes !== undefined) { sets.push('notes = ?'); vals.push(String(b.notes)); }
    if (b.min_code !== undefined) { sets.push('min_code = ?'); vals.push(b.min_code ? +b.min_code : null); }
    if (!sets.length) return json({ ok: false, error: 'nothing_to_update' }, 400);
    vals.push(version_code);
    await env.DB.prepare(`UPDATE releases SET ${sets.join(', ')} WHERE version_code = ?`).bind(...vals).run();
    await audit(env, 'update_release', null, null, String(version_code));
    return json({ ok: true });
  }

  if (route.match(/^releases\/\d+$/) && request.method === 'DELETE') {
    const version_code = +route.split('/')[1];
    await env.DB.prepare('DELETE FROM releases WHERE version_code = ?').bind(version_code).run();
    await audit(env, 'delete_release', null, null, String(version_code));
    return json({ ok: true });
  }

  if (route === 'stats' && request.method === 'GET') {
    const licenses = await env.DB.prepare("SELECT COUNT(*) AS n FROM licenses WHERE status='active'").first();
    const devices = await env.DB.prepare("SELECT COUNT(*) AS n FROM activations WHERE status='active'").first();
    const releases = await env.DB.prepare('SELECT MAX(version_code) AS v FROM releases').first();
    const latest = await env.DB.prepare('SELECT version_name FROM releases ORDER BY version_code DESC LIMIT 1').first();
    return json({
      ok: true,
      active_licenses: licenses?.n || 0,
      active_devices: devices?.n || 0,
      latest_version: releases?.v || 0,
      latest_version_name: latest?.version_name || '',
    });
  }

  return json({ ok: false, error: 'not_found' }, 404);
}

const EXERCISE_IDS = new Set(exerciseLibrary.exercises.map((e) => e.id));

/** A tablet's signed license token for its own device, the license and the activation both still active. */
async function tabletAllowed(env, token, device) {
  try {
    const deviceId = normDevice(device);
    const body = parseTokenBody(token);
    const licId = body?.lic;
    if (!licId || !deviceId || normDevice(body.dev) !== deviceId) return false;
    if (!(await verifyToken(env.LICENSE_PRIVATE_KEY, token))) return false;
    const lic = await env.DB.prepare('SELECT status FROM licenses WHERE id = ?').bind(licId).first();
    if (!lic || lic.status === 'disabled' || lic.status === 'revoked') return false;
    const act = await env.DB.prepare('SELECT status FROM activations WHERE license_id = ? AND device_id = ?')
      .bind(licId, deviceId).first();
    return !!act && act.status === 'active';
  } catch (e) {
    return false;
  }
}

/** The exercise picker's API: the admin login, the page's own access code (header X-Access-Code), or a licensed
 *  tablet (opened from its Settings, no code: X-Tablet-Token + X-Device-Id, checked like the tablet's own calls). */
async function exercisesApi(request, env, path) {
  const ok = checkAdmin(request, env)
    || await codeMatches(request.headers.get('X-Access-Code'), env.EXERCISES_CODE_SHA256)
    || await tabletAllowed(env, request.headers.get('X-Tablet-Token'), request.headers.get('X-Device-Id'));
  if (!ok) {
    await new Promise((r) => setTimeout(r, 400));          // slow down guessing
    return json({ ok: false, error: 'code' }, 401);        // no Basic prompt: the page asks for the code
  }
  // ?app=ka → KA fitness's own selection (the same page, a switch on top)
  const app = appOf(new URL(request.url).searchParams.get('app'));
  const table = APPS[app].table;
  if (path === '/admin/api/exercises' && request.method === 'GET') {
    const rows = await env.DB.prepare(`SELECT id, on_app, frames, zone, updated_at FROM ${table}`).all();
    return json({ ok: true, app, allByDefault: APPS[app].allByDefault, ...picksPayload(rows.results) });
  }
  if (path === '/admin/api/exercises/set' && request.method === 'POST') {
    const b = await readJsonBody(request);
    const row = normalizePick(b, EXERCISE_IDS, Date.now());
    if (!row) return err('invalid_exercise', 'Unknown exercise id');
    await env.DB.prepare(
      `INSERT INTO ${table} (id, on_app, frames, zone, updated_at) VALUES (?, ?, ?, ?, ?) `
      + 'ON CONFLICT(id) DO UPDATE SET on_app = excluded.on_app, frames = excluded.frames, zone = excluded.zone, '
      + 'updated_at = excluded.updated_at'
    ).bind(row.id, row.on_app, row.frames, row.zone, row.updated_at).run();
    await audit(env, 'exercise_pick', '', '', app + ':' + row.id + ' on=' + row.on_app + ' frames=' + row.frames
      + (row.zone ? ' zone=' + row.zone : ''));
    return json({ ok: true });
  }
  return json({ ok: false, error: 'not_found' }, 404);
}

/** A selection for other apps (?app=ka, the default: KA fitness; ?app=xems: the tablets'): public, CORS, 5 min. */
async function handleSelection(request, env) {
  const cors = { 'Access-Control-Allow-Origin': '*', 'Access-Control-Allow-Methods': 'GET, OPTIONS' };
  if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: cors });
  const app = appOf(new URL(request.url).searchParams.get('app') || 'ka');
  const rows = await env.DB.prepare(`SELECT id, on_app, frames, zone, updated_at FROM ${APPS[app].table}`).all();
  return new Response(JSON.stringify({ ok: true, app,
    ...selectionPayload(exerciseLibrary, rows.results, APPS[app].allByDefault) }), {
    headers: { ...JSON_HEADERS, ...cors, 'Cache-Control': 'public, max-age=300' },
  });
}

/** The admin's exercise picks for the tablets (public: nothing secret, the library itself ships in the app). */
async function handleExercises(env) {
  const rows = await env.DB.prepare('SELECT id, on_app, frames, zone, updated_at FROM exercise_picks').all();
  return new Response(JSON.stringify({ ok: true, ...picksPayload(rows.results) }), {
    headers: { ...JSON_HEADERS, 'Cache-Control': 'public, max-age=300' },
  });
}

function adminPage(env) {
  return new Response(adminHtml, { headers: { 'Content-Type': 'text/html; charset=utf-8' } });
}

// ─── Helpers ────────────────────────────────────────────────────────────────

async function mintToken(env, lic, deviceId) {
  const { mods, feat } = resolveEntitlements(lic.plan, lic.mods, lic.feat);
  const ems = await resolveEmsForLicense(env, lic);
  const payload = {
    v: 1,
    lic: lic.id,
    dev: deviceId,
    plan: lic.plan,
    mods,
    feat,
    ems,
    iat: now(),
    exp: lic.expires_at || 0,
  };
  return signToken(env.LICENSE_PRIVATE_KEY, payload);
}

async function uniqueLicenseId(env) {
  for (let i = 0; i < 5; i++) {
    const id = generateLicenseId();
    const exists = await env.DB.prepare('SELECT 1 FROM licenses WHERE id = ?').bind(id).first();
    if (!exists) return id;
  }
  throw new Error('Could not generate unique license ID');
}

/** The phase the tablet runs after this call: the server opens the setup; only the tablet's "done" closes it. */
function phaseAfter(act, body) {
  return act.setup && !body?.setup_done ? 'setup' : 'locked';
}

async function touchActivation(env, act, body) {
  await env.DB.prepare(
    `UPDATE activations SET last_seen = ?, device_model = ?, android = ?, app_version = ?, app_code = ?, lang = ?,
       ems_local = ?, setup = ?
     WHERE license_id = ? AND device_id = ?`,
  ).bind(
    now(), body.device_model || act.device_model, body.android || act.android,
    body.app_version || act.app_version, body.app_code || act.app_code,
    body.lang || act.lang,
    Array.isArray(body.ems_local) ? JSON.stringify(normMacList(body.ems_local)) : (act.ems_local || '[]'),
    body.setup_done ? 0 : (act.setup || 0),
    act.license_id, act.device_id,
  ).run();
}

async function rateLimit(env, key, max, windowSec) {
  const ts = now();
  const row = await env.DB.prepare('SELECT * FROM rate_limits WHERE key = ?').bind(key).first();
  if (!row || ts - row.window_start >= windowSec) {
    await env.DB.prepare(
      'INSERT OR REPLACE INTO rate_limits (key, count, window_start) VALUES (?, 1, ?)',
    ).bind(key, ts).run();
    if (Math.random() < 0.05) pruneRateLimits(env, ts);   // an old-row sweep now and then, not on every window
    return true;
  }
  if (row.count >= max) return false;
  await env.DB.prepare('UPDATE rate_limits SET count = count + 1 WHERE key = ?').bind(key).run();
  return true;
}

/** Drop rate-limit rows older than retention window (best-effort, non-blocking). */
async function pruneRateLimits(env, ts) {
  const cutoff = ts - LIMITS.rateLimitRetentionSec;
  await env.DB.prepare('DELETE FROM rate_limits WHERE window_start < ?').bind(cutoff).run();
}

async function audit(env, action, licenseId, deviceId, detail) {
  await env.DB.prepare(
    'INSERT INTO audit (ts, actor, action, license_id, device_id, detail) VALUES (?, ?, ?, ?, ?, ?)',
  ).bind(now(), 'api', action, licenseId || '', deviceId || '', detail || '').run();
}

/** Download APK (or any file) and return sha256 + size for the admin web form. */
async function fetchReleaseMeta(url) {
  if (!isHttpsUrl(url)) {
    return { ok: false, error: 'invalid_url', message: 'URL must be HTTPS' };
  }
  try {
    const res = await fetch(url, { redirect: 'follow' });
    if (!res.ok) {
      return { ok: false, error: 'fetch_failed', message: `HTTP ${res.status} for ${url}` };
    }
    const cl = parseInt(res.headers.get('content-length') || '0', 10);
    if (cl > LIMITS.maxApkBytes) {
      return { ok: false, error: 'too_large', message: `APK над ${LIMITS.maxApkBytes / (1024 * 1024)} MB` };
    }
    const buf = await res.arrayBuffer();
    const size = buf.byteLength;
    if (size < 1_000_000) {
      return { ok: false, error: 'too_small', message: 'File looks too small to be a valid APK' };
    }
    if (size > LIMITS.maxApkBytes) {
      return { ok: false, error: 'too_large', message: `APK над ${LIMITS.maxApkBytes / (1024 * 1024)} MB` };
    }
    const sha256 = await sha256Hex(new Uint8Array(buf));
    return { ok: true, sha256, size };
  } catch (e) {
    return { ok: false, error: 'fetch_failed', message: String(e.message || e) };
  }
}

async function readJsonBody(request, maxBytes = LIMITS.maxBodyBytes) {
  const cl = parseInt(request.headers.get('content-length') || '0', 10);
  if (cl > maxBytes) return null;
  try {
    const text = await request.text();
    if (text.length > maxBytes) return null;
    return JSON.parse(text);
  } catch {
    return null;
  }
}

function checkAdmin(request, env) {
  const auth = request.headers.get('Authorization') || '';
  if (!auth.startsWith('Basic ')) return false;
  const decoded = atob(auth.slice(6));
  const colon = decoded.indexOf(':');
  if (colon < 0) return false;
  const user = decoded.slice(0, colon);
  const pass = decoded.slice(colon + 1);
  return Boolean(sameText(user, env.ADMIN_USER || 'admin') & isAdminPassword(env, pass));
}

/** The admin password: Worker secret ADMIN_PASSWORD, else the built-in default (owner's choice: admin / kakadu1234). */
const DEFAULT_ADMIN_PASSWORD = 'kakadu1234';
function isAdminPassword(env, pass) {
  const p = String(pass || '').trim();
  return sameText(p, env.ADMIN_PASSWORD || DEFAULT_ADMIN_PASSWORD);
}

/** Compare without leaking where the first difference is. */
function sameText(a, b) {
  const x = new TextEncoder().encode(String(a));
  const y = new TextEncoder().encode(String(b));
  let d = x.length ^ y.length;
  for (let i = 0; i < Math.max(x.length, y.length); i++) d |= (x[i] || 0) ^ (y[i] || 0);
  return d === 0;
}

function json(obj, status = 200) {
  return new Response(JSON.stringify(obj), { status, headers: JSON_HEADERS });
}

function err(error, message) {
  return json({ ok: false, error, message }, 400);
}
