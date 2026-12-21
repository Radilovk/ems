// A tablet's whole data on the server (owner, 1.1.685 — docs/xems-tablet-transfer.md): the tablet uploads a zip of
// its data in parts; another tablet of the same licence lists them and downloads one to take everything over.

export const SNAP_PART_MAX = 1_100_000;     // base64 chars of one part (≈ 800 KB of zip)
export const SNAP_PARTS_MAX = 80;           // ≈ 64 MB of zip

const STAGE = (dev) => `${dev}~`;

/** One part of an upload; the last one swaps the finished snapshot in. Returns {ok, done} or {error}. */
export async function putPart(db, lic, dev, b, ts) {
  const part = Number(b.part), parts = Number(b.parts);
  if (!Number.isInteger(parts) || parts < 1 || parts > SNAP_PARTS_MAX) return { error: 'parts' };
  if (!Number.isInteger(part) || part < 0 || part >= parts) return { error: 'part' };
  if (typeof b.data !== 'string' || b.data.length === 0 || b.data.length > SNAP_PART_MAX || !/^[A-Za-z0-9+/=]+$/.test(b.data)) {
    return { error: 'data' };
  }
  const sha = String(b.sha || '');
  if (!/^[0-9a-f]{64}$/.test(sha)) return { error: 'sha' };
  if (part === 0) {
    await db.prepare('DELETE FROM tablet_snapshots WHERE license_id = ? AND device_id = ?').bind(lic, STAGE(dev)).run();
  }
  await db.prepare('INSERT OR REPLACE INTO tablet_snapshots (license_id, device_id, part, data) VALUES (?, ?, ?, ?)')
    .bind(lic, STAGE(dev), part, b.data).run();
  if (part < parts - 1) return { ok: true, done: false };
  const have = await db.prepare('SELECT COUNT(*) AS n, SUM(LENGTH(data)) AS len FROM tablet_snapshots WHERE license_id = ? AND device_id = ?')
    .bind(lic, STAGE(dev)).first();
  if (!have || have.n !== parts) return { error: 'missing_parts' };
  await db.batch([
    db.prepare('DELETE FROM tablet_snapshots WHERE license_id = ? AND device_id = ?').bind(lic, dev),
    db.prepare('UPDATE tablet_snapshots SET device_id = ? WHERE license_id = ? AND device_id = ?').bind(dev, lic, STAGE(dev)),
    db.prepare(`INSERT OR REPLACE INTO tablet_snapshot_meta (license_id, device_id, parts, size, sha, clients, app_version, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)`)
      .bind(lic, dev, parts, Math.floor((have.len || 0) * 3 / 4), sha,
        Math.max(0, Math.min(100000, Number(b.clients) || 0)), String(b.app_version || '').slice(0, 40), ts),
  ]);
  return { ok: true, done: true };
}

/** The licence's snapshots, newest first, with the tablet's model and when it was last seen. */
export async function listSnaps(db, lic, dev) {
  const { results } = await db.prepare(
    `SELECT m.device_id, m.parts, m.size, m.clients, m.app_version, m.created_at, a.device_model, a.last_seen
       FROM tablet_snapshot_meta m LEFT JOIN activations a ON a.license_id = m.license_id AND a.device_id = m.device_id
      WHERE m.license_id = ? ORDER BY m.created_at DESC`,
  ).bind(lic).all();
  return (results || []).map((r) => ({
    device: r.device_id, mine: r.device_id === dev, parts: r.parts, size: r.size, clients: r.clients,
    app_version: r.app_version, created_at: r.created_at, model: r.device_model || '', last_seen: r.last_seen || 0,
  }));
}

/** One part of a finished snapshot of the same licence. */
export async function getPart(db, lic, from, part) {
  const m = await db.prepare('SELECT parts, sha, size FROM tablet_snapshot_meta WHERE license_id = ? AND device_id = ?')
    .bind(lic, from).first();
  if (!m) return { error: 'not_found' };
  const p = Number(part);
  if (!Number.isInteger(p) || p < 0 || p >= m.parts) return { error: 'part' };
  const r = await db.prepare('SELECT data FROM tablet_snapshots WHERE license_id = ? AND device_id = ? AND part = ?')
    .bind(lic, from, p).first();
  if (!r) return { error: 'not_found' };
  return { ok: true, parts: m.parts, sha: m.sha, size: m.size, data: r.data };
}
