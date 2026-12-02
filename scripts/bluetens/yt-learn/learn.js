// The YouTube learning path of yt-xems.js in a real Chromium (docs/xems-bluetens.md § YouTube): a local 20 s clip with a
// 140 BPM kick, XEMSYT.learn(2, silent) → the bands per 20 ms of the clip's own time → kicks on the beat.
const { chromium } = require('playwright');
const http = require('http'), fs = require('fs'), path = require('path');
const srv = http.createServer((q, r) => { const f = path.join(process.env.OUT, q.url === '/' ? 'index.html' : q.url.slice(1)); if (!fs.existsSync(f)) { r.writeHead(404); return r.end(); } const ty = f.endsWith('.wav') ? 'audio/wav' : 'text/html'; r.writeHead(200, {'Content-Type': ty}); fs.createReadStream(f).pipe(r); }).listen(8765);
(async () => {
  const b = await chromium.launch({ args: ['--autoplay-policy=no-user-gesture-required'] });
  const p = await b.newPage();
  const rows = []; let ended = false;
  await p.exposeFunction('_learn', (s, h) => { if (s) rows.push(...s.split(';')); });
  await p.exposeFunction('_end', () => { ended = true; });
  await p.addInitScript(() => { window.XemsTube = { t(){}, learn(s,h){ window._learn(s,h); }, learnEnd(){ window._end(); } }; });
  await p.addInitScript({ path: path.join(__dirname, '../../../branding/bluetens/yt-xems.js') });
  await p.goto('http://127.0.0.1:8765/');
  await p.waitForFunction(() => document.querySelector('video').readyState >= 3);
  const ok = await p.evaluate(() => XEMSYT.learn(1, true));
  const t0 = Date.now();
  while (!ended && Date.now() - t0 < 40000) await p.waitForTimeout(200);
  console.log('learn ok', ok, 'ended', ended, 'took', Date.now() - t0, 'ms, rows', rows.length);
  // onsets: bass energy jumps
  const m = new Map(); for (const r of rows) { const f = r.split(',').map(Number); if (!m.has(f[0]) || f[1] > m.get(f[0])[0]) m.set(f[0], [f[1], f[2]]); }
  const ks = [...m.keys()].sort((a, b) => a - b);
  console.log('buckets', ks[0], '..', ks[ks.length - 1], 'distinct', ks.length);
  const on = []; let prev = 0;
  for (const k of ks) { const e = m.get(k)[1]; if (e > 4 * prev + 1e4 && (!on.length || k - on[on.length - 1] > 10)) on.push(k); prev = e; }
  const beatB = 60000 / 140 / 20;
  const errs = on.map(k => { const x = k / beatB; return Math.abs(x - Math.round(x)) * beatB * 20; });
  console.log('onsets', on.length, 'first', on.slice(0, 6).map(k => k * 20), 'mean err ms', (errs.reduce((a, b) => a + b, 0) / errs.length).toFixed(1));
  const fail = !ended || ks.length < 990 || on.length < 44 || on.length > 49 || errs.reduce((a, b) => a + b, 0) / errs.length > 12;
  console.log(fail ? 'yt learn FAILED' : 'yt learn OK');
  await b.close(); srv.close();
  process.exit(fail ? 1 : 0);
})();
// the gate: run.sh reads these lines
