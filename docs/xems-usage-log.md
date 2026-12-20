# The machine's use — accounting for studios (owner, 2026-12)

Owner: the studios (first Ergoline, Deep Wave on its own tablet) must account for every procedure — when, which
program, which client — and for the VR headsets' real use. Nothing in the log can be changed or removed.

## Pieces
| Where | What |
|---|---|
| Tablet `widget/XemsUsageLog` | Every procedure → `files/xems_usage.json` (start ms = id; a resave of the same training replaces it). Sent once a day (`POST /v1/usage`, ≤ 400 per request) while the admin ticked the tablet **Отчетен**; kept locally either way (≤ 5000), so a tick sends the past too. Only entries closed ≥ 2 h are sent. |
| Tablet hooks | `SessionRecorder.save` (manual / auto / AI / massage, ≥ 60 s of work), `DwRun` stop / end (Deep Wave, every run). Client = the tablet's user (id 0 = a guest, no name). |
| Server `src/usage.js` | `usage_log` (migration 0024): append-only, triggers refuse UPDATE / DELETE, a resend is ignored by the key. `short` = under 2 min of work (a test): kept, never counted. |
| VR agent `vr-report/` (`eu.xems.vrreport`) | No icon, no screen. Reads the system's own usage history (`UsageStatsManager.queryEvents`: app in front, display on/off, start/shutdown) since its last report, every 3 h with a network (persisted job) + after each start, and sends it itself (`POST /v1/vr/hello` once → key, then `POST /v1/vr/usage`). Missed runs lose nothing while the system keeps the history (days). Pure rules in `Intervals` (test: `sh vr-report/test/run.sh`). Build: `bash vr-report/build.sh` → `vr-report/xems-vr-report.apk`. |
| Install on the headset | Launcher catalog "XEMS VR отчет" → `xems_vr_patch.py --install` → `grant_report`: usage access (appops), idle whitelist, `am start …/.Hello` (leaves the stopped state, sets the job). |
| Server `src/vrusage.js` | `vr_headsets` (key hash only; the admin assigns a studio once), `vr_usage` append-only. A headset silent > 2 days or with a hole in its history is flagged. |
| XEMS admin → **Отчет** | Filters (studio, days, kind incl. VR, client / program / game, tests), totals, by program / game, rows, CSV. VR headsets: studio + name, last word, history up to, state. **Таблети** → "Отчетен" tick. |
| Studio admin (aidiet `studio-platform/usage.js`, admin → **Отчет**) | Reads its studio's log (`GET /v1/usage/studio?studio=<xems code>&from&to`, `Authorization: Bearer <the studio's report code>` — 8 characters made by the XEMS server per studio (`licenses.usage_key`, shown in the XEMS admin next to the studio code); the studio types it once in its Настройки) and matches it with its bookings: a procedure starting 30 min before … 30 min after the booked hour = held; booked with no procedure; procedures with no booking; no-shows; tests; VR games. Read only. |

## Deploy (not done by the agent)
1. XEMS server: `npm run db:migrate` (0024), deploy. No secret to set.
2. Studio admin (aidiet) → Настройки: the XEMS code (already there) + **Код за отчета** from the XEMS admin (Ключове → studio column, "отчет: …"). 20 wrong codes in an hour close that studio's report for the hour.
3. Tablet: XEMS ≥ 1.1.675-ai; admin → Таблети → tick **Отчетен**. Deep Wave's own menu entry is unchanged.
4. Headset: Launcher → catalog → "XEMS VR отчет" (by cable, Developer Mode); then admin → Отчет → VR очила → studio.

## Limits
- The tablet's clock is the time of record; a tablet with a wrong clock shows wrong times.
- "Display on" is the nearest to "on the head" (Quest turns the display off when taken off).
- Whether Horizon OS runs the job of an app that was never opened by hand is to be confirmed on a headset; the
  admin shows a silent headset after 2 days. Someone with Developer Mode can uninstall the agent — it then goes silent.
