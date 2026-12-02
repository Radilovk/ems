-- Bluetens "Ритъм": the impulse maps of YouTube clips (src/maps.js) — what the music engine heard in a clip (per 20 ms
-- level, rhythm, tone; 4 bytes a step), never its sound. One tablet learns a clip; every tablet gets it at once.
CREATE TABLE IF NOT EXISTS yt_maps (
  id     TEXT    NOT NULL PRIMARY KEY,
  v      INTEGER NOT NULL,
  ts     INTEGER NOT NULL,
  size   INTEGER NOT NULL,
  device TEXT    NOT NULL,
  uses   INTEGER NOT NULL DEFAULT 0,
  body   BLOB    NOT NULL
);
