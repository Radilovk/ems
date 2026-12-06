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

## Inside the pack (owner's photos 2026-12-05)
- Stack of boards: **AR-GE** (top, S/N ARGE 16946502): the output stage — 6 identical boosters (100 µF EZK cap +
  WE 100 inductor each) → 6 output channels, suit pads O_01…O_33 / E_02…E_34. Edge test pads **TX, RX, G, V,
  DA, CL, BT, RS/3E** = UART + SWD (DA = SWDIO, CL = SWCLK) + boot → a debug port of an MCU.
- **AR-LE v1.3** (in the lid): RGB ring (12 LEDs), haptic motor, I2C (SDA/SCL), TAP INT (tap sensor), cable "TO AR-MA".
- **AR-BU** (BU-0025): the button.
- **AR-MA** = the main board (MCU + Wi-Fi) — under AR-GE, not photographed yet.
- Antenna: **Laird FlexPIFA 001-0016, 2.4 & 5.5 GHz** → the radio is dual band; the network may be on 5 GHz
  (sniffer: XIAO ESP32-C5). A Laird/Ezurio antenna hints at a Laird/Ezurio Wi-Fi module (its FCC ID names the chip).

## AR-MA = Variscite DART-6UL-5G SoM (owner's photo 2026-12-05) — the pack runs Linux
The main board is a **Variscite DART-6UL-5G** module (marking `DART-6UL-5G V2.0`), SoC **NXP i.MX6UL**
(`MCIMX6...`), **V2.02**, eMMC + LPDDR2 on-module. Wi-Fi/BT = Variscite **VSM-6UL-A61B**
(sticker `F8DC7A68EE00` = the module MAC, OUI F8:DC:7A Variscite; connector J5 → the Laird FlexPIFA). Dual band +
the 5.5 GHz antenna ⇒ the **Sterling-LWB5** option (Cypress CYW43xx, `brcmfmac` driver) — standard mainline-Linux
Wi-Fi (nl80211 / wpa_supplicant), 2.4 **and** 5 GHz. This is an off-the-shelf Linux SoM (Yocto/Debian,
U-Boot). So the pack is a small Linux computer, like the XBody unit (i.MX53) — the Wi-Fi link is almost certainly
**a normal IP service the XBody tablet software talks to**, not a raw radio protocol.

