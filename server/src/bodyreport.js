// The detailed body analysis (the tablet's "Обобщение" → "Подробен" web page) of the client's latest weigh-in.
// The tablet builds it (ScaleShare.page, the same file it shares), without the figure's picture and the raw
// impedances, and sends it after each weigh-in; one per client is kept. The client opens it by their card id:
// GET /b/<cardId>, served with a policy that runs no script and loads nothing from outside.

export const REPORT_MAX_CHARS = 256 * 1024;

/** The page from the tablet: an HTML document of a sane size, with no script. null when fine, else what is wrong. */
export function validReport(t, html) {
  if (!Number.isInteger(t) || t < 1.5e12 || t > 4e12) return 't';
  if (typeof html !== 'string' || html.length < 200 || html.length > REPORT_MAX_CHARS) return 'size';
  if (!/^<!doctype html>/i.test(html)) return 'doctype';
  if (/<\s*(script|iframe|object|embed|link|base)\b|<meta\s+http-equiv|<[^>]*\son[a-z]+\s*=|javascript:/i.test(html)) return 'active content';
  return null;
}

/** Keep the newest page (a page of an older weigh-in than the stored one is ignored). */
export async function putReport(db, licId, clientKey, t, html, ts) {
  await db.prepare(
    `INSERT INTO body_reports (license_id, client_key, t, html, created_at) VALUES (?1, ?2, ?3, ?4, ?5)
     ON CONFLICT (license_id, client_key) DO UPDATE SET t = ?3, html = ?4, created_at = ?5 WHERE ?3 >= body_reports.t`,
  ).bind(licId, clientKey, t, html, ts).run();
}

/** The weigh-in removed on the tablet: its page goes too. */
export async function dropReport(db, licId, clientKey, t) {
  await db.prepare('DELETE FROM body_reports WHERE license_id = ? AND client_key = ? AND t = ?')
    .bind(licId, clientKey, t).run();
}

/** The t of the stored page (0 when none). */
export async function reportAt(db, licId, clientKey) {
  const r = await db.prepare('SELECT t FROM body_reports WHERE license_id = ? AND client_key = ?')
    .bind(licId, clientKey).first();
  return r ? r.t : 0;
}

export async function getReport(db, licId, clientKey) {
  return db.prepare('SELECT t, html FROM body_reports WHERE license_id = ? AND client_key = ?')
    .bind(licId, clientKey).first();
}

/** No script, nothing from outside: the page is styles and data: images only. */
export const REPORT_CSP = "default-src 'none'; style-src 'unsafe-inline'; img-src data:; base-uri 'none'; form-action 'none'";

export function noReportPage() {
  return '<!doctype html><html lang="bg"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
    + '<title>Телесен анализ</title><style>body{margin:0;min-height:100vh;display:grid;place-items:center;padding:24px;text-align:center;'
    + 'font:16px/1.5 system-ui,sans-serif;background:#f4f5f7;color:#111827}@media (prefers-color-scheme:dark){body{background:#121212;color:#e8e8e8}}'
    + 'p{color:#6b7280}</style></head><body><div><b style="font-size:20px">Подробният анализ още го няма</b>'
    + '<p>Ще се появи тук след следващото измерване на кантара в студиото.</p></div></body></html>';
}
