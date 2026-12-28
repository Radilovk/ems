# WiEMS unit — BLE protocol (from capture 1)

Source: owner's iPad (iPad12,1, iPadOS 26.6.1), app Wiems 1.8.45, sysdiagnose 2026-10-16 00:08 with Apple's
Bluetooth logging profile → `bluetoothd-hci-latest.pklg` → `wiems/pklg_att.py` →
`wiems/logs/capture1-20261016-wiems1.8.45-att.txt` (one connection, ~11 min, 804 ATT ops).
Field names come from the app's own log lines in the same sysdiagnose (`system_logs.logarchive`, parsed with
mandiant/macos-UnifiedLogs; Wiems logs in Spanish, most values public) — lined up with the HCI writes by time
(pklg t=0 ≈ 23:56:12.4 local). "(log)" = name confirmed by the app's log; otherwise inferred.

App log lines that name the fields (verbatim):
`CCC-Dur,fr,w,r,Ru,Rd,dec del programa:41-84-4-8-0-0-126-5-2` · `Configurar frecuenciaResting: 5 - 100` ·
`Configurar anchuras:<private>` · `CCC-Corrientes enviadas a <unit>:12-0-2-15-15-15-13-13-0-15` ·
`Arrancar 1` / `Arrancar 0` · `Segundos running <unit>: 43` · `Minutos usados en <unit>: 72323` ·
`Minutos comprados en <unit>: 73200` · `Curr_comp: Calculada 0` / `Recibida 0` / `Not 0xA5` · `Bateria dispositivo: 75`.

## Device
- Advertised name **`WIEMS - EMS Device`**, address 88:6B:0F:CC:BE:49 (this unit).
- DIS: model number (2A24) `1.2.19`, serial (2A25) `204430018`. Battery service 180F, 2A19 read + notify
  (81 % → 44 % over the session, notified every ~15–60 s).
- Vendor service **`7764d8fe-c6a9-11e4-8731-1681e6b88ec1`** (handles 0x000e–0x004f). All vendor UUIDs share the
  tail `-c6a9-11e4-8731-1681e6b88ec1` or `-c717-11e4-8731-1681e6b88ec1` (time-based UUIDs from 2015).
