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

-- The admin's tick on a tablet ("Отчетен таблет"): the tablet learns it at its daily refresh and sends its log.
ALTER TABLE activations ADD COLUMN reporting INTEGER NOT NULL DEFAULT 0;

-- The studio's report code (8 characters, made by the server, shown in the admin next to the studio code): the
-- studio's own admin (aidiet) enters it once in its settings to read its log. No shared secret in any worker.
ALTER TABLE licenses ADD COLUMN usage_key TEXT;

-- VR headsets with the XEMS VR report agent (vr-report/): the agent registers itself on its first run and gets a
-- random key (only its SHA-256 is kept); the admin assigns it to a studio once. Rows arrive before that too.
CREATE TABLE IF NOT EXISTS vr_headsets (
  id TEXT PRIMARY KEY,                  -- random, made by the agent (hex, 16)
  key_hash TEXT NOT NULL,
  license_id TEXT,                      -- NULL = waits for the admin
  label TEXT NOT NULL DEFAULT '',
  model TEXT NOT NULL DEFAULT '',
  serial TEXT NOT NULL DEFAULT '',
  agent TEXT NOT NULL DEFAULT '',       -- the agent's version
  first_seen INTEGER NOT NULL,
  last_seen INTEGER NOT NULL,
  covered_to INTEGER NOT NULL DEFAULT 0, -- ms: the agent's history reaches up to here
  gap INTEGER NOT NULL DEFAULT 0        -- 1 = the agent saw a hole in the system's history
);

-- What the headset did, from the system's own usage history: an app in front (kind 'app', pkg + label), the
-- display on (kind 'screen'), the headset on (kind 'power'). Append-only, like usage_log.
CREATE TABLE IF NOT EXISTS vr_usage (
  headset_id TEXT NOT NULL,
  kind TEXT NOT NULL,
  id INTEGER NOT NULL,                  -- start ms
  end_ms INTEGER NOT NULL,
  pkg TEXT NOT NULL DEFAULT '',
  label TEXT NOT NULL DEFAULT '',
  received_at INTEGER NOT NULL,
  PRIMARY KEY (headset_id, kind, id, pkg)
);
CREATE INDEX IF NOT EXISTS idx_vr_usage_time ON vr_usage(id);
CREATE TRIGGER IF NOT EXISTS vr_usage_no_update BEFORE UPDATE ON vr_usage
BEGIN SELECT RAISE(ABORT, 'vr_usage is append-only'); END;
CREATE TRIGGER IF NOT EXISTS vr_usage_no_delete BEFORE DELETE ON vr_usage
BEGIN SELECT RAISE(ABORT, 'vr_usage is append-only'); END;
