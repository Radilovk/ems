// A guest on the studio's scale (the tablet's Потребители → "⚖ Гост"): no client, no card. After the weigh-in the
// tablet sends the same detailed page a client gets on /b/ (ScaleShare.page) and the numbers; the trainer shows the
// QR, the guest opens GET /g/<id> on the phone — the page with a button "Създай безплатен профил" into the studio
// that measured (XB-Studio, studio.html?s=<studio>&g=<id>), which reads GET /v1/guest/<id> to fill the sign-up in.

export const GUEST_KEEP_SEC = 30 * 86400;
export const GUEST_DATA_MAX = 8 * 1024;
const GOALS = ['fat', 'tone', 'belly', 'cellulite', 'drain', 'muscle', 'back', 'massage', 'energy', 'antiage'];

export function isGuestId(id) {
  return typeof id === 'string' && /^[A-Za-z0-9]{16}$/.test(id);
}

export function newGuestId() {
  const abc = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789';
  const b = new Uint8Array(16);
  crypto.getRandomValues(b);
  let s = '';
  for (const x of b) s += abc[x % abc.length];
  return s;
}

/** The numbers from the tablet: who (sex, age, height), the goal and the weigh-in (ScaleUploader.item). null = bad. */
export function cleanGuestData(d) {
  if (!d || typeof d !== 'object' || Array.isArray(d)) return null;
  const age = Math.round(Number(d.age)), h = Math.round(Number(d.h));
  if (!(age >= 14 && age <= 99) || !(h >= 120 && h <= 230)) return null;
  const m = d.m;
  if (!m || typeof m !== 'object' || !(Number(m.w) >= 25 && Number(m.w) <= 300)) return null;
  const out = { male: d.male === true, age, h, goal: GOALS.includes(d.goal) ? d.goal : '', m };
  // the studio the tablet stands in (typed once on it): one license can serve tablets in several studios
  if (typeof d.studio === 'string' && /^[a-z0-9-]{2,40}$/.test(d.studio)) out.studio = d.studio;
  return JSON.stringify(out).length <= GUEST_DATA_MAX ? out : null;
}

export async function putGuest(db, licId, t, html, data, ts) {
  const id = newGuestId();
  await db.prepare('INSERT INTO guest_reports (id, license_id, t, html, data, created_at, expires_at) VALUES (?, ?, ?, ?, ?, ?, ?)')
    .bind(id, licId, t, html, JSON.stringify(data), ts, ts + GUEST_KEEP_SEC).run();
  return id;
}

export async function getGuest(db, id, ts) {
  if (!isGuestId(id)) return null;
  const r = await db.prepare('SELECT g.t, g.html, g.data, g.expires_at, l.studio_code FROM guest_reports g LEFT JOIN licenses l ON l.id = g.license_id WHERE g.id = ?')
    .bind(id).first();
  return r && r.expires_at >= ts ? r : null;
}

// one line under the numbers, by the goal: what the profile gives — plain, no promises
const LINE = {
  fat: 'Хранене, с което се свалят мазнини, без да се губят мускули.',
  belly: 'Висцералните мазнини първи отговарят на храненето — планът започва от тях.',
  tone: 'Стягането идва от мускулите: белтък, хранене и тренировки за това.',
  muscle: 'Мускулите растат от достатъчно белтък и храна — колко точно за Вас.',
  cellulite: 'Мазнини и вода — храненето е половината от резултата.',
  drain: 'Водата се управлява с храна, сол и движение.',
  back: 'Балансът на мускулите пази гърба — хранене и тренировки за това.',
  antiage: 'Възрастта на тялото се движи с мускулите и храненето.',
};
const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

/** The tablet's page with the sign-up button over its bottom (a plain link: the page stays without script). */
export function withSignUp(html, href, goal) {
  if (!href) return html;
  const css = '<style>body{padding-bottom:150px}.gsu{position:fixed;left:0;right:0;bottom:0;z-index:9;padding:0 12px 14px;'
    + 'animation:gsu .6s 1.6s cubic-bezier(.2,.8,.2,1) both}@keyframes gsu{from{transform:translateY(120%)}}'
    + '.gsu div{max-width:620px;margin:0 auto;padding:14px 12px 10px;border-radius:22px;border:1px solid rgba(127,127,127,.25);'
    + 'background:color-mix(in srgb,var(--card) 84%,transparent);-webkit-backdrop-filter:blur(18px);backdrop-filter:blur(18px);'
    + 'box-shadow:0 18px 40px -18px rgba(0,0,0,.5)}.gsu p{margin:0 4px 9px;font-size:14px;font-weight:650;line-height:1.35}'
    + '.gsu a{display:block;text-align:center;padding:16px;border-radius:16px;background:#22C55E;color:#fff;text-decoration:none;'
    + 'font-size:17px;font-weight:800}.gsu small{display:block;text-align:center;margin-top:7px;color:var(--m);font-size:12px}'
    + '@media (prefers-reduced-motion:reduce){.gsu{animation:none}}</style>';
  const bar = '<nav class=gsu><div><p>' + esc(LINE[goal] || 'Хранене и съвети, подредени по това измерване.') + '</p><a href="'
    + esc(href) + '">Създай безплатен профил</a><small>Индивидуален план по това измерване · 1 минута · данните вече са попълнени</small></div></nav>';
  let out = html.includes('</head>') ? html.replace('</head>', css + '</head>') : css + html;
  out = out.includes('</main>') ? out.replace('</main>', bar + '</main>') : out.replace('</body>', bar + '</body>');
  return out;
}

export function guestGonePage() {
  return '<!doctype html><html lang="bg"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
    + '<title>Телесен анализ</title><style>body{margin:0;min-height:100vh;display:grid;place-items:center;padding:24px;text-align:center;'
    + 'font:16px/1.5 system-ui,sans-serif;background:#f4f5f7;color:#111827}@media (prefers-color-scheme:dark){body{background:#121212;color:#e8e8e8}}'
    + 'p{color:#6b7280}</style></head><body><div><b style="font-size:20px">Анализът вече не е тук</b>'
    + '<p>Пази се 30 дни. Помолете в студиото за ново измерване.</p></div></body></html>';
}
