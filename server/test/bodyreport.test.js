import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { validReport, putReport, dropReport, reportAt, getReport, REPORT_MAX_CHARS } from '../src/bodyreport.js';

function fakeD1() {
  const db = new DatabaseSync(':memory:');
  db.exec(readFileSync(new URL('../migrations/0023_body_report.sql', import.meta.url), 'utf8'));
  const stmt = (sql, args = []) => ({
    bind: (...a) => stmt(sql, a),
    first: async () => db.prepare(sql).get(...args) ?? null,
    run: async () => db.prepare(sql).run(...args),
  });
  return { prepare: (sql) => stmt(sql) };
}
const T = Date.UTC(2026, 11, 16, 9);
const page = (x = '') => '<!doctype html><html lang=bg><head><meta charset=utf-8><style>body{margin:0}</style></head><body><main><h1>Анализ на тялото</h1>'
  + '<div class=card>'.repeat(10) + x + '</main></body></html>';

test('validReport: a plain page passes; scripts, handlers, wrong size and t do not', () => {
  assert.equal(validReport(T, page()), null);
  assert.equal(validReport(T, page('<script>alert(1)</script>')), 'active content');
  assert.equal(validReport(T, page('<img src=x onerror=alert(1)>')), 'active content');
  assert.equal(validReport(T, page('<iframe src=x>')), 'active content');
  assert.equal(validReport(T, page('<a href="javascript:alert(1)">x</a>')), 'active content');
  assert.equal(validReport(T, page('<p>It depends on = the scale, one=two</p>')), null);   // plain text is not a handler
  assert.equal(validReport(T, 'x'.repeat(300)), 'doctype');
  assert.equal(validReport(T, page('x'.repeat(REPORT_MAX_CHARS))), 'size');
  assert.equal(validReport(123, page()), 't');
  assert.equal(validReport(T + 0.5, page()), 't');
});

test('one page per client, the newest weigh-in wins; deleting its weigh-in drops it', async () => {
  const db = fakeD1();
  assert.equal(await reportAt(db, 'L', 'c1'), 0);
  await putReport(db, 'L', 'c1', T, page('A'), 1);
  await putReport(db, 'L', 'c1', T - 864e5, page('old'), 2);     // an older weigh-in does not replace it
  assert.match((await getReport(db, 'L', 'c1')).html, /A</);
  await putReport(db, 'L', 'c1', T + 864e5, page('B'), 3);
  assert.equal(await reportAt(db, 'L', 'c1'), T + 864e5);
  assert.equal(await reportAt(db, 'L', 'c2'), 0);
  await dropReport(db, 'L', 'c1', T);                             // not the stored one: stays
  assert.equal(await reportAt(db, 'L', 'c1'), T + 864e5);
  await dropReport(db, 'L', 'c1', T + 864e5);
  assert.equal(await getReport(db, 'L', 'c1'), null);
});
