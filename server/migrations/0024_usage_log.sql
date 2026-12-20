-- The machine's use, for the studio's accounting (src/usage.js, docs/xems-usage-log.md): every procedure the tablet
-- ran — when, how long, which program, which client — sent once a day. Append-only: a row is never changed or removed
-- (the triggers refuse UPDATE and DELETE; a resend of the same row is ignored).
CREATE TABLE IF NOT EXISTS usage_log (
  license_id TEXT NOT NULL,
  device_id TEXT NOT NULL,
  id INTEGER NOT NULL,                  -- start time in ms (tablet clock)
  slot INTEGER NOT NULL DEFAULT 0,      -- the training row on the tablet (0…), 0 for single-page modules
  end_ms INTEGER NOT NULL,
  work_s INTEGER NOT NULL,              -- seconds the outputs worked (pauses left out)
  mode TEXT NOT NULL,                   -- manual | auto | ai | deepwave | face | massage | other
  program TEXT NOT NULL DEFAULT '',
  client TEXT NOT NULL DEFAULT '',      -- the client's name on the tablet; '' = a guest
  client_id INTEGER NOT NULL DEFAULT 0, -- the tablet's user id; 0 = a guest
  suit TEXT NOT NULL DEFAULT '',        -- the suit / unit the outputs went to
  stopped INTEGER NOT NULL DEFAULT 0,   -- 1 = ended before its planned time
  short INTEGER NOT NULL DEFAULT 0,     -- 1 = under the counting threshold (a test): kept, not counted
  received_at INTEGER NOT NULL,
  PRIMARY KEY (license_id, device_id, id, slot)
);
CREATE INDEX IF NOT EXISTS idx_usage_lic_time ON usage_log(license_id, id);
CREATE INDEX IF NOT EXISTS idx_usage_time ON usage_log(id);
CREATE TRIGGER IF NOT EXISTS usage_log_no_update BEFORE UPDATE ON usage_log
BEGIN SELECT RAISE(ABORT, 'usage_log is append-only'); END;
CREATE TRIGGER IF NOT EXISTS usage_log_no_delete BEFORE DELETE ON usage_log
BEGIN SELECT RAISE(ABORT, 'usage_log is append-only'); END;
