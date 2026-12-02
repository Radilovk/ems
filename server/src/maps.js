// Bluetens "Ритъм" — the shared library of YouTube clips' impulse maps (owner, 2026-12-02: "learning should take
// seconds"). A map is what the tablet's music engine heard in a clip — per 20 ms a level, a rhythm and a tone (the
// BluetensMaps "XBM1" file, 4 bytes a step), never the sound. The first tablet that learns a clip sends its map; every
// other tablet that adds the clip gets it at once instead of learning it again.
//   GET /v1/maps/yt/<id>   → the map bytes (application/octet-stream) or 404 — public: numbers, not content
//   PUT /v1/maps/yt/<id>   body: the map bytes; headers X-Xems-Token (the tablet's licence token), X-Xems-Device
import { now } from './utils.js';

export const MAP_MAX = 1900 * 1024;           // ≈ 2.6 hours of clip (D1 keeps a value up to 2 MB)
export const MAP_VERSION = 1;                 // the learning that made it: 1 = at 1× (2× maps were too coarse)
export const MAP_MAGIC = 0x58424d31;          // "XBM1", big-endian (Java DataOutputStream)

export const ytId = (s) => (/^[A-Za-z0-9_-]{11}$/.test(s || '') ? s : '');

function text(body, status = 200) {
  return new Response(body, { status, headers: { 'Content-Type': 'text/plain; charset=utf-8', 'Cache-Control': 'no-store' } });
}

/** A map as the tablet writes it: magic, a UTF name, n, then 4 bytes a step — n must match the length. */
export function mapOk(buf) {
  if (!buf || buf.length < 12) return false;
  const dv = new DataView(buf.buffer, buf.byteOffset, buf.byteLength);
  if (dv.getUint32(0) !== MAP_MAGIC) return false;
  const nameLen = dv.getUint16(4);
  const at = 6 + nameLen;
  if (at + 4 > buf.length) return false;
  const n = dv.getInt32(at);
  return n > 50 && n <= 1000000 && buf.length === at + 4 + n * 4;
}

/** PUT — verify(token) → bool, limit(key, max, sec) → bool */
export async function handleMapPut(request, env, id, verify, limit) {
  const yt = ytId(id);
  if (!yt) return text('ERR bad id\n', 400);
  const token = request.headers.get('X-Xems-Token') || '';
  const device = (request.headers.get('X-Xems-Device') || '').slice(0, 80);
  if (!token || !(await verify(token))) return text('ERR licence\n', 403);
  if (!(await limit(`maps:${device || 'x'}`, 60, 86400))) return text('ERR busy\n', 429);
  const cl = +(request.headers.get('Content-Length') || 0);
  if (cl > MAP_MAX) return text('ERR big\n', 413);
  const buf = new Uint8Array(await request.arrayBuffer());
  if (buf.length > MAP_MAX) return text('ERR big\n', 413);
  if (!mapOk(buf)) return text('ERR not a map\n', 400);
  await env.DB.prepare(
    'INSERT INTO yt_maps (id, v, ts, size, device, uses, body) VALUES (?, ?, ?, ?, ?, 0, ?) ' +
    'ON CONFLICT(id) DO UPDATE SET v = excluded.v, ts = excluded.ts, size = excluded.size, device = excluded.device, body = excluded.body',
  ).bind(yt, MAP_VERSION, now(), buf.length, device, buf).run();
  return text('OK\n');
}

/** GET — the map, or 404 (also for a map of an older learning) */
export async function handleMapGet(env, id) {
  const yt = ytId(id);
  if (!yt) return text('not found\n', 404);
  const row = await env.DB.prepare('SELECT body, v FROM yt_maps WHERE id = ?').bind(yt).first();
  if (!row || row.v !== MAP_VERSION) return text('not found\n', 404);
  await env.DB.prepare('UPDATE yt_maps SET uses = uses + 1 WHERE id = ?').bind(yt).run();
  const body = row.body instanceof ArrayBuffer ? new Uint8Array(row.body) : new Uint8Array(row.body);
  return new Response(body, { headers: { 'Content-Type': 'application/octet-stream', 'Cache-Control': 'public, max-age=3600' } });
}
