# Tablet transfer — the whole tablet on the server (owner, 1.1.685)

Owner: a new tablet for a studio (e.g. Бургас) must get everything the studio's tablet had — clients, history,
programs, settings — with no file juggling.

## How (the studio = the licence key)
1. The studio's tablet copies **everything** to the server by itself: after a licence refresh, at most every 6 h,
   only when a carried file changed and the tablet has clients (`XemsSnapshot.auto`). Settings → «Таблет и данни» →
   «Всичко на сървъра»: the last copy (time · clients) and «Качи копие сега».
2. The new tablet: enter the studio's licence key (Достъп и лиценз) → it is in the admin setup → Settings → «Таблет и
   данни» → «Вземи всичко от друг таблет на студиото» → the licence's copies (model · clients · time · MB) → tap →
   «Вземи» → the app reopens with everything.
3. From then on both tablets share the clients live (the dossier, `xems-client-sync.md`); each keeps its own
   copy on the server.

## What is carried
A zip of `shared_prefs/*.xml` and `files/**` (the vendor lists, clients, training records, programs, Deep Wave,
plans, photos, consents, AI / band settings, paired suits). **Stays the tablet's own:** `xems_license` (key, token,
device id, setup), `xems_deepwave_mode` (its role), `xems_snapshot`, the accounting log `xems_usage` /
`xems_usage.json` (every procedure is the tablet's that ran it), `voice/` (TTS cache), `diag-logs/`, WebView /
Firebase prefs.

## Server (`server/src/snapshot.js`, migration 0027)
- `POST /v1/snapshot/put {token, device_id, part, parts, sha, clients, app_version, data}` — base64 parts ≤ 1.1 M
  chars (≈ 800 KB of zip), ≤ 80 parts; uploaded under `<device>~`, the last part swaps it in (a half upload is never
  offered, the previous copy stays whole until then).
- `POST /v1/snapshot/list {token, device_id}` → the licence's copies, newest first (`mine` marks the caller's).
- `POST /v1/snapshot/get {token, device_id, from, part}` → one part; the tablet checks the SHA-256 of the whole
  before it touches anything, unpacks to `files/xems_restore`, then swaps and ends the process (an alarm reopens it).
- Any active tablet of the licence; nothing crosses licences. Tests: `server/test/snapshot.test.js`; app-sim
  `SimSnapshot` (upload → download → apply against a stand-in server).
