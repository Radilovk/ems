import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { joinByStudioCode } from '../src/studiojoin.js';

// the real schema (every migration in order), the owner licence (Burgas, "xbody") and its tablet in Ergoline
function setup() {
  const db = new DatabaseSync(':memory:');
  const dir = new URL('../migrations/', import.meta.url);
  for (const f of readdirSync(dir).filter((x) => x.endsWith('.sql')).sort()) {
    for (const st of readFileSync(new URL(f, dir), 'utf8').split(/;\s*$/m)) { try { db.exec(st); } catch { /* data fixes of other rows */ } }
  }
  db.prepare("INSERT INTO licenses (id, key_hash, plan, mods, feat, max_devices, expires_at, status, created_at, studio_code) VALUES ('L-OWN', 'h', 'pro', '[\"scale\"]', '[\"deepwave\"]', 5, 2000000000, 'active', 1, 'xbody')").run();
  db.prepare("INSERT INTO activations (license_id, device_id, first_seen, last_seen, status, deepwave) VALUES ('L-OWN', 'AAAAAAAAAAAAAAAA', 1, 1, 'active', 2)").run();
  const stmt = (sql, args = []) => ({ bind: (...a) => stmt(sql, a), first: async () => db.prepare(sql).get(...args) ?? null,
    all: async () => ({ results: db.prepare(sql).all(...args) }), run: async () => ({ meta: { changes: Number(db.prepare(sql).run(...args).changes) } }) });
  const env = { DB: { prepare: (s) => stmt(s) }, OWNER_LICENSE: 'L-OWN' };
  const log = [];
  let n = 0;
  const d = {
    studioById: async (_e, id) => (['ergoline', 'sofia'].includes(id) ? id : ''),
    mintToken: async (_e, lic, dev) => `T:${lic.id}:${dev}`,
    touchActivation: async () => {},
    audit: async (_e, a, lic, dev, det) => { log.push([a, lic, det]); },
    uniqueLicenseId: async () => `L-NEW-${++n}`,
    json: (o, status = 200) => ({ status, o }),
    err: (code, message) => ({ status: 400, o: { ok: false, error: code, message } }),
  };
  return { db, env, d, log };
}
const go = (s, key, dev = 'AAAAAAAAAAAAAAAA', more = {}) => joinByStudioCode(s.env, { key, device_id: dev, device_model: 'Tab', ...more }, dev, s.d);

test('„ergoline“ on the Ergoline tablet: Ergoline gets its own licence (the owner\'s plan), the tablet moves to it in setup, the studio\'s Deep Wave tablet (3)', async () => {
  const s = setup();
  const r = await go(s, '  ERGOLINE ');   // the field types capitals
  assert.equal(r.o.ok, true); assert.equal(r.o.phase, 'setup'); assert.equal(r.o.studio, 'ergoline'); assert.equal(r.o.deepwave, 3);
  const lic = s.db.prepare("SELECT * FROM licenses WHERE studio_code = 'ergoline'").get();
  assert.equal(lic.studio_join, 1); assert.equal(lic.plan, 'pro'); assert.equal(lic.mods, '["scale"]'); assert.equal(lic.feat, '["deepwave"]');
  assert.equal(lic.expires_at, 2000000000); assert.equal(lic.customer, 'ergoline');
  assert.equal(r.o.token, `T:${lic.id}:AAAAAAAAAAAAAAAA`);
  const rows = s.db.prepare("SELECT license_id, status, setup, deepwave FROM activations WHERE device_id = 'AAAAAAAAAAAAAAAA' ORDER BY license_id").all().map((x) => ({ ...x }));
  assert.deepEqual(rows, [{ license_id: 'L-NEW-1', status: 'active', setup: 1, deepwave: 3 }, { license_id: 'L-OWN', status: 'moved', setup: 0, deepwave: 2 }]);
  // again (the same tablet, after „Край на настройката“): the same licence, locked, nothing new made
  s.db.prepare("UPDATE activations SET setup = 0 WHERE license_id = 'L-NEW-1'").run();
  s.db.prepare("UPDATE activations SET deepwave = 0 WHERE license_id = 'L-NEW-1'").run();   // an active tablet with none
  const r2 = await go(s, 'ergoline');
  assert.equal(r2.o.phase, 'locked'); assert.equal(r2.o.deepwave, 3); assert.equal(s.db.prepare('SELECT COUNT(*) AS n FROM licenses').get().n, 2);
});

test('a second, new tablet (waiting for approval) joins the same licence, Deep Wave in the menu; up to 3', async () => {
  const s = setup();
  await go(s, 'ergoline');
  s.db.prepare("INSERT INTO activations (license_id, device_id, first_seen, last_seen, status) VALUES ('L-OWN', 'BBBBBBBBBBBBBBBB', 1, 1, 'pending')").run();
  const r = await go(s, 'ergoline', 'BBBBBBBBBBBBBBBB');
  assert.equal(r.o.ok, true);
  const b = s.db.prepare("SELECT license_id, status, deepwave FROM activations WHERE device_id = 'BBBBBBBBBBBBBBBB'").all().map((x) => ({ ...x }));
  assert.deepEqual(b, [{ license_id: 'L-NEW-1', status: 'active', deepwave: 3 }]);   // the waiting row is gone
  await go(s, 'ergoline', 'CCCCCCCCCCCCCCCC');
  assert.equal((await go(s, 'ergoline', 'DDDDDDDDDDDDDDDD')).o.error, 'device_limit');
});

test('never: Burgas (xbody), the App Store demo, a licence made in the admin panel, a studio not on XB-Studio, a licence key', async () => {
  const s = setup();
  for (const k of ['xbody', 'XBODY', 'demo', 'nosuchstudio', 'XEMS-AB12-CD34', 'ab', '']) assert.equal(await go(s, k), null, k);
  s.db.prepare("INSERT INTO licenses (id, key_hash, created_at, studio_code) VALUES ('L-ADM', 'h2', 1, 'sofia')").run();
  assert.equal(await go(s, 'sofia'), null);   // Sofia's licence exists (admin panel): its code is not a key
  assert.equal(s.db.prepare("SELECT status FROM activations WHERE device_id = 'AAAAAAAAAAAAAAAA'").get().status, 'active');   // still Burgas
  assert.equal(s.db.prepare('SELECT COUNT(*) AS n FROM licenses').get().n, 2);
});

test('a studio licence switched off in the admin panel: refused', async () => {
  const s = setup();
  await go(s, 'ergoline');
  s.db.prepare("UPDATE licenses SET status = 'disabled' WHERE studio_code = 'ergoline'").run();
  assert.equal((await go(s, 'ergoline', 'EEEEEEEEEEEEEEEE')).o.error, 'disabled');
});
