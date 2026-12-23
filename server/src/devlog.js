// A device's diagnostic log from the tablet (POST /v1/devlog): today the scale's connection log, so a scale that
// will not connect is read from the database instead of asking for the tablet. Text only, capped, kept 14 days.

export const DEVLOG_MAX_CHARS = 60000;
export const DEVLOG_KINDS = ['scale', 'band', 'suit', 'voice'];

/** The row to store, or null when the body is not a log we keep. */
export function devlogRow(body) {
  const kind = String(body?.kind || '');
  if (!DEVLOG_KINDS.includes(kind)) return null;
  const text = typeof body?.text === 'string' ? body.text : '';
  if (!text.trim()) return null;
  // the newest lines matter most: keep the tail when it is too long
  return { kind, text: text.length > DEVLOG_MAX_CHARS ? text.slice(text.length - DEVLOG_MAX_CHARS) : text };
}

export async function logDevice(env, device, row, ts = Date.now()) {
  await env.DB.prepare('INSERT INTO device_log (ts, device, kind, text) VALUES (?, ?, ?, ?)')
    .bind(Math.floor(ts / 1000), String(device || '').slice(0, 40), row.kind, row.text).run();
  if (Math.random() < 0.1) {
    await env.DB.prepare('DELETE FROM device_log WHERE ts < ?').bind(Math.floor(ts / 1000) - 14 * 86400).run();
  }
}
