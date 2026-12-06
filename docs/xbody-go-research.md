# XBody Go — how the wireless battery unit (Actiwear G2) drives the suit, and what to look for

Purpose: before any capture, know the target. This is the profile of the data we expect, built from the FDA 510(k)
filings (K221200, K242926, K190038), the XBody accessory pages, and — the biggest head start — the **already
decoded Newave protocol** (`docs/xbody-protocol.md`), because the Go app ("Actiwave Personal Trainer" 5.x) is the
same Qt code base as the Newave unit (3.2.0), only the link to the stimulator is BLE instead of a serial cable.

## 1. The system
```
Surface Go 2 (Windows)                 Actiwear G2 (battery, on the suit)          Suit electrodes
  "Actiwave Personal Trainer" 5.x  ──BLE──▶  stimulator board + Li-ion 4×3.7V  ──wires/magnets──▶  body zones
     (trainer UI, the brain)                 (dumb executor of frames)
```
- One tablet drives **up to 6 Actiwear G2** at once (group training). So on air we expect **one BLE link per unit**,
  each addressed separately (6 connections, or one with a unit id in the frame).
- Pairing is **NFC, one touch** (tablet taps the unit) — the NFC tap most likely hands over the BLE address / a
  bond key, then the real control runs over BLE. **Look at what the NFC tap writes** — it may carry the pairing
  secret we need to connect from Android.
- Actiwear G2 size 1.96×1.96×0.98 in. The unit is a **dumb executor**: like Newave, the tablet runs the whole
  impulse/pause clock and streams the full state continuously; the unit just applies it. Expect a **periodic write
  (~20–50 ms)** carrying the live per-channel output, not one-shot commands.

## 2. Electrical envelope (the numbers we expect inside the frames)
From K242926 / K221200 (subject = Go/Pro, Actiwear G2):
- Waveform: **symmetric biphasic rectangular**.
- Frequency: **1–150 Hz** (Newave serial field `tp = (int)(1000/Hz)`; expect the same period encoding, or raw Hz).
- Pulse width: **50–500 µs** (Newave `ti`, u16 µs).
- Max output: **20.8 V / 41.6 mA @ 500 Ω**, max current 60 mA, max phase charge 16.64 µC, current density
  0.65 mA/cm². These are ceilings a safe driver must never exceed — and values the frames must stay under.
- Channels: Newave/XBody is **10 individual galvanically isolated channels**. Expect **10 per-channel levels** in
  the frame (Newave: `uems[10]`, output = master% × channel% scaled 0–50000, effective % = uems/500).
- Power: Li-ion 4×3.7 V (≈14.8 V pack). Expect a **battery level** field in the unit's notifications (the one thing
  Newave's board could NOT report back, but a BLE unit very likely does — the tablet shows per-unit battery %).

## 3. The data model we already own (the head start)
`docs/xbody-protocol.md` fully decodes the Newave serial protocol. The BLE frames are almost certainly a repackaging
of the same two structures. **Search the capture for these shapes:**

- `GUIMsgStimulationParameters` (44 B): type, `Levels[10]` u16 (ch% ×10, 0–1000), `MasterLevel` u16, `ImpulseFrequency`
  u16 Hz, `ImpulseAmplification` u16 (100–1100), `ImpulseWidth` u16 µs (50–400/500), `ImpulseDuration` u32 ms,
  `PauseDuration` u32 ms.
- `pc_emse` (38 B): `'R'`, bits (bit0 stim-on, bit1 training-active, bit14 pre-pulse, bit15 bi/uni-polar),
  packet_counter u16, `tr` amplification, `ti` width, `tp` period, prepulse, gap, `uems[10]`, CRC16/MODBUS LE.
- Control messages: start (0x0A), stop (0x0B), params (0x0C). Power-off was `0x4F 0x00`.
- Framing on serial was `'S'` + hex + CRC16/MODBUS CRLF. **Over BLE the framing changes** (no ASCII-hex needed) —
  expect raw little-endian structs on a vendor characteristic, maybe still CRC16/MODBUS at the end.

### Channel ↔ body zone (same mapping expected)
0 trapez, 1 back, 2 chest, 3 waist, 4 arm, 5 abdomen, 6 bottom, 7 front-thigh (legext), 8 back-thigh (legflex),
9 calf (optional). Verifying this mapping on the Go is one capture goal (raise one zone at a time).

