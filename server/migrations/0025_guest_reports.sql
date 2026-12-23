-- A guest's weigh-in on the studio's tablet (src/guest.js): the same detailed page a client's /b/ shows, opened from
-- the QR on the tablet (GET /g/<id>) with a sign-up button into the studio; the numbers (data) fill that sign-up in
-- (GET /v1/guest/<id>). Kept 30 days; no name, phone or card — the guest has none yet.
CREATE TABLE IF NOT EXISTS guest_reports (
  id TEXT PRIMARY KEY,
  license_id TEXT NOT NULL,
  t INTEGER NOT NULL,
  html TEXT NOT NULL,
  data TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  expires_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS guest_reports_exp ON guest_reports (expires_at);
