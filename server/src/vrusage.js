// VR headsets' use (docs/xems-usage-log.md §VR): the XEMS VR report agent on the headset (vr-report/) reads the
// system's own usage history (apps in front, display on, headset on) and sends it here a few times a day. It needs no
// tablet and no listener. First run: POST /v1/vr/hello → a key; then POST /v1/vr/usage with that key.
// The admin assigns a new headset to a studio once (Отчет → VR). Rows are append-only (migration 0024).

export const VR_KINDS = ['app', 'screen', 'power'];
export const VR_MAX_ROWS = 1000;
export const VR_MAX_BYTES = 256 * 1024;
export const VR_HEADSET_RE = /^[0-9a-f]{16}$/;
export const VR_SILENT_SEC = 2 * 86400;    // longer without a word = a warning in the admin

const str = (v, max) => (typeof v === 'string' ? v.replace(/[\u0000-\u001f\u007f]/g, ' ').trim().slice(0, max) : '');
const int = (v, lo, hi) => (Number.isFinite(v) && Math.floor(v) === v && v >= lo && v <= hi ? v : null);

export async function sha256Hex(s) {
  const d = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(String(s)));
  return [...new Uint8Array(d)].map((b) => b.toString(16).padStart(2, '0')).join('');
}

export function newKey() {
  const b = new Uint8Array(24);
  crypto.getRandomValues(b);
  return [...b].map((x) => x.toString(16).padStart(2, '0')).join('');
}

/** One interval from the agent → stored shape, or null. Max 24 h per interval (the agent splits longer ones). */
export function normVrRow(r, nowMs) {
  if (!r || typeof r !== 'object' || Array.isArray(r)) return null;
  if (!VR_KINDS.includes(r.kind)) return null;
  const id = int(r.id, 1.5e12, nowMs + 86400000);
  if (id === null) return null;
  const end = int(r.end, id, id + 86400000);
  if (end === null) return null;
  const pkg = r.kind === 'app' ? str(r.pkg, 120) : '';
  if (r.kind === 'app' && !/^[A-Za-z0-9_.]+$/.test(pkg)) return null;
  return { kind: r.kind, id, end, pkg, label: r.kind === 'app' ? str(r.label, 80) : '' };
}

/** The headset of a request, checked by its key; null when unknown or wrong. */
export async function headsetFor(db, id, key) {
  if (!VR_HEADSET_RE.test(String(id || '')) || typeof key !== 'string' || key.length !== 48) return null;
  const h = await db.prepare('SELECT * FROM vr_headsets WHERE id = ?').bind(id).first();
  if (!h || h.key_hash !== (await sha256Hex(key))) return null;
  return h;
}

/** First run: a new headset (or the same id again with a new key only while it has sent nothing). */
export async function helloHeadset(db, body, ts) {
  const id = String(body?.id || '');
  if (!VR_HEADSET_RE.test(id)) return { error: 'id' };
  const old = await db.prepare('SELECT id, covered_to FROM vr_headsets WHERE id = ?').bind(id).first();
  if (old && old.covered_to > 0) return { error: 'taken' };
  const key = newKey();
  await db.prepare(
    `INSERT OR REPLACE INTO vr_headsets (id, key_hash, license_id, label, model, serial, agent, first_seen, last_seen)
     VALUES (?1, ?2, NULL, '', ?3, ?4, ?5, ?6, ?6)`,
  ).bind(id, await sha256Hex(key), str(body.model, 60), str(body.serial, 60), str(body.agent, 20), ts).run();
  return { key };
}

/** Store the agent's intervals; covered_to only moves forward; gap stays once seen. */
export async function putVrUsage(db, h, body, ts, nowMs = ts * 1000) {
  const rows = (Array.isArray(body?.rows) ? body.rows : []).slice(0, VR_MAX_ROWS)
    .map((r) => normVrRow(r, nowMs)).filter(Boolean);
  const covered = int(body?.covered, 0, nowMs + 86400000) ?? 0;
  const list = rows.map((r) => db.prepare(
    `INSERT OR IGNORE INTO vr_usage (headset_id, kind, id, end_ms, pkg, label, received_at)
     VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7)`,
  ).bind(h.id, r.kind, r.id, r.end, r.pkg, r.label, ts));
  list.push(db.prepare(
    `UPDATE vr_headsets SET last_seen = ?1, covered_to = MAX(covered_to, ?2), gap = MAX(gap, ?3), agent = ?4
     WHERE id = ?5`,
  ).bind(ts, covered, body?.gap ? 1 : 0, str(body?.agent, 20) || h.agent || '', h.id));
  await db.batch(list);
  return rows.length;
}

