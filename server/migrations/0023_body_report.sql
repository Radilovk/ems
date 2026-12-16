-- The detailed body analysis of the client's latest weigh-in (src/bodyreport.js): the same web page the tablet shares
-- ("Обобщение" → "Подробен", without the figure's picture and the raw impedances). One row per client; the
-- XB-Studio app opens it from "Моите цели и план" → "Телесен анализ" (GET /b/<cardId>).
CREATE TABLE IF NOT EXISTS body_reports (
  license_id TEXT NOT NULL,
  client_key TEXT NOT NULL,
  t INTEGER NOT NULL,
  html TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  PRIMARY KEY (license_id, client_key)
);
