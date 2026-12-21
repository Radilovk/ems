import { sha256Hex } from './crypto.js';
import { normKey, normMacList, now, generateLicenseKey, encryptLicenseKey } from './utils.js';

/**
 * Достъп и лиценз → „Потребителски ключ“ = the studio's id on XB-Studio (e.g. "ergoline"; owner: type it once, the tablet
 * sets itself up for that studio, no admin panel). The first time the studio gets its own licence — the owner licence's
 * plan, modules and term, its studio_code = that id (so the guest's QR goes to that studio) — and every tablet that types
 * it joins it (up to max_devices) in setup, Deep Wave in the menu. A tablet that was on another licence moves (its old row
 * is closed). Only a licence made this way (studio_join = 1) is joined by its code: Burgas ("xbody", made in the admin
 * panel), the App Store demo and any code a licence already holds otherwise are never taken. null = not a studio code.
 */
/** Deep Wave mode of a tablet joined by the studio code: Клиенти · Тренировка · Deep Wave · Настройки (app 1.1.685+). */
export const DW_STUDIO = 3;

export const JOIN_NEVER = new Set(['xbody', 'demo']);
export async function joinByStudioCode(env, body, deviceId, d) {
  const { studioById, mintToken, touchActivation, audit, uniqueLicenseId, json, err } = d;
  const code = String(body.key || '').trim().toLowerCase();
  if (!/^[a-z][a-z0-9-]{2,39}$/.test(code) || code.startsWith('xems-') || JOIN_NEVER.has(code)) return null;
  let lic = await env.DB.prepare('SELECT * FROM licenses WHERE studio_code = ?').bind(code).first();
  if (lic && !lic.studio_join) return null;
  if (!lic) {
    const studio = await studioById(env, code);   // only a studio that is there on XB-Studio
    if (!studio || !env.OWNER_LICENSE) return null;
    const owner = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(env.OWNER_LICENSE).first();
    if (!owner) return null;
    const rawKey = generateLicenseKey();
    const id = await uniqueLicenseId(env);
    await env.DB.prepare(
      `INSERT INTO licenses (id, key_hash, key_hint, key_enc, customer, plan, mods, feat, ems, max_devices, expires_at, status, created_at, note, studio_code, studio_join)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, '[]', 3, ?, 'active', ?, ?, ?, 1)`,
    ).bind(
      id, await sha256Hex(normKey(rawKey)), rawKey.slice(-4), env.LICENSE_PRIVATE_KEY ? await encryptLicenseKey(rawKey, env.LICENSE_PRIVATE_KEY) : null,
      code, owner.plan, owner.mods, owner.feat, owner.expires_at, now(), `Студио ${code}: по кода на таблета`, code,
    ).run();
    await audit(env, 'studio_license', id, deviceId, code);
    lic = await env.DB.prepare('SELECT * FROM licenses WHERE id = ?').bind(id).first();
  }
  if (lic.status === 'disabled' || lic.status === 'revoked') return err('disabled', 'License disabled');
  if (lic.expires_at && lic.expires_at < now()) return err('expired', 'License expired');
  const ts = now();
  const mine = await env.DB.prepare('SELECT * FROM activations WHERE license_id = ? AND device_id = ?').bind(lic.id, deviceId).first();
  if (mine && mine.status === 'active') {
    await touchActivation(env, mine, body);
    // a tablet of the studio without Deep Wave yet: the studio's tablet (the owner's choice in Таблети stays)
    if (!mine.deepwave) await env.DB.prepare('UPDATE activations SET deepwave = ? WHERE license_id = ? AND device_id = ?').bind(DW_STUDIO, lic.id, deviceId).run();
  } else {
    if (mine && mine.status !== 'pending') return err('revoked', 'Device removed');
    const active = await env.DB.prepare("SELECT COUNT(*) AS n FROM activations WHERE license_id = ? AND status = 'active'").bind(lic.id).first();
    if ((active?.n || 0) >= lic.max_devices) return err('device_limit', 'Maximum devices reached');
    // where it was before (another licence, or waiting): its Deep Wave choice comes along, the old row is closed
    const before = await env.DB.prepare("SELECT * FROM activations WHERE device_id = ? AND license_id != ? AND status IN ('active', 'pending') ORDER BY (status = 'active') DESC LIMIT 1")
      .bind(deviceId, lic.id).first();
    await env.DB.prepare("UPDATE activations SET status = 'moved' WHERE device_id = ? AND license_id != ? AND status = 'active'").bind(deviceId, lic.id).run();
    await env.DB.prepare("DELETE FROM activations WHERE device_id = ? AND status = 'pending'").bind(deviceId).run();
    await env.DB.prepare(
      `INSERT OR REPLACE INTO activations (license_id, device_id, device_model, android, app_version, app_code, lang, first_seen, last_seen, status, ems_local, setup, deepwave)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'active', ?, 1, ?)`,
    ).bind(
      lic.id, deviceId, body.device_model || '', body.android || 0, body.app_version || '', body.app_code || 0, body.lang || 'bg', ts, ts,
      JSON.stringify(normMacList(body.ems_local)), DW_STUDIO,
    ).run();
    if (before && before.status === 'active') await audit(env, 'moved_to_studio', before.license_id, deviceId, code);
  }
  const act = await env.DB.prepare('SELECT setup, deepwave FROM activations WHERE license_id = ? AND device_id = ?').bind(lic.id, deviceId).first();
  await audit(env, 'studio_join', lic.id, deviceId, body.device_model);
  return json({ ok: true, token: await mintToken(env, lic, deviceId), phase: body.setup_done || !act?.setup ? 'locked' : 'setup', studio: code, deepwave: act?.deepwave || 0 });
}
