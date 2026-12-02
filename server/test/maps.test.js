import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import { DatabaseSync } from 'node:sqlite';
import { readFileSync, readdirSync } from 'node:fs';
import { handleMapPut, handleMapGet, mapOk, ytId, MAP_MAGIC } from '../src/maps.js';

function d1() {
  const db = new DatabaseSync(':memory:');
  for (const f of readdirSync(new URL('../migrations/', import.meta.url)).sort()) {
    db.exec(readFileSync(new URL('../migrations/' + f, import.meta.url), 'utf8'));
  }
  const stmt = (sql) => ({
    sql, args: [],
    bind(...a) { this.args = a; return this; },
    run() { return db.prepare(this.sql).run(...this.args); },
    all() { return { results: db.prepare(this.sql).all(...this.args) }; },
    first() { return db.prepare(this.sql).get(...this.args) ?? null; },
  });
  return { db, prepare: stmt };
}

/** A map as BluetensMaps.save writes it (DataOutputStream: big-endian). */
function map(n, name = 'Клип') {
  const nb = new TextEncoder().encode(name);
  const buf = new Uint8Array(4 + 2 + nb.length + 4 + n * 4);
  const dv = new DataView(buf.buffer);
  dv.setUint32(0, MAP_MAGIC);
  dv.setUint16(4, nb.length);
  buf.set(nb, 6);
  dv.setInt32(6 + nb.length, n);
  for (let i = 0; i < n * 4; i++) buf[10 + nb.length + i] = i & 255;
  return buf;
}

const put = (env, id, body, ok = true, token = 'T') => handleMapPut(
  new Request('https://x.test/v1/maps/yt/' + id, { method: 'PUT', body, headers: { 'X-Xems-Token': token, 'X-Xems-Device': 'dev1' } }),
  env, id, async () => ok, async () => true);

describe('YouTube impulse maps', () => {
  it('ids: 11 YouTube characters only', () => {
    assert.equal(ytId('dQw4w9WgXcQ'), 'dQw4w9WgXcQ');
    assert.equal(ytId('dQw4w9WgXc'), '');
    assert.equal(ytId("dQw4w9WgXc'"), '');
  });
  it('a map is checked by its own shape', () => {
    assert.equal(mapOk(map(3000)), true);
    const bad = map(3000);
    bad[0] = 0;
    assert.equal(mapOk(bad), false);
    assert.equal(mapOk(map(3000).slice(0, 100)), false);
  });
  it('one tablet sends, another gets it', async () => {
    const env = { DB: d1() };
    const m = map(9000);
    assert.equal(await (await put(env, 'dQw4w9WgXcQ', m)).text(), 'OK\n');
    const r = await handleMapGet(env, 'dQw4w9WgXcQ');
    assert.equal(r.status, 200);
    assert.deepEqual(new Uint8Array(await r.arrayBuffer()), m);
    assert.equal(env.DB.db.prepare('SELECT uses FROM yt_maps').get().uses, 1);
  });
  it('no licence, no store; not a map, no store; unknown → 404', async () => {
    const env = { DB: d1() };
    assert.equal((await put(env, 'dQw4w9WgXcQ', map(3000), false)).status, 403);
    assert.equal((await put(env, 'dQw4w9WgXcQ', new Uint8Array(500))).status, 400);
    assert.equal((await handleMapGet(env, 'dQw4w9WgXcQ')).status, 404);
    assert.equal((await handleMapGet(env, 'nope')).status, 404);
  });
  it('a newer learning replaces the older', async () => {
    const env = { DB: d1() };
    await put(env, 'dQw4w9WgXcQ', map(3000));
    await put(env, 'dQw4w9WgXcQ', map(4000));
    const got = new Uint8Array(await (await handleMapGet(env, 'dQw4w9WgXcQ')).arrayBuffer());
    assert.equal(got.length, map(4000).length);
  });
});
