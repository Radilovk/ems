-- The phone's activity before a training (src/activity.js): the booking server (aidiet, XB-Studio app with Health
-- Connect, after the client says yes) forwards one day summary per client; the studio's tablets take it with their
-- inbox poll. One row per client and day (found by the same e-mail / phone hashes as the card); kept 3 days.
CREATE TABLE IF NOT EXISTS client_activity (
  license_id INTEGER NOT NULL,
  ek TEXT NOT NULL DEFAULT '',
  pk TEXT NOT NULL DEFAULT '',
  day TEXT NOT NULL,
  data TEXT NOT NULL,
  checkin INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL,
  PRIMARY KEY (license_id, ek, pk, day)
);
CREATE INDEX IF NOT EXISTS idx_client_activity_upd ON client_activity(license_id, updated_at);
