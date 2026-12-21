import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { putPart, listSnaps, getPart } from '../src/snapshot.js';

function fakeD1() {
  const db = new DatabaseSync(':memory:');
  for (const m of ['0001_init.sql', '0027_tablet_snapshots.sql']) {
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

const SHA = 'a'.repeat(64);
const up = (db, dev, parts, tag, ts) => (async () => {
  for (let i = 0; i < parts; i++) {
    const r = await putPart(db, 'L1', dev, { part: i, parts, sha: SHA, clients: 42, app_version: '1.1.685-ai',
      data: Buffer.from(`${tag}${i}`).toString('base64') }, ts);
    assert.equal(r.ok, true);
    assert.equal(r.done, i === parts - 1);
  }
})();

test('an upload in parts is listed only when complete; a new one replaces it at the end', async () => {
  const db = fakeD1();
  await putPart(db, 'L1', 'D1', { part: 0, parts: 2, sha: SHA, data: 'QQ==' }, 1);
  assert.equal((await listSnaps(db, 'L1', 'D2')).length, 0, 'half an upload is not offered');
  await up(db, 'D1', 3, 'old', 10);
  let l = await listSnaps(db, 'L1', 'D2');
  assert.equal(l.length, 1);
  assert.equal(l[0].clients, 42);
  assert.equal(l[0].mine, false);
  // a new upload half way: the old snapshot is still whole
  await putPart(db, 'L1', 'D1', { part: 0, parts: 2, sha: SHA, data: Buffer.from('new0').toString('base64') }, 20);
  assert.equal(Buffer.from((await getPart(db, 'L1', 'D1', 2)).data, 'base64').toString(), 'old2');
  await putPart(db, 'L1', 'D1', { part: 1, parts: 2, sha: SHA, data: Buffer.from('new1').toString('base64') }, 21);
  const g = await getPart(db, 'L1', 'D1', 0);
  assert.equal(g.parts, 2);
  assert.equal(Buffer.from(g.data, 'base64').toString(), 'new0');
  assert.equal((await getPart(db, 'L1', 'D1', 2)).error, 'part');
  assert.equal(db.raw.prepare('SELECT COUNT(*) n FROM tablet_snapshots').get().n, 2, 'no leftovers');
});

test('another licence sees nothing; bad input refused', async () => {
  const db = fakeD1();
  await up(db, 'D1', 1, 'x', 5);
  assert.equal((await listSnaps(db, 'L2', 'D9')).length, 0);
  assert.equal((await getPart(db, 'L2', 'D1', 0)).error, 'not_found');
  for (const b of [{ part: 0, parts: 0 }, { part: 2, parts: 2 }, { part: 0, parts: 1, sha: SHA, data: 'not base64!' },
    { part: 0, parts: 1, sha: 'x', data: 'QQ==' }, { part: 0, parts: 999, sha: SHA, data: 'QQ==' }]) {
    assert.ok((await putPart(db, 'L1', 'D1', b, 1)).error);
  }
});
