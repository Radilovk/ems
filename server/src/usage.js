// The machine's use, for the studio's accounting (docs/xems-usage-log.md): every procedure a tablet ran, sent once a
// day in one request (POST /v1/usage). Append-only in D1 (migration 0024: triggers refuse UPDATE / DELETE, a resend
// is ignored by the primary key). Read by the XEMS admin (all studios, filters, CSV) and by the studio's own admin
// in the booking app (aidiet, server-to-server: GET /v1/usage/studio with the studio's report code), which matches it against
// its booked hours.

export const USAGE_MAX_BYTES = 256 * 1024;
export const USAGE_MAX_ROWS = 500;          // per request; the tablet sends the rest in the next one
export const SHORT_S = 120;                 // under 2 min of work = a test: kept, never counted
export const MODES = ['manual', 'auto', 'ai', 'deepwave', 'face', 'massage', 'other'];
export const QUERY_MAX_ROWS = 2000;
export const STUDIO_MAX_DAYS = 93;

const str = (v, max) => (typeof v === 'string' ? v.replace(/[\u0000-\u001f\u007f]/g, ' ').trim().slice(0, max) : '');
const int = (v, lo, hi) => (Number.isFinite(v) && Math.floor(v) === v && v >= lo && v <= hi ? v : null);

/** One row from the tablet → the stored shape, or null. Start and end are ms; the start must be a real time. */
export function normRow(r, nowMs) {
  if (!r || typeof r !== 'object' || Array.isArray(r)) return null;
  const id = int(r.id, 1.5e12, nowMs + 86400000);
  if (id === null) return null;
  const end = int(r.end, id, id + 6 * 3600000);
  if (end === null) return null;
  const work = int(r.work, 0, Math.ceil((end - id) / 1000) + 5);
  if (work === null) return null;
  const mode = MODES.includes(r.mode) ? r.mode : 'other';
  const cid = int(r.cid ?? 0, 0, Number.MAX_SAFE_INTEGER) ?? 0;
  return {
    id,
    slot: int(r.slot ?? 0, 0, 63) ?? 0,
    end,
    work,
    mode,
    program: str(r.program, 80),
    client: cid > 0 ? str(r.client, 80) : '',
    cid,
    suit: str(r.suit, 40),
    stopped: r.stopped ? 1 : 0,
    short: work < SHORT_S ? 1 : 0,
  };
}

/** Store a tablet's rows (one batch); rows seen before are left as they were. Returns how many were valid. */
export async function putUsage(db, licId, devId, rows, ts, nowMs = ts * 1000) {
  const ok = (Array.isArray(rows) ? rows : []).slice(0, USAGE_MAX_ROWS).map((r) => normRow(r, nowMs)).filter(Boolean);
  if (!ok.length) return 0;
  await db.batch(ok.map((r) => db.prepare(
    `INSERT OR IGNORE INTO usage_log (license_id, device_id, id, slot, end_ms, work_s, mode, program, client,
     client_id, suit, stopped, short, received_at) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, ?14)`,
  ).bind(licId, devId, r.id, r.slot, r.end, r.work, r.mode, r.program, r.client, r.cid, r.suit, r.stopped, r.short, ts)));
  return ok.length;
}

/**
 * Filters from a query string (admin / studio): lic, dev, from / to (YYYY-MM-DD, the studio's local day is the
 * caller's business — these are UTC ms bounds), mode, q (client or program), tests=1 (include the short ones).
 */
export function usageFilter(params) {
  const p = (k) => String(params.get(k) ?? '').trim();
  const day = (s, add) => (/^\d{4}-\d{2}-\d{2}$/.test(s) ? Date.parse(s + 'T00:00:00Z') + add : null);
  const where = [];
  const args = [];
  const push = (sql, v) => { args.push(v); where.push(sql.replace('?', '?' + args.length)); };
  if (p('lic')) push('license_id = ?', p('lic').slice(0, 64));
  if (p('dev')) push('device_id = ?', p('dev').slice(0, 64));
  const from = day(p('from'), 0);
  const to = day(p('to'), 86400000);
  if (from !== null) push('id >= ?', from);
  if (to !== null) push('id < ?', to);
  if (MODES.includes(p('mode'))) push('mode = ?', p('mode'));
  if (p('q')) {
    args.push('%' + p('q').slice(0, 60).replace(/[%_]/g, '') + '%');
    where.push(`(client LIKE ?${args.length} OR program LIKE ?${args.length})`);
  }
  if (p('tests') !== '1') where.push('short = 0');
  return { where: where.length ? 'WHERE ' + where.join(' AND ') : '', args, from, to };
}

