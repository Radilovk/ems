# XBody Actiwear G2 in XEMS (research, 2026-12-05 — protocol not decoded yet)

Owner's unit: label **XBody ACTIWEAR G2**, REF A33.022, SN ARG2-23-0208 (2023), Li-ion 3.7 V 3.4 Ah ×4,
charger 12 V 1.5 A. Its Windows tablet died → the pack can't be used. Goal: drive it from the XEMS tablet app
(Android, a new driver under the stock row — "one training screen for every suit", like WiEMS) and later Windows.

## What is public (FDA 510(k) K221200 2023, K242926 2025 — XBody Go USA / Pro USA)
| Item | Value |
|---|---|
| Link to the tablet | **Wi-Fi** ("XBody Actiwear G2 communicates with the tablets via Wi-Fi") |
| Controller | Microsoft Surface (Go 2/3/4 for XBody Go, Pro 7+/9/10 for XBody Pro), Windows, XBody software that locks the tablet to XBody training |
| Clients | Go: 2 packs at once, Pro: up to 6 |
| Output | symmetric biphasic, **1–150 Hz**, positive / negative width **50–500 µs** each, max 41.6 mA / 20.8 V @ 500 Ω, 16.64 µC/phase |
| Channels | 6 outputs → 12 independently regulated (Training Suit 2.1 / 3.0), 10 with DrySuit |
| Suit link | magnetic connectors |
| Safety in the pack | overload / no-load trip, battery monitor, start-up HW check, watchdog |
| Size | 1.96 × 1.96 × 0.98 in (pack) |

No public protocol, firmware, teardown or FCC test report with internals was found.

## How to get the protocol (owner 2026-12-05: the dead tablet ran Fedora Linux with XBody's own software; its disk is out of scope)
Likely topology: the tablet was the Wi-Fi access point and the pack a **client** (station) — then the pack shows no
network in a scan; it only *looks for* the tablet's network.
1. **Phone check (free) — done 2026-12-05: no network, no hidden BSSID, no BLE ⇒ the pack is a Wi-Fi client.** pack on → Wi-Fi list incl. hidden networks (an analyzer app shows a BSSID with no name),
   BLE scan with nRF Connect. Something appears → the pack is the AP / pairs over BLE.
2. **The pack's board** (4 screws, photo of both sides): the Wi-Fi chip / MCU. ESP32-class → flash read over UART
   (USB-UART adapter) gives SSID, password and the protocol in one go, unless flash encryption is on.
3. **Wi-Fi sniffer** (`actiwear/sniffer/sniffer.ino`, `sh scripts/actiwear/build-sniffer.sh [c5|c6|s3]`; XIAO ESP32-C5 = 2.4 + 5 GHz, S3 / C6 = 2.4 only; listen only): the pack's MAC (vendor → chip),
   channel, and the network name it probes for. Then a hotspot with that name: an open network or a known
   password → the pack joins our tablet and its traffic is the protocol. WPA2 with an unknown password → step 2.

## Plan once frames are known
- `ActiwearProto` (frames, golden tests from the capture / decompile) + `ActiwearBridge` (socket, keep-alive, battery)
  in `branding/java/src/…`, handed a row like WiEMS (`BtBridge` path); limits from this table and
  `docs/xems-safety-limits.md`; channel map measured on the body as in `docs/xems-wiems-app.md`.
- Wi-Fi on Android: the tablet joins the pack's network (or the pack joins ours) — decided by step 1/2.
- Windows: the same core in a small desktop build after Android works.
