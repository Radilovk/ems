-- A device's diagnostic log sent by the tablet (src/devlog.js; owner 2026-12-02: "the scale does not connect —
-- read the logs"): the scale's connection log (every frame) arrives here, so a new scale model is debugged without
-- the tablet in hand. One row per upload, text only; rows older than 14 days are deleted by the upload that adds one.
CREATE TABLE IF NOT EXISTS device_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ts INTEGER NOT NULL,
  device TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT '',
  text TEXT NOT NULL DEFAULT ''
);
CREATE INDEX IF NOT EXISTS idx_device_log_ts ON device_log(ts DESC);
