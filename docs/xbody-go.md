# XBody Go (Actiwear G2, Windows tablet) — what is known, plan

Status: research only, no code. Transport confirmed by owner: **BLE** (tablet ↔ Actiwear G2).

## Facts (sources: FDA K242926 / K221200, xbodyworld accessories, owner's photo 2026-11-28)
- Control unit: Microsoft Surface Go 2/3/4 (Windows), battery ~6 h; app "Actiwave Personal Trainer" **5.2.67**
  (build 2026.09.09), Hardware ID `MS_SGO2_…`, Factory ID `SF-H-20-0022`.
- Stimulator: Actiwear G2, Li-ion 4×3.7 V, 1–150 Hz, 50–500 µs, symmetric biphasic, max 20.8 V / 41.6 mA @ 500 Ω,
  overload / no-load trip, watchdog. Pairing by NFC touch; one tablet drives up to 6 Actiwear.
- The app has the same Administration Menu as the Newave unit (Suit Types, Network Mode, Software Update, Support)
  → same Qt code base (Newave 3.2.0 → 5.x). Newave decode: `docs/xbody-protocol.md` (pc_emse 38 bytes) is the
  first hypothesis for the data model.
- Update format on Newave: `softwareupdate.newave.3.<ver>.<md5>.xbody` = openssl aes-128-cbc (vendor password,
  `docs/xbody-xems-panel.md` "Software Update"). Windows 5.x update likely the same scheme → app binaries without
  touching the tablet.

## Unknown
GATT services / characteristics, frame format, pairing / NFC key exchange, how 6 Actiwear are addressed.

## Plan
1. Get the app: a `*.xbody` update file, or copy the app folder from the Surface (USB stick).
2. Static analysis: UUIDs, frame builders, constants (as for Newave, `docs/xbody-protocol.md`).
3. If not enough: nRF Connect scan of an Actiwear, then BLE capture (`wiems/pklg_att.py` reads HCI logs).
4. Driver as one more suit (pattern: `bodytech/`, `wiems/`), simulator first (`scripts/ble-sim`).

## Public search, done 2026-11-30 (nothing usable)
No GitHub project, SDK, manual, FCC/SIG listing or installer for XBody / Actiwave / Actiwear exists publicly.
The app ships on the tablet; updates are installed remotely by XBody support (xbodyworks.dk Actiwave update page),
so the package is only obtainable from the distributor / support or from the tablet itself.
FDA K221200: the Go has a **"Go out" mode** (free customised training, new vs Newave) and cites WiemsPro (K181955)
as a reference device (regulatory only). Wi-Fi vs BLE differs between filings; owner confirms BLE.