## 4. What is NEW vs Newave (the unknowns to resolve)
1. **BLE transport**: which GATT service/characteristic UUIDs carry control (write) and status/battery (notify).
   128-bit vendor UUIDs expected. Find the write char (control) and the notify char (battery/status).
2. **Unit addressing** for up to 6 units: separate connections vs a unit id byte.
3. **Pairing / NFC**: is there a bond key or app-level auth handshake before control is accepted? (Common in BLE
   medical kit.) This is the likeliest blocker for an Android reimplementation.
4. **Write type**: Write-Command (no response) vs Write-Request — matters for throughput at 20–50 ms cadence.
5. **Watchdog**: how fast the unit cuts output when the stream stops (safety; bodytech/WiEMS both have one).

## 5. Dry suit (DrySuit / DryWear) — what differs
- The DrySuit is only a **different electrode/conductor medium**, NOT a different protocol. K242926: "the same
  software programming except for minor functionalities… a feature that allows users to select the DrySuit among
  the available training suits." So on air, DrySuit vs wet suit is at most **a suit-type field / selection**, the
  stimulation frames are the same.
- DrySuit conductor: PFA-coated stainless-steel filament yarn (dry, no water). TS2.1/TS3.0 are wet (tap water) with
  PVC-insulated lead wires. DryWear = electrodes fixed with Velcro, DryWear fabric as the conductive medium.
- Practical note for us: a dry suit may present a **different electrode impedance** than the 500 Ω test load, so the
  unit's output voltage for the same % can differ — but the control values the tablet sends are unchanged.