- MTU: iPad asks 185, unit answers **23** → every write ≤ 20 bytes. All writes are Write Request (ACK'd ≈ 40–60 ms).

## Characteristics (value handle on this unit; match by UUID, never by handle)
| UUID prefix | handle | props | use (confidence) |
|---|---|---|---|
| `7764eda8` | 0x0043 | R W N | **Run control** (log "Arrancar 1/0"): write `25` = start, `00` = stop. Notifies `01` every ~1 s while running, `00` on stop (sure) |
| `776439af` | 0x004a | R W | **Program** (log "Dur,fr,w,r,Ru,Rd,dec"), 10 B + XOR: `Dur fr w r Ru Rd dec_lo dec_hi phase XOR` — fr = **Hz** (84/89/92 seen), w / r = **work / rest s** (4 / 8, matches the clock), Ru / Rd = ramp up / down (0, 0–1), Dur = 41 and dec = 0x057e (1406) unknown units, phase = 2 while arming, 0 once running (log) |
| `7764e8bc` | 0x0025 | R W | **Rest frequency** (log "frecuenciaResting: 5 - 100"): `Hz 64 00 00 00 00 00 00 a5 XOR` — Hz in the pause (5/6/7), second byte 100 (rest %?) |
| `7764e556` | 0x001c | R W | **Pulse widths per channel** (log "Configurar anchuras", written at the same moment): `7f 7f 6d 49 7f 7f 64 52 7f 52`, unit unknown (127 = max?) |
| `966e06c6` | 0x002e | R W | **Live channel strength**, 10 B = 10 unit channels; which muscle each reaches is the suit's (first assumed "XBody's order" with 5 Седалище / 6 Корем — the old static decode; XBody's measured order has 5 Корем / 6 Седалище; the WiEMS app sets it per suit in its service mode), value in bits 0–6 (seen 0–0x14), bit 7 = flag (unknown — the app logs the values without it). No checksum (log "Corrientes enviadas") |
| `7764f042` | 0x0035 | R N | **Session clock** (log "Segundos running"): 6 ASCII digits = elapsed time in 0.1 s; bit 7 of the first byte set = work phase started, clear = pause started. Capture: work ≈ 4 s, pause ≈ 8 s (sure for the clock, likely for the phase bit) |
| `b1f5a058` | 0x0031 | R N | Status / current check: idle `00 0N 00… c5 5c`; at each work start the unit sends `…a5…` then 20 small values 0–3 → the app's "Curr_comp" (current comparison, calculated vs received) |
| `7764d000` | 0x0039 | R N | **Minutes used** (log "Minutos usados"): ASCII `072323`, read after every stop. The app also gets "minutes bought" (73200) from the vendor server — a pay-per-minute scheme. The **unit does refuse** at the limit (run → "02"); the app never writes a reset (see the name table below) |
| `7764f19a` | 0x003d | R | `aa 27 ef 16 7d 28` — read once at connect (unit id / key?) |
| `776416cb` | 0x004d | R N | `da 00 00 01 13 02 00 00 0c 00` — read once at connect (config) |
| `7764db60 dcaa e038 e420 e678 e79a dde0 df0c a25c 5cb2` | — | — | never touched by the app in this capture |

## Characteristic names from the vendor app's code (NooFit Pro 1.1.4, read 2026-11-17)
Decompiled `WiemsProEasy` (.NET MAUI, `libassemblies.arm64-v8a.blob.so` → XALZ/LZ4 → IL). Class
`WiemsProEasy.Models.Aux.DispositivoConectado` names every characteristic; these are facts only (no vendor code here):

| UUID | vendor field | the app uses it in |
|---|---|---|
| `7764eda8` | `uuidArrancarParar` | start/stop (Arrancar/Parar/Pausar/Reanudar) — our "run" 0x25/stop |
| `966e06c6` | `uuidEnvioCorrientes` | live channel strengths (ConfigRealCurrents) |
| `7764e556` | `uuidAnchuras` | pulse widths |
| `7764e678` | `uuidAnchurasExt` | widths (fisio) |
| `7764e8bc` | `uuidFrec` / `7764e79a` `uuidFreqDiv` | frequency, freq-divider |
| `7764f042` | `uuidSesRunning` | session running |
| `b1f5a058` | `uuidChStatus` | channel status / current check |
| `776439af` | `uuidExtra1` | ConfigTraining (the program set-up) |
| `776416cb` | `uuidExtra2` | ReadExtra2 (the start-state byte: `…0c` idle, `…01` ran, `…02` refused) |
| `7764d000` | `uuidMinutosUsados` | **read only** (ReadMinutesUsed) — minutes used |
| `77645cb2` | `uuidSerieMinutos` | **defined but NEVER read or written by the app** |
| `7764a25c` | `uuidFirmware` | **firmware DFU only** (cargarPaqueteDeFirmware) — not a quota key |

**The minutes quota is not renewed over BLE by the consumer app.** Every characteristic was checked: the app only
*reads* minutes used (`7764d000`), and manages the quota entirely server-side (Cuotas, Códigos de activación — the
vendor backend). The unit's firmware enforces the limit and counts minutes; the one writable minutes characteristic,
`uuidSerieMinutos` (`77645cb2`), is the vendor's provisioning/top-up path and the end-user app never touches it, so
its value format is unknown from the app alone. There is **no magic BLE write to discover in the app**: a real key
would have to come from a capture of a vendor top-up, or from the firmware. Writing guesses to `7764a25c` is unsafe
(it is the firmware-update characteristic). Our probe therefore targets only `77645cb2`, at zero current, as a
labelled experiment (WiEMS app 1.35).

## The vendor server (from NooFit Pro 1.1.4 IL, 17.11) — activation / minutes
Hosts (`DnsFallback` class, name → fallback IP):

| host | IP | role |
|---|---|---|
| `pro.wiemspro.com` | 82.223.24.208 | main REST API (`api/dispositivos/…`, `api/competicion/…`, `api/circuito/…`) |
| `wcommerce.wiemspro.com` | 82.223.205.107 | **commerce / billing** (where minutes/subscriptions are bought) |
| `testws.wiemspro.com` | 82.223.132.36 | test web service |
| `biosensorssuit.com` | 82.223.14.222 | — |
| `n8nwiemspro.es` | 194.164.175.53 | n8n automation |

(A dev base `http://82.223.23.119:8500` also appears.) We do **not** probe these — third-party, account-gated.

**How activation / minutes work in the app (server-side only, class `ResponseWebService`):**
- Minutes live as a **subscription / cuota under a trainer-manager account**, not on the unit. Routes:
  `getCuotas`, `guardarCuota`, `creaSuscripcionManager`, `cancelaSuscripcionManager`, `getSuscripcionesApp/Manager`,
  `findCodigosActivacionByManager?idManager=`, `eliminaCodigoActivacion`, then `api/dispositivos/sincronizar`
  (returns `"OK"`). The device model carries `minutos_buyed` / `minutos_used` / `minutosTotales` as **data read from
  the server and the unit** — the app displays and books them.
- An **activation code** (`CodigoActivacion`) is redeemed on the server (it credits the manager's cuota); the app then
  calls `sincronizar`. **No route adds minutes to the unit, and no BLE write to the unit happens on activation.**
- Confirmed against the BLE layer: `uuidSerieMinutos` (`77645cb2`, the only writable minutes characteristic) is
  **never referenced** in the app; `uuidMinutosUsados` (`7764d000`) is **read-only**. So the unit's firmware minute
  gate is **provisioned out-of-band** (distributor/factory tool writing `77645cb2`, or at manufacture) — it is not
  refreshed by this app over BLE, even after a purchase.

**Consequence for XEMS:** there is no activation payload we can replay to the unit. Lifting the owner's unit limit
needs either the vendor to re-provision it (the legitimate path, via `wcommerce.wiemspro.com`), a capture of a
distributor provisioning write to `77645cb2`, or the unit firmware. The XEMS probe stays a safe, zero-current
experiment on `77645cb2` only (app 1.35).

## Firmware update (DFU) path — from NooFit Pro 1.1.4 IL (17.11)
The firmware characteristic `7764a25c` (`uuidFirmware`) is written **only** by the DFU flow. The chain:
- `ResponseWebService..ctor` sets `miURLFirmware` to a fixed vendor directory on `wiemspro.com/firmware/<two opaque
  path tokens>/easy/` (the "easy" model). `LecturaFirmwareAsync` GETs it (version string), `DownloadFirmwareAsync`
  GETs the binary into `fwData` (plain `GetAsync`, `ReadAsByteArrayAsync`, `no-cache` — HTTP, no signing in the app).
- The firmware files (from `CheckFWVersion`): the unit reports a version, mapped to a file on `miURLFirmware` =
  `http://wiemspro.com/firmware/<two opaque tokens>/easy/` + `archivo`: `1.2` → `EMS_V1.bin`, `2.5` → `EMS_V2.bin`,
  `2.6` → `EMS_V26.bin` (the owner's unit is 1.2.x → `EMS_V1.bin`). **As of 2026-11-17 these URLs 404** (the host is
  now WordPress behind Cloudflare; the path is gone or gated) and there is no Wayback snapshot — the image cannot be
  fetched from here. To study the minute check / the `77645cb2` format we need the `.bin` by another route (a unit
  dump over SWD/UART, a captured vendor DFU, or an older build that bundled it).
- `IniciaTelecarga` streams it: for `numPaqueteFirmware` = 0 … `numPaquetesTotales`, call `cargarPaqueteDeFirmware`,
  `Delay(10)` between packets, progress 0→100 %, then `FirmwareOK`. No start/stop/handshake command — just the stream.
- `cargarPaqueteDeFirmware` builds a **19-byte packet** and `WriteAsync`es it to `7764a25c`:
  `[0..1]` = packet index (from `numPaqueteFirmware`, ×256 = hi/lo), `[2..17]` = **16 firmware bytes** from
  `fwData` at that packet's offset, `[18]` = trailing byte. So 16 payload bytes per packet; `numPaquetesTotales` =
  `fwData.length / 16`.

**What this means for the minute limit.** `7764a25c` is the only characteristic that rewrites the unit's program, so
it is the one place the firmware-level limit could change. But the app only *relays* a vendor-built binary and does no
crypto itself — any integrity/authenticity check lives in the unit's **bootloader**. Lifting the limit this way would
need a firmware image that does not enforce it, i.e. a **modified image** that still passes the bootloader. That is a
full MCU-firmware reverse-engineering project (dump/obtain the image, find and remove the minutes check, satisfy the
bootloader's CRC/signature) with a real brick risk, not a BLE write we can derive. The vendor's own images enforce the
limit, so they do not help. We do **not** fetch the vendor firmware or attempt a reflash. This is recorded as protocol
fact only; the safe XEMS path remains the zero-current `77645cb2` experiment (app 1.35) plus the vendor re-provision.

## Every BLE write in the vendor app (complete inventory, 17.11)
Enumerated all `WriteAsync` sites in `WiemsProEasy` by target characteristic. The EMS unit is ever written on only:
`uuidArrancarParar` (start/stop), `uuidEnvioCorrientes` (currents), `uuidAnchuras`/`uuidAnchurasExt` (widths),
`uuidFrec`/`uuidFreqDiv` (frequency), `uuidExtra1` (ConfigTraining), `uuidFirmware` (DFU). (Plus Blautic sensor
configs on other devices.) **`uuidSerieMinutos` (77645cb2) and `uuidMinutosUsados` (7764d000) are written by
nothing, in any flow — including after a top-up.** So sniffing the end-user app's BLE while a quota is added shows
**no** unlock reaching the unit: the app never sends one. The unit's allowance is set out-of-band (a distributor
provisioning tool writing `77645cb2`, or the factory). The only BLE capture that reveals the unlock is of that
provisioning step, not of the consumer app.

## Live probe result on the owner's unit (1.35, 17.11 13:15 Sofia, report #18)
The 1.35 probe ran on the real locked unit (used 73223, tight). `77645cb2` **accepts writes** (no GATT error — unlike
read-only `7764d000`), so our writes reached it. But the gate did **not** open: after each write + zero-current arm the
unit still answered `02` (refuse). All six guessed values failed:
`000000`, `999999`, `00×6`, `ff×4`, `ff×2`, `01` → every one → `run 02`.
So the unlock is **not** a trivial value on `uuidSerieMinutos`: setting "bought" high (`999999`) does nothing, zeroing
does nothing. The format is non-trivial (a specific command or a signed token), or the reset lives behind another
path (e.g. a crafted packet on `7764a25c`/firmware, or `776439af`/`776416cb`). Blind guessing is exhausted — the next
step must read the firmware (`EMS_V1.bin`) to learn the exact `77645cb2` contract, or capture a real distributor
provisioning. The probe stays installed and safe (zero current); it records these 6 as tried and will not repeat them.

## Capture 2 (2026-11-28) — the vendor starting THIS unit, and what "02" really is
Second HCI capture (same method, owner's iPad, Wiems 1.8.45), of the **vendor app running a session on the owner's
unit** while its counter reads **073226** (ASCII, read at 7764d000). Decisive findings:
- **The unit RUNS at 73226.** 184 "01" notifications on the run char `7764eda8`, never a "02", counter frozen at
  73226 the whole session. So the "used ≥ bought (73200)" gate is **not** what stops our app — 73226 > 73200 and it
  still runs. The entire minutes-quota theory (and the `77645cb2` key search) was chasing a non-existent wall.
- **The start is a DOUBLE-ARM with a settle.** The vendor writes, per start:
  `776439af` program (phase 02) → `7764e8bc` rest → `7764e556` widths → `966e06c6` currents=0, **then ~1.5–1.9 s
  later the SAME four writes again**, then `7764eda8` = `25`. "01" comes ~4 s after "25". A single arm + an immediate
  "25" (what XEMS WiEMS did through 1.42) is refused with "02" in ~40 ms — a "program not latched" reject, not a quota.
- `776416cb` (uuidExtra2) byte 8: `0c` at connect (idle), `01`/`02` are the start-state, not a refusal we ever saw.
- `7764f19a` is **written once at disconnect** (`aa27ef…` → `aa27f0…`, a session-end counter write-back), never a
  start unlock. Rest `7764e8bc` byte 1 = `0x64` (100 %) in the vendor's writes (XEMS WiEMS sent 0 for a plain
  program — harmless to the start, left as is since changing it risks output in the pause).
- Fix shipped in XEMS WiEMS 1.43 (`docs/xems-wiems-app.md` "v1.43"): arm, wait ~1.5 s, arm again, then "25".

## Report #62 (2026-12-23, app 1.46) — the unit refuses the low-Hz / long-work program shape
First on-device report on 1.46 (the honest-no-start build), unit `886b0fccbe49`, counter 74424. The app's start is
now fully vendor-faithful: double-arm ~1.5 s apart + the `currents=0` keep-alive, Dur 41, correct XOR; the unit
**accepted every arm write** (all reflected in the failure snapshot) and refused only the run — `25` → `02` in ~71 ms,
three times (the two `retryDur` re-arms both at **Dur 41**, no ladder), then the honest card. So on 1.46 it is neither
the minutes counter (irrelevant), nor the sequence, nor our encoding.
- The refused program was `29 07 14 0a 00 00 7e 05 02 49` = Dur 41, **fr 7 Hz, work 20 s, rest 10 s** = XBody's
  **Кардио** mode (`Procs.java` MODE_CARDIO: `hz 7, onS 20, offS 10, cont`).
- **Every** vendor-confirmed start on this unit (captures 1 & 2) is `29 54/59/5c 04 08 …` = Dur 41, **fr 84–92 Hz,
  work 4 s, rest 8 s**. This unit has **never** been seen to accept so low a frequency / so long a work phase.
- Working hypothesis: a **unit-side limit on the program shape** (Hz too low and/or work too long for this firmware),
  not an app bug. Evidence-first: do **not** guess new Кардио bytes — first isolate which of the two (7 Hz vs 20 s work)
  trips it. Next test on the tablet: run **Мускули** (80 Hz, 4 s / 2 s — a shape this unit runs) → if it starts, the
  Кардио shape is the cause; then narrow with one capture of a cardio-style vendor program before changing the table.

## Report #63 (2026-12-28, app 1.46) — the same shape refusal, so the app now tests itself (→ 1.47)
Another on-device 1.46 failure, same unit, counter 74424. The refused program was `29 07 14 01 00 00 7e 05 02 42` =
Dur 41, **fr 7 Hz, work 20 s, rest 1 s** — still a **7 Hz / 20 s-work** program (not Кардио's 20/10, but the same
low-Hz / long-work family). `25` → `02` three times (both re-arms at Dur 41), then the honest card. The trainer had
still not run a high-Hz (**Мускули**) program, so the 7 Hz-vs-20 s-work question stayed open.
- Note: the unit **does** produce low Hz in the pause — the vendor's rest frequency goes down to 5–7 Hz
  (`frecuenciaResting: 5–100`). So low Hz per se is not impossible; the suspect is the **20 s work phase** (or the
  low-Hz + long-work combination), which the vendor never uses.
- Fix (1.47): stop depending on the trainer. On the first link the app runs a **zero-current self-test** of four
  shapes — `80/4`, `80/20`, `7/4`, `7/20` — with the vendor's exact double-arm recipe and the rest char held constant,
  and reports which ran. The 2×2 names the cause (work length, frequency, or the combination) without anyone picking a
  program. See `docs/xems-wiems-app.md` "v1.47" and `SelfTest.java`. Awaiting report #64 with the result.

## Sequences seen
Connect: MTU → read 2A25, 2A24 → CCCD on 2A19, 0x0031, 0x0035 → read 0x0039, 0x003d, 0x0043 (`00`) → CCCD 0x0043
→ read 0x004d → write 0x0043 `00`.

Start (every time):
```
W 004a  29 54 04 08 00 00 7e 05 02 08     program block, byte 8 = 02
W 0025  05 64 00 00 00 00 00 00 a5 c4     header
W 001c  7f 7f 6d 49 7f 7f 64 52 7f 52     per-channel caps
W 002e  00 × 10                           all channels 0
W 0043  25                                start
… ~4 s later (0043 notifies 01):
W 002e  00 × 10
W 004a  29 54 04 08 00 00 7e 05 00 0a     same block, byte 8 = 00
W 002e  <channel strengths>               restore the levels
```
Turning a channel: one `W 002e` with all 10 values (≈ 0.3–1 s apart while the finger moves).
Stop: `W 0043 00` → read 0x0039 → unit notifies 0043 `00` ~1.5 s later.

Program changes in the capture (0x004a / 0x0025 PP / 0x001c byte 2):
`29 54 04 08 00 00 7e 05` / 5 / 6d → `29 59 …` / 6 / 6d → `29 5c 04 08 00 01 7e 05` / 7 / 76.
Byte 1 = Hz 84 → 89 → 92 (log "fr"); rest Hz 5 → 6 → 7; program 7 adds ramp-down 1.

## Still open
- Units of Dur (41), dec (1406) and of the widths in 0x001c; pulse-width range.
- Bit 7 in 0x002e (the app's log of the same write has no such bit).
- Watchdog: does the unit stop by itself when the tablet goes silent (the app writes 0x002e at least every few s)?
- Minutes quota: **yes, the unit refuses** — `25` → run notifies `02`, never runs (73160 used of 73200, Dur 41; WiEMS app 1.25 retries with a smaller Dur). How the vendor app renews the quota (`7764a25c` / `77645cb2`, write-only?) — not captured.
Next capture, same way: change only the **pulse width** (2–3 values), then only **session length**, then leave a
session running 2 min untouched; name the channels on screen. Then the probe on the tablet.

## Wiems Easy (com.wiemspro.wiemsProEasy 2.0.1)
.NET MAUI app (log: `Microsoft_Maui_Controls_Handlers…`) → a decrypted bundle has .NET assemblies: type / method
names and string literals readable with ILSpy even when IL is stripped. Its own log lines are `<private>`.

## Seen on the unit (XEMS WiEMS app trace, 2026-10-16)
- Run control `0x0043` notifies **`86`** right after a strength write that trips the unit's protection, then `00`
  ~30 ms later: the unit stops; the same strengths after a new start trip it again. **Not a channel number**: seen
  after raising ch 6 (bytes 9 / 12, others 5) and ch 7 (byte 2, others 1) — each time with no suit on and one
  channel set apart from the others; equal channels at bytes 1–5 never tripped. Likely the set-vs-measured current
  check (the vendor's "Curr_comp").
- Status `b1f5a058` while running: per-channel readings that grow with the set level (no suit: byte 1 → ~2,
  byte 4 → ~4–5; the vendor's capture with a suit: 0–1 at bytes 9–18) — the unit's output measurement.
- Status `b1f5a058`: at each work start `00…00 a5 00…` then 20 values (1 / 2 on this unit); idle
  `00 00 00 00 0N 00 … c5 5c` (byte 4 changed 00 → 01 → 04 after the trips).

## The strengths write carries a check (decoded 2026-10-16) — the cause of "86"
`0x002e` = 10 channel bytes, value in bits 0–6, **bit 7 of channels 3..7 = the 5 bits of the XOR of the ten
values** (ch 3 = bit 4 … ch 7 = bit 0). Every vendor write in the capture fits (`09 00 00 00 80 00 00 80 00 00`:
XOR 9 = 01001 → ch 4, ch 7; `12 0f 0f 8f 0f 0f 0f 8f 0c 00`: 0x11 → ch 3, ch 7; equal channels XOR to 0 → no bits).
A write without the bits whose XOR is not 0 makes the unit stop with `86`, `00` — any channel set apart from the
others; all channels equal always passed. That is the vendor's log "Curr_comp: Calculada / Recibida". Scale: see
"From the vendor's code" below — the check is really 8 bits and the top is 125.

## From the vendor's code (NooFit Pro = Wiems Easy for Android, `com.wiemspro.wiemsProEasy`, 2026-11-09)
The Play listing "NooFit Pro" is the same package as Wiems Easy on iOS. .NET MAUI: the IL is in
`lib/arm64-v8a/libassemblies.arm64-v8a.blob.so` (XABA store, each assembly `XALZ` + LZ4), read with dnfile + dncil.
Class `WiemsProEasy.Models.Aux.DispositivoConectado` names every UUID (`uuidEnvioCorrientes` = 966e06c6,
`uuidAnchuras` = 7764e556 …). Facts (only these go into our code — no vendor code in the repo):
- **Strength = the screen's number, 0..125, step 1.** `ClientsTrainingModel.Mas` raises a channel while it is
  < 125; `ParseCanal2Envio` rounds the channel value (moved to its lead by the suit's map); `ConfigRealCurrents`
  sends `value × percent / 100` with percent 100 in training (other percents: mute / set-up returns). Our 100 % =
  125 (`WiProto.UNIT_MAX`; 20 and 31 before were guesses).
- **Check bits** (`getCurrentsCoded`): XOR of the ten bytes, bit 7 − i of it into bit 7 of byte i, i = 0..7 (byte 0
  = bit 7 … byte 7 = bit 0) — 8 bits, so every value up to 125 is covered (for values ≤ 31 the same bytes as the
  5-bit reading from the capture).
- **Width byte** (`getAnchuraCoded`): bits 0–2 = positive half-wave (100 µs → 1, 150 → 2 … 350 → 6, ≥ 400 → 7),
  3–5 = negative (same codes), 6–7 = the gap (0 → 0, 50 µs → 1, ≥ 100 → 2). Capture 1 `7f 7f 6d 49 7f 7f 64 52 7f 52`
  = 400 400 300 100 400 400 250 150 400 150 µs, gap 50. Widths come per channel from the program
  (`sessionProgramChanels`); the vendor's default `ChannelModel` per channel 1..10: 400 300 250 100 250 300 250 150
  350 150. So a width belongs to a muscle: an XEMS suit on the unit's leads must move it with the muscle
  (`WiProto.widths(muscleOf)`, app 1.20, 1.1.508-ai, mod v32) — before, Седалище on an XEMS suit got 100 µs. The earlier "86 = channel" / "no load" readings are wrong.