/** Filters: lic, hs (headset), from / to (YYYY-MM-DD, UTC), kind, q (game name / package). */
export function vrFilter(params) {
  const p = (k) => String(params.get(k) ?? '').trim();
  const day = (s, add) => (/^\d{4}-\d{2}-\d{2}$/.test(s) ? Date.parse(s + 'T00:00:00Z') + add : null);
  const where = [];
  const args = [];
  const push = (sql, v) => { args.push(v); where.push(sql.replaceAll('?', '?' + args.length)); };
  if (p('lic')) push('h.license_id = ?', p('lic').slice(0, 64));
  if (VR_HEADSET_RE.test(p('hs'))) push('u.headset_id = ?', p('hs'));
  const from = day(p('from'), 0);
  const to = day(p('to'), 86400000);
  if (from !== null) push('u.id >= ?', from);
  if (to !== null) push('u.id < ?', to);
  push('u.kind = ?', VR_KINDS.includes(p('kind')) ? p('kind') : 'app');
  if (p('q')) push('(u.label LIKE ? OR u.pkg LIKE ?)', '%' + p('q').slice(0, 60).replace(/[%_]/g, '') + '%');
  return { where: 'WHERE ' + where.join(' AND '), args };
}

export async function queryVr(db, f, limit = 2000) {
  const n = Math.max(1, Math.min(2000, limit | 0));
  const from = 'FROM vr_usage u LEFT JOIN vr_headsets h ON h.id = u.headset_id';
  const [rows, tot, byApp] = await Promise.all([
    db.prepare(`SELECT u.*, h.license_id, h.label AS headset_label ${from} ${f.where} ORDER BY u.id DESC LIMIT ${n}`)
      .bind(...f.args).all(),
    db.prepare(`SELECT COUNT(*) AS n, COALESCE(SUM((u.end_ms - u.id) / 1000), 0) AS secs ${from} ${f.where}`)
      .bind(...f.args).first(),
    db.prepare(`SELECT u.pkg, MAX(u.label) AS label, COUNT(*) AS n, SUM((u.end_ms - u.id) / 1000) AS secs
      ${from} ${f.where} GROUP BY u.pkg ORDER BY secs DESC LIMIT 30`).bind(...f.args).all(),
  ]);
  return {
    rows: rows.results || [],
    total: { n: tot?.n || 0, secs: tot?.secs || 0 },
    byApp: byApp.results || [],
  };
}

/** The headsets for the admin, with a warning flag: silent too long or a hole in the history. */
export async function listHeadsets(db, ts) {
  const { results } = await db.prepare(
    `SELECT h.*, l.customer FROM vr_headsets h LEFT JOIN licenses l ON l.id = h.license_id
     ORDER BY h.last_seen DESC LIMIT 300`,
  ).all();
  return (results || []).map((h) => {
    const { key_hash, ...rest } = h;
    return { ...rest, silent: ts - h.last_seen > VR_SILENT_SEC ? 1 : 0 };
  });
}

const CSV_COLS = ['headset_id', 'license_id', 'kind', 'pkg', 'label', 'id', 'end_ms', 'received_at'];

export function vrCsv(rows) {
  const q = (v) => {
    const s = String(v ?? '');
    return /[",;\n\r]/.test(s) || /^[=+\-@]/.test(s) ? '"' + s.replace(/^([=+\-@])/, "'$1").replace(/"/g, '""') + '"' : s;
  };
  const head = ['start_utc', 'end_utc', 'minutes', ...CSV_COLS];
  const lines = rows.map((r) => [new Date(r.id).toISOString(), new Date(r.end_ms).toISOString(),
    ((r.end_ms - r.id) / 60000).toFixed(1), ...CSV_COLS.map((k) => r[k])].map(q).join(','));
  return '\uFEFF' + [head.join(','), ...lines].join('\r\n') + '\r\n';
}