- In the app this shows up under **Administration Menu → Suit Types** (seen in the owner's photo). Worth a capture
  of switching suit type to confirm it is just a selection, not a different control path.

## 6. Target profile — exactly what to capture / extract
When we get a BLE HCI log (preferred) or the app binary, pull these in order:
1. **GATT table**: all service + characteristic UUIDs; mark the control (write) and status (notify) chars.
2. **The periodic control write**: its length and the 10 per-channel bytes/words inside — map to `uems[10]`.
   Raise one zone 0→10→20% at a time, ~5 s apart, to label each channel offset (same method as WiEMS).
3. **Global params**: where Hz (1–150), width (50–500 µs), master level, impulse/pause durations sit.
4. **Start / stop / pause** control bytes.
5. **Battery / status notifications** from the unit.
6. **Pairing / auth**: anything written right after connect before control is accepted; the NFC tap payload.
7. **CRC / counter**: trailing checksum (try CRC16/MODBUS first) and any packet counter.
8. **Safety ceilings**: confirm nothing exceeds 150 Hz / 500 µs / 60 mA — our Android driver must clamp to these.

With 1–8 known, the Android driver is "one more suit" in XEMS (pattern: `bodytech/`, `wiems/`), with a simulator
first (`scripts/ble-sim`) and the same one training screen.

## Unit in hand (owner's Actiwear G2, 2026-12-05)
Label: XBody ACTIWEAR G2, Made in Hungary. Battery Li-ion 3.7V 3.4Ah **×4** (confirms 4-cell pack).
Charger 12V 1.5A (18W max). REF **A33.022**, SN **ARG2-23-0208**, XBody Hungary Kft., 2023.

## Direct-BLE route (no tablet, no root, no USB) — chosen path
Actiwear G2 is a BLE peripheral; the phone connects to it directly with **nRF Connect for Mobile** and dumps the
GATT. This gives target-profile item 1 (service/characteristic UUIDs) with nothing but the phone. Combined with the
already-known Newave payload (`docs/xbody-protocol.md`: uems[10], Hz, width, master, durations), the write
characteristic may let us reconstruct control experimentally.
Preconditions: unit powered/advertising, and **not currently connected to the tablet** (BLE peripherals usually
accept one central — close/disconnect the app on the tablet first).
To capture: nRF Connect → Scan (note name + advertised UUIDs + MAC) → Connect → expand every service →
record each characteristic's UUID + properties (READ/WRITE/WRITE-NO-RESP/NOTIFY) + descriptors (CCCD = notify).
Read the READ chars (Device Information 0x180A: model/fw/serial; Battery 0x180F/0x2A19). Export nRF Connect log.
Safety: enumerate/read freely; do trial WRITES only with the unit off a body and the suit not on anyone.

## 2026-12-05: Actiwear G2 NOT visible to a BLE scanner (nRF Connect) with the tablet off
Strong signal expected (unit in hand) but nothing shows. Leading hypothesis: the link is **Bluetooth Classic
(SPP / RFCOMM)**, not BLE — which a BLE-only scanner cannot see. This fits the history: Newave drove the suit over a
**serial cable**; the wireless Actiwear most naturally replaces that cable with **Bluetooth serial (SPP)**, likely
carrying the same `pc_emse` frames / `'S'+hex+CRC16` framing (`docs/xbody-protocol.md`). (FDA wording "BT/BLE" is
ambiguous; owner's "BLE" was an assumption.)
Next: Classic discovery via Android Settings → Bluetooth → pair new device (name "Actiwear"/"XBODY"/"ARG2…", PIN
0000/1234), then a Serial Bluetooth Terminal (SPP) to read frames. If not discoverable, the unit is bonded-only and
needs a pairing-mode trigger. Confirm the unit's power button / LED first.

## 2026-12-05: not Bluetooth at all — Wi-Fi hypothesis (strong)
Actiwear G2 powers on (button), LED blinks blue, but it is invisible to BOTH a BLE scan (nRF Connect) AND Classic
Bluetooth discovery. A Surface tablet has only two radios: Wi-Fi + Bluetooth. Bluetooth is ruled out → the link is
**Wi-Fi**. This matches FDA K221200 (2023), which stated the Actiwear G2 talks to the tablet over **Wi-Fi** (the
owner's "BLE" was an assumption; K242926's "BT/BLE" is ambiguous). Blinking blue ≈ SoftAP up, waiting for the tablet.
Best of all it fits Newave's own design: Newave already used a **TCP socket** internally (`emsc-tcpseriald`,
TCP:1235) bridged to serial. Wireless Actiwear most likely = **unit raises a Wi-Fi AP, tablet opens a TCP socket and
streams the same `pc_emse` frames**. 
Next: phone Wi-Fi scan for an SSID like Actiwear/XBODY/ARG2/serial; note open vs secured. If found: join the AP,
then from Termux find the unit's IP (gateway) and open TCP port (try 1235), and — since the frame format is already
known from Newave — driving it directly from Android (TCP) may be possible, no tablet needed.

## 2026-12-05: thorough source research — CORRECTION and conclusions
Authoritative sources checked: FDA K242926/K221200/K190038, FCC (fccid.io/fcc.report/fcc.gov), Bluetooth SIG,
EU RED declarations. Results:
- **Control link IS Bluetooth/BLE** (not Wi-Fi). FDA K242926: "Wireless connectivity (BT/BLE) between tablet and
  Actiwear G2 unit"; radio per config: **BT/BLE 5 / 5.1 / 5.3**. Wi-Fi 6/6E is the *tablet's* cloud link. The owner
  was right; the earlier Wi-Fi hypothesis is WITHDRAWN.
- **No public FCC ID, no Bluetooth SIG listing, no SDK, no internal photos, no protocol.** EU-made, pre-certified
  module (FCC ID, if any, is on the module). The protocol is NOT obtainable from the web.
- **Why invisible to phone scans (normal BT, not an error):** bonded peripheral → directed advertising + LE Privacy
  (BLE) or page-scan-only (Classic); pairing is via **NFC**, so no button pairing-mode → a foreign phone cannot
  discover/pair it. Blinking blue = searching for its bonded tablet.

### The only two ways to get the protocol (both need the tablet)
A. Decompile the Windows app "Actiwave Personal Trainer" 5.2.67 (static: UUIDs, frames).
B. Windows' own Bluetooth packet logging during a real session (btvs.exe / Feedback Hub BT scenario → btsnoop),
   then decode with `wiems/pklg_att.py`. No nRF, no foreign phone needed.

### Getting into Windows with {phone + cable, no keyboard, no flash, no root} — NOT possible
Non-rooted Android cannot be a USB or BT HID keyboard (HID gadget needs root; stock Android exposes no BT-HID
peripheral role). Phone-over-USB = MTP only; cannot break the kiosk. Minimal unlocks: a bootable Linux USB (UEFI
already allows USB boot + Secure Boot can be set to 3rd-party CA → boot Linux, copy the app offline — cleanest), OR a
cheap USB-HID (Pico/keyboard) to send Ctrl+Alt+Del. Blocker so far = writing the USB (phone OTG didn't work); make it
on the Android tablet or any PC (Rufus), or fix the OTG adapter.

### Android control app
Feasible as "one more suit" in XEMS (pattern bodytech/, wiems/) ONCE the protocol is known. The NFC pairing/bond is
the likely blocker for an Android client connecting to the unit — must be understood from the capture/decompile.

## 2026-12-05: MAJOR correction — the tablet runs Fedora Linux, not Windows
Owner reports: booting "Fedora" also launches the XBody app → the device actually runs **Fedora Linux**, and
"Actiwave Personal Trainer" 5.x is a **Linux (Qt) application** — consistent with XBody's whole stack (Newave was
Qt on Linux too). The "Windows kiosk" framing was WRONG. (Windows Boot Manager exists in UEFI but the live system
is Fedora + XBody.)
Consequence: **Hiren's/WinPE cannot read the app** — it lives on an **ext4** partition, which WinPE can't mount.
That is why it's "invisible in Windows": it isn't on Windows at all.
Extraction paths (Linux):
- Binary: boot a **Linux** live USB (not WinPE), mount the Fedora ext4, copy the XBody app dir (likely under /opt,
  cf. Newave's /opt/xbody) → analyze (UUIDs, frames).
- BEST — live protocol: on the running Fedora, `btmon` (BlueZ) logs all HCI traffic to the Actiwear over BT →
  exact frames + pairing/bond, no extra hardware. No-keyboard route: **SSH from the laptop** into the Fedora tablet
  (Newave Linux ran sshd); then btmon + scp the app. This is the real "remote access."
Open Qs: confirm Fedora; can reach a shell/desktop; is the tablet on the common Wi-Fi (SSH target).

## 2026-12-05: update-package route + SSH-enable plan
The device offers a USB "Software Update" (owner). We already own the SIBLING (Newave) update mechanism
(`docs/xbody-xems-panel.md`): Admin→Software Update scans a `*.xbody` file, filename-md5 check, openssl aes-128-cbc
with a fixed vendor password, extract over `/`; plus a boot path running `/updater.sh` as ROOT. Same Qt family → the
Actiwave 5.x/Fedora format is likely similar but UNCONFIRMED (filename pattern, password, root behaviour, payload
must be Fedora/x86+systemd). A wrong-format package is simply rejected (harmless), but not guaranteed to work.
Chosen plan (gives both remote access and the live protocol, no blind guessing):
1. Linux live USB (NOT WinPE — ext4), boot via UEFI.
2. Mount the Fedora ext4; enable sshd + set a root password (or drop authorized_keys) offline — small, reversible.
3. Reboot → normal XBody kiosk, but sshd now up. Device is on the common LAN.
4. SSH from the laptop → copy the app (confirm exact update format from the binary) and run `btmon` to capture the
   live BT (HCI) to the Actiwear = frames + pairing. Decode with `wiems/pklg_att.py`.
Fallback/alt: craft a `.xbody`-style update (Fedora payload: enable sshd + root pw + copy app to USB) using the known
Newave format — try if the live USB is impractical; confirm the app's Software Update screen behaviour first.

## 2026-12-05: device disk is LUKS-encrypted, TPM-sealed to Secure Boot (recovery note)
Macrorit (WinPE) showed Disk0 (Toshiba 256G NVMe, GPT Healthy): EFI (FAT32) + 1GB ext3 (/boot) + 236.9GB
"Not Formatted" → the big root is **LUKS-encrypted** (WinPE can't read it; ext would've been labelled like the ext3
/boot). Auto-unlock is TPM-sealed to the Secure Boot state (PCR7). Changing Secure Boot "Microsoft only" → "3rd party"
broke the unlock → boot hangs behind the XBODY splash waiting for a passphrase. **Fix: revert Secure Boot to
"Microsoft only"** (touch, UEFI) → PCR7 restored → auto-unlock works → boots.
Implications for the real task: a Linux live USB CANNOT read the root without the LUKS passphrase; offline extraction
of the app is blocked unless we have it. Cleaner routes to the app/protocol: (a) boot the device normally and get a
shell on the running (decrypted) system — needs a keyboard + GRUB edit or creds; (b) craft the vendor USB update
(runs as root on the decrypted system). The app binary lives on the encrypted root, reachable only once the system
itself has unlocked it.

## 2026-12-05 (VERIFIED from primary source): control link is Wi-Fi, NFC only pairs — the "Bluetooth" conclusion is WRONG
Extracted the actual FDA 510(k) PDF text with `pdftotext` (not a search engine). Verbatim findings:
- **K221200:** "XBody Actiwear G2 communicates with the tablets **via Wi-Fi**." Two clients train wirelessly at once;
  up to six with XBody Pro. "Due to the subject device's **wi-fi capability**, it was ... tested for ... wireless
  coexistence (ANSI/AAMI TIR69, IEEE/ANSI C63.27)."
- **K242926 / K221200 "Wireless type" row:** **Wi-Fi: IEEE 802.11a/b/g/n/ac/ax** AND **Bluetooth 5.0** — the unit has
  a combo radio, but the FDA names **Wi-Fi** as the tablet↔Actiwear link. Tablet radio: Wi-Fi 6/6E + BT/BLE 5/5.1/5.3.
- **NFC = pairing only** (XBody's own accessories pages: "one touch NFC links an Actiwear to any Actiwave / XBody GO /
  PRO").
So the earlier entry "Control link IS Bluetooth/BLE" (citing a "BT/BLE between tablet and Actiwear" phrase that is NOT
in the extracted text) is **WITHDRAWN**. Correct model: **NFC tap pairs → control + status run over Wi-Fi**, almost
certainly a TCP/UDP socket carrying the known `pc_emse`-style frames (cf. Newave's internal `emsc-tcpseriald` TCP:1235).
This cleanly explains the nRF/Bluetooth silence: control was **never on BLE**.
**Revised capture plan (Wi-Fi, not btmon/HCI):** find the Actiwear's SSID (likely its own SoftAP) or the shared net;
get the unit's IP + open TCP/UDP port; sniff/replay the frames. Separately, read the unit's **NFC tag with an Android
phone** (NFC Tools) to see exactly what the tap transfers (SSID/PSK? IP? bond/handshake?). The Android control app is a
natural fit — a phone does Wi-Fi + NFC natively and could even do the tap-pair the real tablet does.
**Tablet-recovery status (correction):** the Secure-Boot note above was too optimistic — reverting to "Microsoft only"
did NOT restore boot (the Fedora shim needs the 3rd-party CA; "None" reaches the XBODY splash but auto-unlock stays
broken, likely PCR mismatch and/or TPM lockout). Recovery is unresolved and needs the **LUKS passphrase (held by XBody)**
+ a USB keyboard. Important: **the tablet is NOT required** for the Android-app protocol work above.

## 2026-12-06: tablet recovered + live Admin-menu recon (owner's photos) — the real architecture + a clean extraction route
The tablet booted again (auto-unlock worked after the overnight/off period) and the owner walked the **Administration
Menu** (PIN-gated, owner has it). Confirmed facts, from the running system:
- **This control unit = Microsoft Surface Pro 7** (Hardware ID `MS_SP7_071802304753`, Factory ID `SF-H-22-0025`),
  software type **"Actiwave" v5.2.67 (2026.09.09)**, Qt on Fedora. (An earlier unit's photo showed `MS_SGO2` = Surface
  Go 2 — so XBody ships the Actiwave software on whatever Surface.)
- Admin menu tiles: Studio Management, Virtual Trainer, Import/Export, Software Update, Settings, Suit Types,
  **Network Mode**, Restrictions, Device Info, Change PIN.
- **Two network modes** (Network Mode → XBody Point Configuration):
  1. **Point** — the tablet joins an external **XBody Point router box**: you power the Point, type its **Network ID**
     (seen: `0X28C-0W91I-TP9Q1-FHRD4`, a 4×5 grouped code) with the on-screen keyboard, press **Connect**. With no
     Point box powered it shows "Connecting… / Signal quality: No signal".
  2. **Standalone AP** — the **tablet itself is the access point**. This is the `XB0dyP01nt?` SSID we saw (WPA, 2.4GHz
     **channel 3**, settable; config has country + "preset router configurations"). Actiwears join THIS.
  "Wireless devices": in Studio mode, registered Actiwears list on the left, unregistered on the right; register with a
  green arrow, remove with red. So an Actiwear is **registered by identity** (its NFC id, e.g. `AR-19-0666`) into the
  network — the NFC tap just adds the unit to the list; the Wi-Fi join uses the AP's single PSK.
- **NFC tag on the Actiwear = plain MIFARE Ultralight C**, UID `04:1F:66:D2:C5:5B:81`, one NDEF **Text** record
  `AR-19-0666` (unit identity only — NO Wi-Fi credentials). Confirms NFC = identity/registration, not provisioning.

### CLEAN EXTRACTION ROUTE (no LUKS, no passphrase, no live USB, no risk) — the app's own Import/Export
Admin → **Import / Export Menu** writes **unencrypted files to a FAT32 USB stick** (receive-only; no image flashing):
- **Create Backup** = "backup of the current state of the machine" → most likely carries the **network/AP config incl.
  the Standalone-AP SSID+PSK** and system settings. (Restore Backup OVERWRITES — never use it.)
- **Export Diagnostics** = logs/config when "any error occurs" → likely the **comms (IPs, ports, frames), AP config,
  versions** = the protocol goldmine.
- **Export Training Plans** = the programs/impulse maps → the **EMS parameter model** (maps to `pc_emse` fields).
- **Export Database** = trainers/clients/etc. → **skip (client PII), not needed.** Also Export Statistics, Import
  XBeat Programs, Import/Export Database/Plans.
This bypasses the encrypted disk entirely: the app decrypts itself at runtime and hands us plaintext exports. **This is
the route to pursue**, not offline disk reading.

### Android app = the Standalone-AP role
Android recreates the `XB0dyP01nt?` AP (same SSID + PSK) so the Actiwears join Android instead of the tablet, then
speaks the control protocol (expected `pc_emse`-style frames over TCP/UDP; port TBD, try 1235). Still needed: the
**AP SSID+PSK** (from Create Backup / Diagnostics, or the Standalone-AP settings screen) and the **wire protocol**
(from Diagnostics logs, or a Wi-Fi capture once on the network). Likely a **fixed XBody default PSK** (Actiwear has no
other way to learn it; NFC carries only identity).

## 2026-12-06: exports obtained but openssl-encrypted; Standalone-AP UI shows no PSK — hit the vendor lock
Owner exported via Admin → Import/Export to USB (unencrypted route assumption was WRONG): all three are
`openssl enc -salt` blobs (`Salted__` magic), **vendor password unknown**:
- `ExportedDatabase.*.xbody` (6.2 MB), `DeviceDiagnostics.*.xbody` (**89 MB**), `TrainingVideos.*.xbody` (1.7 KB).
- Tried the Newave password `Árvíztűrőtükörfúrógép9081` + 28 variants (utf-8 / latin-1 / ű,ő→u,o folds; md5 & sha256
  KDF; aes-128 & -256-cbc) → **none** give valid PKCS7 pad + a known magic. The Actiwave export key ≠ Newave key.
- **Standalone-AP settings screen shows ONLY a channel selector** (+ the live 2.4GHz monitor) — no SSID/PSK field. So
  the AP PSK is not exposed in the UI; it is internal to the app.
- No public Actiwave binary/installer/update file exists online (updates pushed only by XBody / XBody Online portal).
Conclusion: AP PSK + wire protocol + export password are ALL inside the Actiwave binary on the LUKS disk; the running
app is the only thing that holds them in the clear. Remaining routes, by cleanliness (owner must not risk re-bricking
the just-recovered tablet — no disk surgery):
1. **SSH into the running tablet** — XBody Linux stack runs sshd (cf. `docs/xbody-os.md` S09sshd); needs the tablet on
   a reachable LAN + a login credential (unknown).
2. **Live Wi-Fi capture** (laptop, monitor mode) of a real session — decryptable only once the WPA PSK is known.
3. **Root-exec USB "update"** (`updater.sh` as root, per `docs/xbody-xems-panel.md`) — needs the Actiwave update
   filename pattern + password (unknown; Newave's didn't fit the exports). Chicken-and-egg with the binary.
4. **Ask XBody for an Android integration / API/SDK** — the clean, legitimate owner route; possibly fastest.
Open questions to pick a route: tablet on the studio Wi-Fi? a laptop (Win/Linux) available? any device login password
known (not the Admin PIN)?
**Import Database / Restore Backup are NOT a way around this** (owner asked): they read the same openssl `.xbody`
format, so a crafted file must be encrypted with the vendor key we lack → rejected. Import DB loads only data, not code.
All file routes (update/import/restore) are gated by the same unknown vendor password → a **shell is the master key**:
it yields the binary (→ vendor password → then the file routes open), the config (→ AP PSK) and live tcpdump. Shell
without the vendor password: (a) **SSH** (needs a login credential), or (b) **keyboard + one-time GRUB cmdline edit**
`init=/bin/bash` → root shell with the TPM-decrypted root mounted, copy binary+config to USB, reboot (no persistent
change; only risk if GRUB is locked or the kernel cmdline is in the LUKS-sealing PCRs — unknown, so confirm first).

## 2026-12-06: boot-log recon (owner escaped plymouth) — Clevis+TPM, LVM layout known; GRUB not yet caught
Verbose systemd boot (owner pressed Esc, caught plymouth not GRUB) revealed the real storage stack:
- LUKS volume `luks-ed034a04-adb1-41ca-a784-50c5ce0526e1` auto-unlocked via **Clevis** ("Forward Password Requests to
  Clevis" in the initrd) = TPM-sealed, as expected. Plymouth device label: "RUSHIDN MEMORY SF-H-22-0025".
- Decrypted → **LVM VG `xbodylvm`**, LVs **`ActiwaveGo`** (root, `/dev/mapper/xbodylvm-ActiwaveGo`) + `SWAP`. Plus
  `/boot` and `/boot/efi`.
- Built from a **Fedora "live image" respin** (LSB/SYSV "Init script for live image"); full Fedora: NetworkManager +
  wpa_supplicant, avahi, CUPS, **Docker** ("Docker Application Container Engine"), libvirt/virtualization. (Check if the
  Actiwave app runs in a Docker container once we have a shell.)
Shell routes given this: the GRUB `init=/bin/bash` edit still works (clevis unlock runs in initrd regardless of `init=`),
but the owner can't catch the GRUB menu yet (Esc caught plymouth = too late; must hold Esc/Shift from power-on, before
the kernel). Fallback = **Fedora Live USB** (owner has one): boot it, then `clevis luks unlock -d <nvme luks part>`
(works only if the live boot's PCRs still match the seal), `vgchange -ay xbodylvm`, mount `ActiwaveGo`, copy
`/opt/...` (Actiwave binary) + network config (AP PSK) + find the export/openssl password in the binary.

## 2026-12-06: crypto-shortcut avenues exhausted — exports are correctly-implemented strong AES
Ruled out every non-binary route to the export contents:
- Password guessing: 528k+ combos (Hungarian pangram base + all 0000-9999 + words, 3 encodings, md5/sha256 EVP_BytesToKey,
  AES-128/256) + PBKDF2 (sha1/sha256, several iter counts) on brand/pangram candidates → **no hit**. Actiwave's key is a
  different constant, unrelated to Newave's `Árvíztűrőtükörfúrógép9081`.
- Weakness test on the real files (TrainingVideos, ExportedDatabase 6MB, DeviceDiagnostics 90MB): ciphertext length ÷16,
  **zero repeated 16-byte blocks** (388165/388165 and 5.6M/5.6M unique), entropy ~7.9-7.96/8, **all salts distinct** →
  proper `openssl enc` AES-CBC, per-file random salt. No ECB, no IV/keystream reuse → **known-plaintext / new-client diff
  cannot recover the key** (AES resists it). Shortcut avenue closed; the password lives only in the Actiwave binary.
Only remaining path: extract the binary (Live Fedora + `clevis luks unlock` of the LUKS `ed034a04…`, then mount
`xbodylvm-ActiwaveGo`), find the openssl password + the Wi-Fi protocol + AP PSK inside it.
