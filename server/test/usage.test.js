import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { normRow, putUsage, usageFilter, queryUsage, usageCsv, keyOk, newUsageKey, SHORT_S } from '../src/usage.js';
import {
  normVrRow, helloHeadset, headsetFor, putVrUsage, vrFilter, queryVr, listHeadsets, vrCsv,
} from '../src/vrusage.js';

function fakeD1() {
  const db = new DatabaseSync(':memory:');
  for (const m of ['0001_init.sql', '0024_usage_log.sql']) {
    db.exec(readFileSync(new URL('../migrations/' + m, import.meta.url), 'utf8'));
  }
  const stmt = (sql, args = []) => ({
    bind: (...a) => stmt(sql, a),
    all: async () => ({ results: db.prepare(sql).all(...args) }),
    first: async () => db.prepare(sql).get(...args) ?? null,
    run: async () => db.prepare(sql).run(...args),
  });
  return { raw: db, prepare: (sql) => stmt(sql), batch: async (list) => { for (const s of list) await s.run(); } };
}

const T0 = Date.parse('2026-12-10T09:00:00Z');
const NOW = T0 + 30 * 86400000;
const row = (o = {}) => ({ id: T0, end: T0 + 25 * 60000, work: 24 * 60, mode: 'deepwave', program: 'Корем — лифт',
  client: 'Мария', cid: 7, suit: 'bodytech', ...o });

test('normRow keeps a real procedure, marks a short one, drops nonsense', () => {
  const r = normRow(row(), NOW);
  assert.equal(r.mode, 'deepwave');
  assert.equal(r.short, 0);
  assert.equal(r.client, 'Мария');
  assert.equal(normRow(row({ work: SHORT_S - 1, end: T0 + 200000 }), NOW).short, 1);
  assert.equal(normRow(row({ cid: 0 }), NOW).client, '', 'a guest carries no name');
  assert.equal(normRow(row({ mode: 'x' }), NOW).mode, 'other');
  for (const bad of [null, [], row({ id: 5 }), row({ end: T0 - 1 }), row({ work: 99999 }), row({ id: NOW + 2 * 86400000 })]) {
    assert.equal(normRow(bad, NOW), null);
  }
});

test('usage_log is append-only: resend ignored, UPDATE / DELETE refused', async () => {
  const db = fakeD1();
  assert.equal(await putUsage(db, 'L1', 'dev1', [row(), row({ id: T0 + 3600000, end: T0 + 3700000, work: 60 })], 100, NOW), 2);
  await putUsage(db, 'L1', 'dev1', [row({ program: 'changed' })], 200, NOW);
  const all = db.raw.prepare('SELECT * FROM usage_log ORDER BY id').all();
  assert.equal(all.length, 2);
  assert.equal(all[0].program, 'Корем — лифт');
  assert.throws(() => db.raw.prepare('DELETE FROM usage_log').run(), /append-only/);
  assert.throws(() => db.raw.prepare("UPDATE usage_log SET client = ''").run(), /append-only/);
});

test('filters and totals: tests left out unless asked, search by client', async () => {
  const db = fakeD1();
  await putUsage(db, 'L1', 'dev1', [row(), row({ id: T0 + 3600000, end: T0 + 3700000, work: 60 }),
    row({ id: T0 + 86400000, end: T0 + 86400000 + 1800000, work: 1500, mode: 'manual', client: 'Иван', cid: 9 })], 1, NOW);
  await putUsage(db, 'L2', 'dev2', [row()], 1, NOW);
  let r = await queryUsage(db, usageFilter(new URLSearchParams('lic=L1')));
  assert.equal(r.total.n, 2);
  assert.equal(r.total.clients, 2);
  r = await queryUsage(db, usageFilter(new URLSearchParams('lic=L1&tests=1')));
  assert.equal(r.total.n, 3);
  r = await queryUsage(db, usageFilter(new URLSearchParams('lic=L1&q=Иван')));
  assert.equal(r.rows.length, 1);
  r = await queryUsage(db, usageFilter(new URLSearchParams('from=2026-12-11&to=2026-12-11')));
  assert.equal(r.rows.length, 1);
  assert.equal(r.rows[0].mode, 'manual');
  r = await queryUsage(db, usageFilter(new URLSearchParams("q=%' OR 1=1 --")));
  assert.equal(r.rows.length, 0);
  const csv = usageCsv((await queryUsage(db, usageFilter(new URLSearchParams('lic=L1')))).rows);
  assert.ok(csv.startsWith('\uFEFFstart_utc,end_utc,license_id'));
  assert.ok(csv.includes('Мария'));
  assert.ok(usageCsv([{ ...row(), end_ms: T0, client: '=cmd()' }]).includes(`"'=cmd()"`), 'no formula injection');
});

test('the studio key compares exactly and needs 8+ characters', () => {
  assert.ok(keyOk('ab12cd34', 'ab12cd34'));
  assert.ok(!keyOk('ab12cd3', 'ab12cd3'), 'under 8 is refused');
  const nk = newUsageKey();
  assert.match(nk, /^[2-9A-HJ-NP-Z]{8}$/, 'eight easy characters, no 0/O/1/I');
  assert.notEqual(nk, newUsageKey());
  const k = 'x'.repeat(32);
  assert.ok(keyOk(k, k));
  assert.ok(!keyOk(k + 'y', k));
  assert.ok(!keyOk('short', 'short'));
  assert.ok(!keyOk(k, undefined));
});

test('VR: hello → key, rows stored once, wrong key refused, append-only', async () => {
  const db = fakeD1();
  const id = '0123456789abcdef';
  const { key } = await helloHeadset(db, { id, model: 'Quest 3', agent: '1.0' }, 10);
  assert.equal(key.length, 48);
  assert.equal(await headsetFor(db, id, 'f'.repeat(48)), null);
  const h = await headsetFor(db, id, key);
  assert.ok(h);
  const rows = [
    { kind: 'app', id: T0, end: T0 + 1200000, pkg: 'com.beatgames.beatsaber', label: 'Beat Saber' },
    { kind: 'screen', id: T0 - 60000, end: T0 + 1300000 },
    { kind: 'app', id: T0, end: T0 + 1, pkg: 'bad pkg!' },
  ];
  assert.equal(await putVrUsage(db, h, { rows, covered: T0 + 1300000, agent: '1.0' }, 20, NOW), 2);
  await putVrUsage(db, h, { rows, covered: T0, gap: true }, 30, NOW);
  assert.equal(db.raw.prepare('SELECT COUNT(*) AS n FROM vr_usage').get().n, 2);
  const hs = db.raw.prepare('SELECT * FROM vr_headsets').get();
  assert.equal(hs.covered_to, T0 + 1300000, 'covered only moves forward');
  assert.equal(hs.gap, 1);
  assert.deepEqual(await helloHeadset(db, { id }, 40), { error: 'taken' }, 'a reporting headset keeps its key');
  assert.throws(() => db.raw.prepare('DELETE FROM vr_usage').run(), /append-only/);
  const r = await queryVr(db, vrFilter(new URLSearchParams('q=Beat')));
  assert.equal(r.rows.length, 1);
  assert.equal(r.total.secs, 1200);
  assert.ok(vrCsv(r.rows).includes('Beat Saber'));
  const list = await listHeadsets(db, 30 + 3 * 86400);
  assert.equal(list[0].silent, 1);
  assert.equal(list[0].key_hash, undefined, 'the key hash never leaves the server');
  assert.equal(normVrRow({ kind: 'app', id: T0, end: T0 + 2 * 86400000, pkg: 'a.b' }, NOW), null);
});
