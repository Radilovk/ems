-- How long each AI answer took (owner 2026-11-29: "the dialogue answers very slowly"): one row per /v1/ai/brief answer —
-- kind (coach / command / workout / brief), live or not, the route, the model, the time in ms, the words asked.
-- No text is kept. Rows older than 14 days are deleted by the request that adds one.
CREATE TABLE IF NOT EXISTS ai_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ts INTEGER NOT NULL,
  device TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT '',
  live INTEGER NOT NULL DEFAULT 0,
  route TEXT NOT NULL DEFAULT '',
  model TEXT NOT NULL DEFAULT '',
  ms INTEGER NOT NULL DEFAULT 0,
  words INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX IF NOT EXISTS idx_ai_log_ts ON ai_log(ts DESC);
