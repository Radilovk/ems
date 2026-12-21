-- A tablet's whole data (clients, history, programs, settings) as a zip, in parts (owner, 1.1.685): a new tablet of the
-- same studio (licence) takes it over with one tap. One snapshot per tablet; a new upload replaces it at the end.
CREATE TABLE IF NOT EXISTS tablet_snapshots (
  license_id TEXT NOT NULL,
  device_id  TEXT NOT NULL,          -- '<device>~' while an upload is in progress
  part       INTEGER NOT NULL,
  data       TEXT NOT NULL,          -- base64, ≤ 1 MB
  PRIMARY KEY (license_id, device_id, part)
);
CREATE TABLE IF NOT EXISTS tablet_snapshot_meta (
  license_id  TEXT NOT NULL,
  device_id   TEXT NOT NULL,
  parts       INTEGER NOT NULL,
  size        INTEGER NOT NULL,
  sha         TEXT NOT NULL,
  clients     INTEGER NOT NULL DEFAULT 0,
  app_version TEXT NOT NULL DEFAULT '',
  created_at  INTEGER NOT NULL,
  PRIMARY KEY (license_id, device_id)
);