/** Rows (newest first, at most QUERY_MAX_ROWS) + the totals over everything that matches. */
export async function queryUsage(db, f, limit = QUERY_MAX_ROWS) {
  const n = Math.max(1, Math.min(QUERY_MAX_ROWS, limit | 0));
  const [rows, tot, byMode, byProg] = await Promise.all([
    db.prepare(`SELECT * FROM usage_log ${f.where} ORDER BY id DESC LIMIT ${n}`).bind(...f.args).all(),
    db.prepare(`SELECT COUNT(*) AS n, COALESCE(SUM(work_s), 0) AS work, COUNT(DISTINCT CASE WHEN client_id > 0
      THEN license_id || ':' || client_id END) AS clients, SUM(CASE WHEN client_id = 0 THEN 1 ELSE 0 END) AS guests
      FROM usage_log ${f.where}`).bind(...f.args).first(),
    db.prepare(`SELECT mode, COUNT(*) AS n, SUM(work_s) AS work FROM usage_log ${f.where} GROUP BY mode ORDER BY n DESC`)
      .bind(...f.args).all(),
    db.prepare(`SELECT program, mode, COUNT(*) AS n, SUM(work_s) AS work FROM usage_log ${f.where}
      GROUP BY program, mode ORDER BY n DESC LIMIT 30`).bind(...f.args).all(),
  ]);
  return {
    rows: rows.results || [],
    total: { n: tot?.n || 0, work: tot?.work || 0, clients: tot?.clients || 0, guests: tot?.guests || 0 },
    byMode: byMode.results || [],
    byProgram: byProg.results || [],
  };
}

const CSV_COLS = ['license_id', 'device_id', 'id', 'end_ms', 'slot', 'work_s', 'mode', 'program', 'client',
  'client_id', 'suit', 'stopped', 'short', 'received_at'];

/** The rows as CSV (UTF-8 with BOM, so Excel opens the Cyrillic right); times as ISO in UTC next to the ms. */
export function usageCsv(rows) {
  const q = (v) => {
    const s = String(v ?? '');
    return /[",;\n\r]/.test(s) || /^[=+\-@]/.test(s) ? '"' + s.replace(/^([=+\-@])/, "'$1").replace(/"/g, '""') + '"' : s;
  };
  const head = ['start_utc', 'end_utc', ...CSV_COLS];
  const lines = rows.map((r) => [new Date(r.id).toISOString(), new Date(r.end_ms).toISOString(),
    ...CSV_COLS.map((k) => r[k])].map(q).join(','));
  return '\uFEFF' + [head.join(','), ...lines].join('\r\n') + '\r\n';
}

/**
 * The studio's report code: made by the server per studio (licenses.usage_key), shown in the XEMS admin, typed once
 * into the studio's own admin. Short (owner: no long keys), safe because wrong tries are capped (index.js).
 */
export const KEY_MIN = 8;
const KEY_ABC = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';

export function newUsageKey() {
  const b = new Uint8Array(KEY_MIN);
  crypto.getRandomValues(b);
  let s = '';
  for (const x of b) s += KEY_ABC[x % KEY_ABC.length];
  return s;
}
export const KEY_FAILS_PER_HOUR = 20;

/** Constant-time compare of the studio key (server-to-server). */
export function keyOk(given, expected) {
  if (typeof given !== 'string' || typeof expected !== 'string' || expected.length < KEY_MIN) return false;
  if (given.length !== expected.length) return false;
  let d = 0;
  for (let i = 0; i < given.length; i++) d |= given.charCodeAt(i) ^ expected.charCodeAt(i);
  return d === 0;
}
