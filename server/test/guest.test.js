import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { cleanGuestData, putGuest, getGuest, withSignUp, isGuestId, GUEST_KEEP_SEC } from '../src/guest.js';
import { validReport } from '../src/bodyreport.js';

function fakeD1() {
  const db = new DatabaseSync(':memory:');
  db.exec('CREATE TABLE licenses (id TEXT PRIMARY KEY, studio_code TEXT)');
  db.exec(readFileSync(new URL('../migrations/0025_guest_reports.sql', import.meta.url), 'utf8'));
  db.exec("INSERT INTO licenses VALUES ('L1', 'ergo-line')");
  const stmt = (sql, args = []) => ({ bind: (...a) => stmt(sql, a), first: async () => db.prepare(sql).get(...args) ?? null, run: async () => db.prepare(sql).run(...args) });
  return { prepare: (sql) => stmt(sql) };
}
const T = Date.UTC(2026, 11, 20, 9);
const page = '<!doctype html><html lang=bg><head><meta charset=utf-8><style>body{margin:0}</style></head><body><main><h1>Анализ</h1>' + '<div class=card>x</div>'.repeat(20) + '</main></body></html>';
const data = { male: false, age: 38, h: 165, goal: 'fat', m: { t: T, w: 74, fat: 30.6, muscle: 48 } };

test('guest data: who, the goal and the weigh-in; nonsense refused; an unknown goal becomes none', () => {
  assert.deepEqual(cleanGuestData(data), data);
  assert.equal(cleanGuestData({ ...data, age: 7 }), null);
  assert.equal(cleanGuestData({ ...data, m: { w: 3 } }), null);
  assert.equal(cleanGuestData({ ...data, goal: '<x>' }).goal, '');
  assert.equal(cleanGuestData({ ...data, studio: 'ergoline' }).studio, 'ergoline');   // the tablet's studio
  assert.equal(cleanGuestData({ ...data, studio: 'Ergo line!' }).studio, undefined);
  assert.equal(cleanGuestData({ ...data, m: { w: 70, x: 'y'.repeat(9000) } }), null);
});

test('a guest page: stored with a random id, the studio code along; gone after 30 days', async () => {
  const db = fakeD1();
  const id = await putGuest(db, 'L1', T, page, data, 1000);
  assert.ok(isGuestId(id));
  const r = await getGuest(db, id, 2000);
  assert.equal(r.studio_code, 'ergo-line'); assert.equal(JSON.parse(r.data).goal, 'fat');
  assert.equal(await getGuest(db, id, 1000 + GUEST_KEEP_SEC + 1), null);
  assert.equal(await getGuest(db, '../x', 2000), null);
});

test('the sign-up button: a plain link over the page (still no script), its line by the goal', () => {
  const out = withSignUp(page, 'https://biocode.website/studio.html?s=ergoline&g=Ab3dEf7hJk9mNp2q', 'fat');
  assert.equal(validReport(T, out), null);
  assert.match(out, /<nav class=gsu>.*Създай безплатен профил.*<\/nav><\/main>/s);
  assert.match(out, /без да се губят мускули/);
  assert.match(out, /href="https:\/\/biocode\.website\/studio\.html\?s=ergoline&amp;g=Ab3dEf7hJk9mNp2q"/);
  assert.equal(withSignUp(page, '', 'fat'), page);   // no studio on XB-Studio → the page alone
});