### NFC = identity tag only (owner read it 2026-12-06)
Tapping a phone to the pack reads a **passive NFC tag**: NfcA / **MIFARE Ultralight C**, NDEF, UID
04:1F:66:D2:C5:5B:81, one Text record = **the pack's serial** ("AR-19-0666"), 17 of 137 B used, writable. So NFC is
**identification** — the tablet taps to learn *which* pack it is — **not** Wi-Fi-credential handover. It carries no
SSID/pass; it does not unlock the link. (Do not write to the tag; it is the pack's identity.) The connection itself
is still Wi-Fi. Our own app can likewise read this serial to pick the pack — a UX nicety, not the blocker.

### Two units (owner)
- **Gen-1 "BODY ACTIWEAR"** (red, 2019, SN **AR-19-0666**): powers on with the 12 V charger, NFC tag reads. ← the
  working one; make it the dev target.
- **"ACTIWEAR G2"** (black, 2023, SN ARG2-23-0208): NFC does not read. Set aside for now.
- **The DART-6UL board above is the G2's** (owner opened the G2; the red gen-1 is untouched). So treat the **opened
  G2 as the sacrificial research unit** (serial console, path A — it is already apart, no risk to the working one),
  and **deploy on the red working unit over Wi-Fi** (same XBody Actiwear software family). Only open the red if the G2
  will not boot. Gen-1 (2019) internals/protocol may differ from the G2 (2023) — confirm once we can read one.

### Confirmed network architecture (XBody support KB, read 2026-12-06)
XBody's own troubleshooting articles settle it:
- **The tablet is the Wi-Fi access point.** "Check that the **tablet creates an access point**, which shows as an icon
  in the top-right corner." The **Actiwear packs are clients** that join it.
- **Standalone Mode** (one tablet, no XPoint): the **tablet itself** is the AP — our case (single tablet, now dead).
- **Studio Mode** (several tablets): all tablets + packs join an **XPoint Router**; the router's **Network ID** is typed
  into the tablet. Pick the least-crowded channel in Administrator/Network mode.
- **NFC single touch** links an Actiwear to a GO/PRO tablet ("connect and synchronize … with nothing more than a
  single touch using NFC"). The tag is passive Ultralight C holding only the serial (not I2C-wired to the MCU), so NFC
  is the tablet **identifying** the pack; the Wi-Fi creds are not carried on it.
- Up to 6 packs per PRO (2 per GO); ~50 m range; dual-band radio.

**So the one and only thing missing to connect is the AP's SSID + password that the pack is configured to join**
(stored in the pack's `wpa_supplicant.conf`). In Standalone mode that is very likely a **fixed XBody default** baked
into every tablet's hotspot, so any paired pack joins it. Get those two strings and an Android tablet recreates the
hotspot → the pack joins → we implement/sniff the control protocol. No phone can extract a stored WPA password from a
silent client; the definitive, cheap way is the **UART console on the already-open G2** (path A). An ESP32 sniffer
would give only the SSID (from probe requests), still not the password — so serial is the better single buy.

### Why a scan shows nothing (not a fault)
A Wi-Fi **client** never appears in a scan — only access points do. If the pack joins the tablet's hotspot, it stays
silent and invisible by design, however long you scan. BT not set discoverable is invisible too. So "I see no Wi-Fi /
BT" is expected. The only ways in stay: recreate the AP it wants (need SSID/pass), or the UART console (path A).
Last zero-hardware test before the serial port: attach the suit + hold the button to start a session, then scan —
in case the radio only comes up while training.

## BIG PIVOT 2026-12-06: the tablet is NOT dead — it boots Fedora Linux
Owner attached a USB keyboard and pressed Esc at the Plymouth splash: the tablet boots. Screen shows a Fedora-style
boot (Plymouth), disk **Toshiba KBG40ZPZ256G** (256 GB), and **"Starting Cryptography Setup … luks-…adb1-41ca-…"** —
so the **root is LUKS-encrypted** (that is why reading the disk in another machine looked "unreadable", not a fault).
The dead-tablet-disk was declared out of scope earlier **on the belief it was dead**; it boots, so it is back as the
**richest source**: it holds the whole XBody control software AND the Standalone-mode hotspot SSID+password the packs
join. If we reach a shell / the running system, we get the creds and the protocol in one place — no pack serial console
needed. **2026-12-06 update — the tablet is in a LUKS boot loop (clevis):** the full boot log ends with
`systemd-shutdown: Waiting for process: rngd, clevis-luks-ask` then reboots. **Clevis** auto-unlocks the LUKS disk
(TPM2 and/or a **Tang** network server, NBDE); when it can't unlock it falls back to `clevis-luks-ask` (passphrase
prompt), gets none, and the box **reboots in a loop** — it never mounts the rootfs. This is almost certainly a
**deliberate XBody lock**: the tablet only boots when it can reach its unlock (TPM intact / Tang server reachable).
Cut off, it bricks. So the disk is **not** a quick win: without the LUKS passphrase or the original Tang/TPM, it stays
sealed. Only lead worth a look: boot a **Linux live USB** and `cryptsetup luksDump` the disk — the header lists the
clevis binding (a **Tang URL** we might recreate if it's a local address, or TPM = dead end) and any passphrase keyslot.

**2026-12-06, owner: it always auto-unlocked OFFLINE, never asked a password ⇒ TPM2 pin, not Tang.** The LUKS key is
sealed in the tablet's TPM and released only when the measured-boot state (PCRs) matches what it was sealed to. It
boot-loops now because **that state changed** — most commonly the UEFI settings were reset (dead CMOS/backup battery →
Secure Boot flips, date wrong) or a firmware update moved the PCRs. The data is intact and the TPM still holds the key;
it just refuses because the fingerprint changed. **Free recovery to try first:** enter UEFI/BIOS (keyboard is
attached), check the clock (wrong = battery died → settings reset) and **Secure Boot** state, and **restore the
original state** (usually re-enable Secure Boot, TPM on, original boot order); reboot → clevis-tpm2 may release again.
If PCRs can't be matched and there is no passphrase keyslot the owner knows, the disk stays sealed (TPM key is not
extractable). No network server exists to recreate (not Tang).

**Therefore the pack, not the tablet, is the path.** The G2's embedded Linux must boot headless with no server, so its
eMMC is almost certainly **unencrypted**; its `wpa_supplicant.conf` holds the **same hotspot SSID+password** the pack
used to join the tablet — exactly what we need — plus the control side. UART console on the open G2 gives all of it and
sidesteps the tablet's encryption entirely.

## Main line: own the device (owner's direction 2026-12-05) — not reverse XBody's protocol
Two end-states, both free the pack from XBody entirely. Do NOT buy a Wi-Fi/BT module for the pack: its radio works
and is soldered on the SoM; the radio was never the blocker. The blocker is **one-time entry into the Linux**.

**Path A — keep the pack whole, take over its Linux (first choice).**
Get a shell once, install our own daemon that drives the stimulator over XBody's existing hardware path, expose our
own protocol over the pack's existing Wi-Fi. Reuses the expensive output stage and the radio; least physical work.
Same pattern as the XBody-machine mod (`xbody/`, i.MX53 → our code at boot). Once root, we read how XBody drives the
output directly (its binary, the internal bus), so A also yields everything Path B needs.
- Entry, best → surest: (1) zero-hardware — get the pack onto our hotspot, then SSH in if open with known Variscite
  creds; (2) **USB-TTL serial on AR-GE TX/RX/G, 3.3 V, 115200** — the sure way in if SSH is closed (~10 лв adapter).
- Then: a systemd service of ours + a small TCP/WS protocol; `ActiwearBridge` in the app talks to it.

**Path B — replace the brain, keep the muscle (full independence, later).**
Our own controller (**ESP32: has Wi-Fi + BT**) drives the AR-GE output board directly; the DART Linux drops out.
Needs the internal **AR-MA ↔ AR-GE** protocol (the TX/RX edge pads — UART, like XBody's `pc_emse`). Path A teaches us
that protocol, so B becomes easy after A. This is the correct variant of "our own module to connect freely."

Decision: **A first** (cheaper, lower risk, and the research step toward B).

### Control device (the app side), given the owner's hardware
- **NFC is only needed now, for the diagnostic read** (is there a tag? what NDEF?). Use the **Huawei P60 Pro** (NFC +
  Android). iPhone 16 Pro Max can only auto-read an NDEF tag held near it — fine as a quick reader, poor as the
  controller (iOS locks the hotspot SSID and app Wi-Fi control).
- **The final product needs no NFC at runtime:** once we own the pack (A/B) we bake in a fixed hotspot SSID/pass, so
  the control tablet only has to host that hotspot + run the app. So the **Lenovo Tab** (likely no NFC — check
  Settings) is fine as the in-studio control screen. Target **Android** (hotspot + our app); not iPhone.

### Why this is the easy case
Variscite is a standard SoM with **public docs** (dev.variscite.com), public Yocto BSP, U-Boot source and a known
default image (console login usually `root`, often no password). So the pack is a normal embedded Linux box; the only
unknown is XBody's own service on top. Nothing here is locked like a phone.

### What this opens (best → hardest)
1. **Console over UART** (AR-GE edge pads TX/RX/G, 3.3 V, likely 115200): U-Boot + the Linux boot log name the
   board, the rootfs, the Wi-Fi setup (`wpa_supplicant.conf` = the tablet's SSID/pass) and the XBody service
   (systemd unit / port). Read-only to start; this alone may give the whole protocol and the network.
2. **DART-6UL boots from eMMC**; Variscite's recovery (U-Boot `ums` / fastboot, or an SD boot) can dump the rootfs
   over USB → the XBody program on the pack, its config and the listening port, offline.
3. With the SSID/pass from step 1, our tablet makes that network; the pack joins and we read the service
   (nmap the pack, then speak to its port). The sniffer (ESP32-C5) is now only a fallback for the SSID.

### Likely shape of the driver
The tablet is the client, the pack the server on its own IP (DHCP on the tablet's AP). `ActiwearBridge` = a TCP/UDP
(or HTTP/WebSocket) client in `branding/java/src/…`, frames and limits from the console/rootfs findings; same row
plumbing as WiEMS. Android reaches it over Wi-Fi once joined to the pack's network; no BLE at all.

## Plan once frames are known
- `ActiwearProto` (frames, golden tests from the capture / decompile) + `ActiwearBridge` (socket, keep-alive, battery)
  in `branding/java/src/…`, handed a row like WiEMS (`BtBridge` path); limits from this table and
  `docs/xems-safety-limits.md`; channel map measured on the body as in `docs/xems-wiems-app.md`.
- Wi-Fi on Android: the tablet joins the pack's network (or the pack joins ours) — decided by step 1/2.
- Windows: the same core in a small desktop build after Android works.
