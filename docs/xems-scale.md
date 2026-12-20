# Body-composition scale (Lepulse Lescale P1) — direct BLE, no Fitdays

Audit (1.1.301-ai, owner-facing, Bulgarian): `docs/xems-scale-audit.md`.
Status: implemented in 1.1.285-ai (`wearable/scale/`), tested offline only — **not yet on the real P1**.
The tablet reads the scale itself, stores the measurement per client on the tablet and (1.1.294-ai,
`ScaleUploader` → `POST /v1/measures` → D1 `body_measures`) on the server under `(license_id, cid)`; the client's
card shows a "Тяло" block from `GET /v1/history/<cardId>` → `body` (see `xems-client-sync.md`) and a fresh measurement replaces the
Deurenberg body-fat estimate in `AutoEngine.fatPct()` (and the record's weight in `AiProfile`).

**Owner's unit = FG2001ULB (1.1.488-ai).** The label of the owner's P1: model FI2001ULB, FCC 2AP3Q-FG2001ULB
(Welland) — not the FG2305ULB that generation A was written from, and it did not connect. Like the Renpho
MorphoScan R-MSC01 and the Lescale F4P (openScale `RunstarR6Handler`, PR #1563) it most likely has FFB4 / FFB5
next to FFB1–3 but speaks the **20-byte B frames**, so FFB4 alone no longer decides: while nothing is heard, a
notification that is a valid B frame and not an A frame (`ScaleProtocol.looksLikeB`) switches the link A → B
(log `gen A -> B by the first frame`). Also: the B trailer's top 3 bits are flags (0x20 = lb), only the low 5 are
the check; live state 04 = locked; FFB0 is also found in 128-bit lists and service data; names Runstar / Starfit /
FG20… / FI20…; the first 200 frames of every ICOMON connection are logged (`rx FFB2 …`). **Next:** one weigh-in →
`scale` log, to confirm the A3 layout of this model.

**A far scale blocked the client's (1.1.492-ai, owner's log).** Saved F8 never heard, while a Senssun XS advert
at −84 dBm (54:3A:D6:…) was grabbed again and again: each connect hung ~30 s (status 133) with the scan stopped, so
the F8's short wake window was missed. Now: the saved scale always wins; with one saved, another scale is taken only
at ≥ −70 dBm (someone on it); a connect with no link in 10 s is dropped; a device that gave no link is skipped 2 min
(`skip MAC …`); the saved scale silent after 10 s → "Кантарът мълчи — стъпете на него… затворете Fitdays".

**Name "F8" (1.1.491-ai).** Fitdays → device sharing shows the owner's P1 as **"F8"**, MAC 80:F4:16:5C:3D:D8 — none
of the scale-like names; `looksLikeScale` now takes the iComon short model names `f\d{1,2}[a-z]{0,2}` (F8, F4P).
The "no scale record" log: `WearableBleDiagLog` wrote its file only after the band had opened it — the scale page
and link now `init` it themselves, and the share falls back to the in-memory ring.

**Still not found on the owner's tablet (1.1.490-ai).** The app targets API 30, so Android returns BLE scan
results only with the location permission **and** the location switch on — a tablet whose suits connect by saved
MAC can have it off and the scan hears nothing. `ScaleLink` now checks it every 2 s (`NO_LOCATION` state → stage
"Включете местоположението", footer button asks for the permission / opens the switch). After 10 s with nothing
found (and nothing measured on the page) the footer offers **"Не го намира? Избери кантара"**: every device heard,
strongest first (★ = FFB0 in the advert), one tap saves its MAC as the scale (a saved MAC that speaks no known
protocol is captured as gen X). Log: `start: saved … location …`, `seen MAC rssi "name" FFB0 adv …` per device,
`not found in 10 s: N adverts, M devices near`, `picked MAC`.

**Faster after the advert (1.1.578-ai).** The first advert already decides (saved MAC / FFB0 / scale-like name → connect
at once, scan stopped). Now after `CONNECTED` the link asks `CONNECTION_PRIORITY_HIGH` (short interval: discovery,
CCCDs and the handshake in milliseconds, not seconds) and a missed gen-A hello is covered after 0.5 s (was 1.5 s).
History check: gen A (FG2305ULB, name Lescale / Lepulse / FFB0) is the original P1 path (1.1.285); the owner's unit
FG2001ULB "F8" (1.1.488–492) speaks the B frames. iComon's own SDK (`ScaleIcomon`, 1.1.493) is only on branch
`ccr-7db337c1-8suskq`, **not merged**.

## Code (`branding/java/src/com/isaigu/gymapp/wearable/scale/`, compile:wearable)
| Class | What |
|---|---|
| `ScaleProtocol` | Pure: frames, handshake and decode of both generations; `Reading` (weight, scale fat %, Z20/Z100 by segment 0 trunk · 1 LA · 2 RA · 3 LL · 4 RL) |
| `ScaleBody` | Pure: WLA25 (float32 + half-up rounding as the vendor binary) → fat, muscle, water, visceral, BMR, body age, 5 segments; `withFat` = the same chain from another fat % |
| `ScaleModel` | Pure (1.1.295-ai): **the numbers we show** — sex-aware fat (Sun 2003 + the scale's own / WLA25), skeletal muscle (Janssen 2000), Kalman smoothing of lean between weigh-ins, rebuild of older history from raw impedances (see "XEMS model") |
| `ScaleDetail` | Pure (1.1.295-ai): all values with a status word (`rows`), the analysis tiles with their 5-sector norms and texts (`metrics`), 5 zones fat / muscle (kg, % of standard), weight control to the client's own healthy weight |
| `ScaleSession` | Pure (1.1.301-ai): one measurement = **one standing**; every new sweep while the client stays is merged, a repeated sweep (same impedances) is ignored, contact quality per sweep; nobody is asked to step off (see "Measuring") |
| `ScaleStage` | The measuring stage (1.1.301-ai): figure + drawn scan (`ScanFx`, time-driven) / scan film, 5 steps (step on · link · weight · analysis · done), instruction, live weight settling, scan ring, sweep count and contact chips (see "Measuring") |
| `ScaleSources` | "Научна основа" (1.1.298-ai): every source of the module with its tier (study · standard · maker · XEMS), what we take, who was measured, DOI (tap → the paper); data also in the shared HTML |
| `ScaleAnalysis` | The "Анализ" sheet (1.1.296-ai): composition bar · zone figure · way to healthy weight | 13 tiles | focus with norm, meaning and history |
| `ScaleLefu` | Pure (1.1.618-ai): Lefu Torre (Webber PS577 / CF577): commands, FFF3 frames, the impedance de-obfuscation (see "Lefu / Unique Health") |
| `ScaleSenssun` | Pure (1.1.306–307-ai): Senssun / MovingLife (Klausberg KB-7853): XS protocol v1 / v11–v15 (advert id, frames, segment impedances, ack, time) and the classic `FF A5` (see "Senssun / MovingLife") |
| `ScaleLink` | Android BLE for as long as the page is open: scan (saved MAC / FFB0 in advert / scale-like name), connect, CCCDs, one-op-at-a-time queue, gen A handshake or gen B 0.4 s heartbeat + acks; every result delivered, the link **stays** while the client stands; the scale's own disconnect (sleep) → scan again (1.1.301-ai) |
| `ScaleStore` | prefs `xems_scale`: `m<userId>` JSON array (raw impedances kept), `mac`, `h<userId>` height fallback; `freshFatPct/freshWeight` (60 days); `save` (through `ScaleModel`), `upgrade` (older model / other sex·age·height → rebuilt), `delete` (+ server), `unlike` (weight jump → "is this X?") |
| `ScaleInsight` | Pure: readiness (ρ = Z100/Z20 per segment and legs' Z20 vs the client's own baseline), segments as % of WLA25 normal, fat per suit channel, L/R asymmetry |
| `ScaleViews` | Drawn: `Body` (project figures painted by segment, tap = select), `Radar` (5 segments vs normal, ghost = last), `Gauge` (readiness), `Trend`, `Reach` (current's reach per channel) |
| `ScaleScreen` | Full-screen page from the client row (purple scale icon): body · today · trend & EMS (see "Result page") |

## Senssun / MovingLife scales — Klausberg KB-7853 (1.1.306–307-ai, `ScaleSenssun`)
Owner's second scale: Klausberg KB-7853 (8 electrodes, handles, MovingLife app = Senssun's app). Goal: **the same
tissue analysis as the P1**. Source: MovingLife 5.13.0 APK decompiled (jadx + Ghidra on `libprotocol.so` /
`libBodyFatScaleAlg.so`, 1.1.307-ai); the older "Senssun Fat" `FF A5` protocol from openScale stays as a fallback.

**Found** by the advert: manufacturer data = vendor (2) · protocol version (1) · model (2) · **its own MAC** (6)
(`xsAdvert`; the MAC makes it the scale's own claim, no name needed), or by name / saved MAC. 8-electrode models
(SDK model table, product type 4): 0309 0319 0320 0323 0324 0327 0333 0335–0338. GATT FFF0 / notify FFF1 / write FFF2.

**Protocol by version** (the advert's byte; SDK `parseBodyFatProtocol`):
| Version | Frames | Result | Done |
|---|---|---|---|
| < 0x11 (v1) | `10 00 00 C5 len 00 func …` sum 4…n−2 | 0x8C: TLV `id len data` from 10; id 5 = kg×10 + ten u32 | parse |
| 0x11, other ≥ 0x11 (v11); 0x12–0x15 (v12 = same parse) | `33 CC len sn 00 func …` sum 2…n−2, split over notifications | 0x81: kg×100 @10, flags @17 (bit 7 history end; 0x10 hands, 0x20 feet, 0x08 nothing), Unix time @18, TLV `len id data` from 22: id 4 = ten u32, id 5 = u16 alg + ten u32 | parse, ack, time sync |
| 0x30 | AES-CBC with a per-connection key (SHA-256 of a random + MAC handshake) | — | logged only |
Ten u32 = right hand, left hand, trunk, right foot, left foot at 20 kHz, then at 100 kHz. One u32 `b0 b1 b2 b3`
→ Ω×10 = `(b2b3 << 16) | b0b1` (SDK `deImpedance`). Live 0x80 (v11: kg×100 @8, stable bit 7 @15). Byte 7 = 1 →
ack `33 CC 0B sn 00 FF func scaleSn sum`. Time `33 CC 0F sn 00 10 01 tzMin(2) unix(4) sum` on connect. A result
stamped > 10 min from now (clock set) = a stored weigh-in → skipped. Contact error → weight only.

**The person first (1.1.308-ai — owner: "only weight").** The SDK's 8-electrode workflow is sync time → **set
user** → wait for data; without a user the scale weighs only (`onlyWeight`). `ScaleSenssun.hello` sends time and the
client (pin 1, sex 1 man / 0 woman, height, age, activity 3, unit kg) in the exact bytes of the SDK's own
generators — `libprotocol.so` run in an emulator (unicorn), `ScaleSim.xsCommands` compares byte for byte:
v11 17 B · v12 26 B (+ time, type, encode = 0) · v13/v14/v15 33 B (+ encode100k, empty nickname TLV `03 01 00`) ·
v1 19 B (`10 00 00 C5 13 03 01 00 01 pin sex h age act unit−1 kg×10 sum`) · v2 time `10 00 00 C5 0E 03 0A tz unix`.
Version from the advert (MAC forward or backwards); not advertised → the first frame's family decides and every
variant of it is sent (the scale ignores the others). The native parsers (`parseBLE_v1/v11/v12`) were run on the sim's
frames too: same weight and impedances as `parseXs`; every vendor algorithm decodes impedances with `deImpedance`.
**Log for a new model:** long press on the scale page's state line (or the measuring chip) → share the `scale` log.

**One frequency (owner: the KB-7853 measures at one).** The protocol has room for both; a single-frequency scale
leaves the 100 kHz words at 0 → its values are taken as **50 kHz** [D — check on the first real weigh-in against
MovingLife]. `ScaleModel.single`: per segment z20 = z50 / (1 + (ρ − 1)·AT50), z100 = ρ·z20 with the typical
ρ = Z100/Z20 (`RHO`: trunk 0.91, limbs 0.88, from P1 readings), so `r50` = the measured value exactly and every
algorithm runs unchanged (WLA25 segments, Janssen, Kalman, physical age, EMS links). What changes:
- **Fat %** = Sun 2003 only (+ the scale's own if sent) — Sun is a 50 kHz equation (NHANES III, single-frequency
  BIA), the right one for this scale; WLA25's fat regression needs real 100 kHz values.
- **Readiness**: no swelling verdict from ρ (it is not measured); legs' Z (dry) still works; baselines only from
  the same kind of scale (`f1`), a P1 history is never a KB baseline and the other way round.
- Stored `"f1": 1` (+ shared HTML raw readings). Lost vs the P1: ECW / ICW split, ρ-based recovery.
Sim (owner's P1 vector at 50 kHz): fat 17.0 / 17.0 %, muscle 63.1 / 63.1 kg, water 60.9 / 60.9 %, segments ±5 %.
Tests: `scripts/scale-sim` `xs()` (frames built from the SDK layout — no real KB-7853 capture yet), `senssun()`.
**Real KB-7853 capture (1.1.328-ai, owner's log).** Protocol **v1** (`10 00 00 C5`), FFF1 notify: live `03 80` frames
(kg×10 @7, lb×10 @9, byte 12 `B0` → `BA` = stable), then `03 81` (short, "measured") and the result `03 8C`, 61 B in
three notifications + the checksum `*` alone (sum of bytes 4…n−2 = 0x2A). Result TLV at 10: `05 2C` · kg×10 (0x0341 =
83.3) · word `40 00` · **ten big-endian IEEE-754 floats in 0.1 Ω** · 4 zero bytes. The older integer layout was wrong
for this model → weight only. Real values: 20 kHz RH 270.5, LH 227.2, trunk 21.9, RF 220.8, LF 226.5 Ω; second five
241.6 / 186.4 / 20.1 / 189.1 / 196.9 Ω (Z_hi/Z_lo 0.82–0.91, as on the P1) → **two frequencies**, so the full
WLA25 analysis runs (not the single-frequency path). `floatOhms` is tried first, the integer layout stays as fallback.
Test: `ScaleSim` "XS v1 real capture". **Still to confirm:** which pair is 20 / 100 kHz against MovingLife.
**Next:** one weigh-in on the KB-7853 → diag log (`scale` tag: version, model, every frame) → confirm the
frequency, the impedance scale and the numbers against MovingLife.

## Lefu / Unique Health — Webber PS577 "Liora" (1.1.618-ai, `ScaleLefu`)
Owner's third scale: **Webber PS577 Liora** (MAC CF:EA:06:12:41:01), app **Unique Health** (`com.lefu.xin`,
Shenzhen Unique Scales = Lefu). PS577 = Lefu's **CF577** under another name: 8 electrodes (handles), two
frequencies (20 / 100 kHz), protocol **Torre**. Source: Lefu's public SDK — `LefuHengqi/BluetoothKit-AndroidDemo` +
Maven `raw.githubusercontent.com/LefuHengqi/PPBaseKit-Android` (`ppbluetoothkit` / `ppcalculatekit` 4.6.30,
`ppbasiccalculatekit` 1.1.1 with the native `libbh*BodyComposition.so`), decompiled (CFR, objdump). The demo's
device table `lefu.config` (AES-ECB, key = md5(appKey + appSecret)[10:26], both in the demo) lists 346 models, 123
of them 8-electrode: Torre 57 (CF577*, CF586, CF610, CF636*, CF658, Mijia S400, TM-420 …), Borre 28, V4 27, Dorre 5.
Only **Torre** is implemented; the scale is matched by its advertised name (`ScaleLefu.looksLike`), the pick list
or the saved MAC, then by GATT.

**GATT / commands.** FFF0: FFF1 commands (write + notify), FFF2 bulk (users, history, Wi-Fi), FFF3 measurement.
Plain bytes, no framing or checksum. After CCCDs the link asks MTU 247 (as the SDK), then sends time
`04 06 unix(LE32, + the sub-hour part of the zone) tz(bit 7 west | hours) 01` and start `24 00`; keep-alive `10 00`
every 10 s. No auth on CF577 (`needAuth` absent). Not sent yet: the user (`syncUserInfo` ≈ 1 KB over FFF2 incl. an
800-byte bitmap of the name for the display) — the impedances come raw anyway; if the first real log shows the
scale waiting for a user, that is the next step.

**FFF3 frames** (`ScaleLefu.Reader`): `11` weight — state `s` @2 (bits 2–3: live / settled / over / off; 4–5
impedance measuring / done / failed; 6–7 heart rate, bpm @7), `s2` @3 (bit 7 complete, bit 6 power off), kg×100
LE @4. `02` impedances: byte 3 = 1 / 2 → 4-electrode; else mask @2 and (20 kHz, 100 kHz) u32 LE pairs from 4 —
0x01 RA @4, 0x02 LA @12, 0x04 trunk @4, 0x08 RL @12, 0x10 LL @4. `16` = a segment failed (mask @4).
**Impedances are obfuscated, not encrypted:** `Bh25DecodeImpedance` (x86_64 lib, 30 instructions) = no key:
`a = n3n1, b = n5, c = n6n4n2n0 (nibbles) → Ω×10 = ((c − a·b) ^ a) & 0xFFFF`. The demo's vectors decode to
arms 295–423 Ω, legs 219–336 Ω, trunk 1–23 Ω, Z100/Z20 0.88–0.92 — the P1's body, so the reading goes through
`ScaleModel` / WLA25 / readiness / channel fat unchanged. Test: `ScaleSim.lefu()` (decode of the vendor vectors,
round trip with the vendor's encoder, time command, a whole weigh-in, a failed segment → weight only).

**Their algorithm (assessment).** `PPCalculateKit` → `CalculateHelper8` → BestHealth's native `BhBody270`
("270" = the InBody 270 sheet: same outputs, down to InBody's Korean exercise list — gateball, oriental fencing,
taekwondo). Inputs: sex, age, height, weight, the ten impedances (+ optional last ten for smoothing,
`CalculateHelper8Smooth`). Outputs: fat / water / protein / mineral / bone / cell mass / ICW / ECW / FFM / muscle /
skeletal muscle / subcutaneous fat, the 5 segments' fat and muscle (kg, %, level), 6 balance levels (arms, legs,
arm–leg for muscle and fat), visceral level, BMI, obesity, BMR, DCI (the screenshot's "Recommended calorie
intake"), body age, body type, body score, SMI, **WHR (estimated from Z, not measured)**, ideal / target weight and
the three control values, kcal for 18 activities; every value with its normal range. Closed: the JNI checks a
`secret` bound to the app's package (Lefu issues it by e-mail), so it cannot ship in XEMS. It measures nothing the
P1 does not: the same ten impedances are the whole input. What XEMS already has: WLA25 + Sun 2003 fat, Janssen
skeletal muscle, segments, ECW/ICW, visceral, BMR, body age, Kalman smoothing, readiness from ρ, fat per suit channel.
What it has that we do not show: balance levels, protein / mineral / cell mass, body score, the control targets as
three numbers, kcal per sport. Running it offline with a faked package was refused in the session (policy), so the
numeric comparison is done the clean way: **one weigh-in → our page and Unique Health's report of the same
standing** (the `scale` log keeps the raw impedances) → calibrate where they differ.
**Next:** a weigh-in on the PS577 with the tablet (Unique Health closed) → `scale` log (`rx L …`, `L result …`).

### BH270 read statically — what was taken, what was left (1.1.619-ai)
The bh2 lib (x86_64, Ghidra, constants from the binary) gives the whole model, no execution needed:
- **Calibration** `z_trim_leFu_CF577` (product 1): 5 segments → 6 hand/foot paths (`Impedance5To6`), × 12 factors
  0.90–0.94 (20 kHz paths 0–5, 100 kHz 6–11), back (`Impedance6To5`). Taken: `ScaleLefu.trim`. The PS577 may be
  product 5 (`CF577_2`, bh5) — its factors differ by ≤ 2 % per path; not verified.
- **Core** = one TBW regression (no sex, no age): trunk re-weighted `0.4·Zt + 48 + 0.006·ΣZarms + 0.012·ΣZlegs`
  (0.1 Ω), then `542.736 − 6.152·H + 0.246·W10 + H²·(−3350/Zt20 + 8560/Zt100 − 35040/ΣA20 − 822210/ΣL20 +
  266460/ΣA100 + 807250/ΣL100 + 201.221) − 0.445·BMI10`, clamp 25–72.5 % W; FFM = TBW/0.733 (≤ 0.97 W).
  Taken: `ScaleLefu.tbw` / `fatPct`, float in the vendor's order (matches a separate float32 port to 0.1 kg).
  **Use:** for `lf` readings `ScaleModel.fatPct` = mean(Sun 2003, BH270) for both sexes — BH270 replaces WLA25
  (iComon's equation for the P1 electrodes). Kalman, Janssen, the WLA25 chain from the smoothed fat stay.
- **Everything else is a fixed fraction**, so left: ICW = 0.631·TBW − 1.33, ECW = 0.369·TBW + 1.33 (no ρ —
  our readiness from ρ carries real information, theirs none); protein 0.275·TBW − 1.36; mineral = W − TBW − fat −
  protein; bone 0.812·mineral − 0.24; cell mass 0.905·TBW; SMM linear in FFM; BMR Katch–McArdle (same as ours);
  visceral = linear in Zt, PBF, W; WHR = 1.129 + 0.206·BMI10 + 0.158·Zt100 (a guess from BMI, not shown);
  segment fat = linear in total fat split L/R by Z100 (ours is per segment).
- **Added to our page** (the parameters that carry information): limb muscle index (ALMI, kg/m², EWGSOP2
  sarcopenia cut-off 7.0 / 5.5, tile `almi` under "Мускулатура"), heart rate through the PS577's handles
  (frame 11 bits 6–7, stored `hr`, tile "Пулс на кантара"; standing, so **not** fed into physical age).
  Stored: `lf` = calibration product (1 / 5; 0 = not Lefu), `hr`.

### Lefu without disturbing the other scales (1.1.620-ai)
- **Calibration from the advert**, as Lefu's `DeviceFilterHelper` (Torre): the manufacturer data's last byte, bits
  4–3: `00` → product 1 (`z_trim_leFu_CF577`, calcType 4 → `CalculateHelper8_172` → bh2), `01` → product 5
  (`CF577_2`, calcType 12 → `CalculateHelper8` → bh5). bh5 was decompiled too: the same equation and the same
  trim tables, so only the table differs. `ScaleLefu.variant` → `ScaleLink.lefuVariant` by MAC → `Reader.product`;
  saved with the scale (`ScaleStore.setKind(…, 'L', product)`) for a reconnect without a fresh advert.
- **Gen L only on proof:** FFF0 with FFF1 + FFF2 + FFF3 **and** a Lefu model name (advert name when the GATT
  cache has none) or the saved scale already known as `L`. A generic "scale" name no longer decides; a Senssun
  name always stays Senssun. The XS advert check does not decide either: Lefu's advert carries the MAC at the
  same offset as Senssun's XS one, so a PS577 would otherwise look like an XS.
- **Generic names removed** from `ScaleLefu.looksLike` (SmartScale, Body Pro, Balance Pro, Bio Ultra, OnPoint, OMVI,
  NJ001, OA Grip): they pulled foreign devices into a connect attempt (the scan stops while it runs).
- **Saved Senssun without a name:** the saved MAC returned before the XS advert was read, so `xs` was empty — now
  read first; with `kind` saved the next connect takes the same branch.
- **Handshake (1.1.621-ai)** — owner: "it sees it, connects maybe, but does not get through"; the unit is a
  Webber med PS577, series 052026 (May 2026). Lefu's newer units ask for a BLE handshake: advert manufacturer data,
  last byte bit 5 (`DeviceFilterHelper.deviceAuthState`); a unit left without it ignores the app. Read from the SDK
  (obfuscated `g`, `G`, `a`, `f0`): key = MD5(MAC upper, no colons) hex → AES-128-CBC, PKCS7, IV sixteen ASCII "2",
  cipher text as hex of its Base64. On FFF2: app `C0` (random 15-char token) → unit `C1` (its token) → app `C2`
  ("mine_its") → unit `C3 01 00 01 00` = accepted. Packets: head, count, index, total bytes, ≤ 15 bytes, XOR.
  Order here (1.1.621, changed in 1.1.623 — see below): notifications → MTU 247 → handshake (when the advert asks or says nothing;
  6 s without an answer → go on) → time + start. `ScaleLefu.Auth`, tested against a simulated unit in scale-sim.
  Also a hand-picked unit without a model name is Lefu by its GATT properties (FFF1 and FFF2 write + notify, FFF3
  notify; Senssun's FFF1 is notify-only).
- **C0 lost its second packet (1.1.622-ai)** — the first real log with the handshake: C0 sent (2 packets), no C1, the
  unit hangs up ~4 s after connect, every time. Cause: `pump()` ran AUTH inline, the nested `pump()` started packet 1,
  and the outer loop then wrote packet 2 while the first was in flight (dropped) → half a C0. The loop now re-checks
  `busy` each round; a non-zero GATT op status is logged (`op status N`). **Next:** `L auth: the unit answered (C1)` /
  `accepted (C3)` in the log; if C1 still never comes, the key / packet format is what to check.
- **SDK order (1.1.623-ai)** — read from `ppbluetoothkit` 4.6.29 (`TorreDelegate$targetF2$1`): CCCDs F1 (+ a read of F1), F2,
  F3; then, when the unit needs auth, **C0 at once and the MTU only after C3** (`onAuthResult` → `requestMtu`); no auth →
  MTU first. Ours matches now (before: MTU, then C0). Not done, by the SDK's flow optional: the F1 read, the current user
  on the unit (`F2 050306 …` + user id, end `050107`, 8-electrode only) and `deviceBindStatus` (`1C0201..`). If after
  `accepted (C3)` the unit still sends no weight, the user step is next. **Guest / new client:** the scale page opens
  only from a client row (`ClientRow` / `ReportBridge`, keyed by `TrainUser.id`); a guest (`AutoSession.isGuest()`,
  `userId 0`) has no row, so no scale path from the training. **Since 1.1.677-ai: Потребители → "⚖ Гост"** (`GuestWeigh`,
  id −8): sex, age, height, goal → the scale page → on close "Анализът за клиента": the detailed page (`ScaleShare.page`)
  + the numbers (`ScaleUploader.item`) → `POST /v1/guest/report` → a QR (`QrCode`, own encoder) of `/g/<id>` (30 days),
  the page with "Създай безплатен профил" into the studio on XB-Studio (`studio.html?s=…&g=<id>`, data: `GET /v1/guest/<id>`).
  The weigh-in is wiped from the tablet when the sheet closes.
- **First working weigh-in (1.1.625-ai, owner's log 2026-12-02 20:47):** handshake `C1` → `C2` → `C3 01 00 01 00` accepted,
  then the unit streams FFF3 by itself after `24 00`. **The weight frame is type `01`** (`01 0d s s2 kg_lo kg_hi … hr@7`),
  not `11` — the reader ignored it, so no result. State bits as documented (s: `05` settled, `15` impedance measuring,
  `25` done, `65` / `a5` heart rate measuring / done, s2 `80` complete). Impedances `02 12 …` decode right (same values as
  the plain `03 0c 1f 01|03 …` frames, which are kept as a cross-check: right arm 250 Ω, trunk 12.6 Ω, legs ~225 Ω at
  20 kHz). Test: `ScaleSim.lefuReal()` with the real frames.
- **Weigh-in read back from the unit's memory (1.1.629-ai, owner's log 2026-12-03 01:34):** "it shows weight
  only though the scale measured everything". The unit measured (state `15` → `25`, then `05 01 01` = "a new record
  in the history") but sent **no impedance frame live**; and the evening before it sent the same ten impedances to
  the 0.1 Ω four times in 30 min (20:48–21:19) — the Unique Health weigh-in of 20:05 replayed, not a measurement.
  The unit files each weigh-in under the user it recognised (the one Unique Health made). Now, when "complete"
  arrives without all five segments, or with exactly the impedances last accepted from this unit (`lz<MAC>` in the
  scale prefs), `ScaleLink` reads the weigh-in back as Lefu's SDK does (`ScaleLefu.Pull`): users `05 02 05 00` →
  per user `02 03 07 40 00`, the 64-byte id, `02 01 08`, `02 01 09` → `00 seq …` batches → `02 .. 0A st` (answered
  `02 02 0A 00`); a record = time u32 · kg×100 · hr · kind 00 · ten encoded u32 (RA, LA, trunk, RL, LL × 20/100 kHz).
  Only the newest complete record within 15 min of now (UTC or local-as-UTC) and 1.5 kg of the live weight counts;
  none → weight only, said in the log (`L memory: … → none`). 15 s cap. Test: `ScaleSim.lefuMemory()`. If the log
  shows `0 user(s)`, the unit keeps guest weigh-ins without segments — then the next step is our own user on the
  unit (`syncUserInfo`).
- **Owner's verdict on 1.1.629 + speed (1.1.630-ai, 2026-12-03):** the missing impedances were the unit itself
  (Unique Health got none either; a restart fixed it). The memory read stays: it only runs when "complete" comes
  without segments or with a replay, so a normal weigh-in loses no time. **Speed:** every logged weigh-in idled
  exactly 26 s between "settled" (`05`) and "measuring" (`15`) — a fixed time-out, not the person. Lefu's SDK tells
  the unit who stands on it before measuring (`confirmCurrentUser`); now ours does too, as the guest (the SDK's
  `normalMemberId`, 64 zero bytes): `05 03 06 40 00` → `05 .. 06 00` → `00 00 id[64]` + `05 01 07` → `05 .. 07 st`,
  then `24 00`; no answer in 3 s → measuring as before. Log lines `L user: …`; the gap 05 → 15 in the next log
  tells whether the wait is gone.
- **Healthy weight (1.1.630-ai, owner: "+2.6 kg fat for me at 13.8 %"):** `ScaleDetail.control` aimed every body
  at the **middle** of the healthy fat range (16.5 % for a man of 40–59), so a lean, healthy body was told to gain
  fat. Now `fatAim`: inside the range the fat % stays as it is (gap 0 → "в норма"), below it only up to the lower
  edge, above it down to the middle as before. Test `ScaleSim.healthyAim()`.
- **Norms against THIS body, not a BMI-22 body (1.1.632-ai).** Owner (♂ 40, 175 cm, 82 kg, 14 % fat, visceral 3):
  "weight 122 % of a 67 kg standard" and "trunk fat 157 % — elevated". Both came from the vendors' reference body
  (BMI 22 weight, 15 % fat, trunk share ~43 %), which puts every muscular man over the norm.
  - `stdWeightOf` = own lean mass (≥ FFMI floor) / (1 − middle of Gallagher's healthy fat range); "Тегло спрямо
    стандарта" = weight / it, bands = Gallagher's fat edges in the same terms (`obesityEdges`), status = bar sector
    (no more red bar + "Норма"). BMI 22 kept in the sub-line; weight-only readings fall back to it.
  - `zones(m, male, age, h)`: zone fat against this body's healthy fat (superseded in 1.1.633, see below).
    Owner: trunk 83–105 %, weight 101 %.
- **Every value on one physiological logic (1.1.633-ai).** Owner: "fix the zone muscle norm; no strange cases for
  other ages and sexes — everything with medical logic". `ScaleSim.population()` runs 14 bodies (♂/♀, 22–80 y,
  average, athlete, runner, thin, obese, sarcopenic) scaled from a real PS577 weigh-in through the whole chain
  and checks the rules between the values: normal body fat ⇒ no zone fat high and weight vs standard not high;
  high fat ⇒ trunk and weight show it; normal lean ⇒ no zone muscle low; low lean ⇒ ≥ 3 zones low, none
  excellent; skeletal / protein / bone follow the muscle; water normal; every tile's bar = its status.
  - **Muscle** (whole body and zones): `ScaleInsight.leanStd` = young median FFMI (♂ 18.9 / ♀ 15.4, Schutz 2002)
    × h² + ¼ of the weight above that body at young mid fat (Webster 1984: excess weight ≈ ¾ fat, ¼ lean).
    `leanRatio` = FFM ÷ it; low under FFMI floor ÷ median (`musLowEdge` ≈ 90 %), excellent above its mirror
    (≈ 110 %). Judged against young adults at any age (EWGSOP2). Zones: (zone's share of the segments' muscle ÷
    the share the vendor's own segment standards give at the reference body) × leanRatio (`muscleOfNormal`);
    arms 10 points wider below. Was: FFMI alone ("excellent muscle" for a 115 kg obese man) and the vendors'
    BMI-22 regressions.
  - **Skeletal %, protein, bone** are fixed shares of the FFM (`ScaleBody.chain`: water 0.733, protein 0.2, bone
    0.067 × lean) — as % of the weight they only fall with fat ("low skeletal, low water" beside "excellent
    muscle"). Their status = the muscle's; their bars use `rel()` (the value placed at its % of the standard).
  - **Water**: judged as TBW / FFM (73 %, 70–76 % — Wang 1999), not % of the weight.
  - **Zone fat** (replaces the share × ratio of 1.1.632): the estimator gives each zone c·(body fat) + g(zone
    impedance) with c the same for both sexes (trunk .5525, arm .0812, leg .1354). So the zone's standard is what
    it holds at the body's healthy middle of fat, the band what it holds at Gallagher's edges — a zone is never
    high while the body's fat is normal (the scale cannot place fat finer). `Zone.fatShare` (vs the estimator's
    base split) still tells where the fat sits. DXA's female split (trunk 45 %) against an estimator that always
    puts ≈ 56 % in the trunk read every woman's trunk "high".
  - The fat layer / radar / card (`ofNormal(m, male, age, h)[1]`) now show the same zone fat %, not the local
    fat % against a fixed 15 / 25.
- **The log on the server (1.1.621-ai):** a scale page that closes after a link without a result (or any Lefu link)
  sends the scale's log to `POST /v1/devlog` (`ScaleLogSend`, kind `scale`) → D1 `device_log`, 14 days. Live after
  the server deploys (merge to main).
- **Unique Health's extra values, our way (1.1.626-ai)** — owner: "take every value the native app computes, add it
  to ours, judge their algorithm". `PPBodyFatModel` lists ~60 fields; BH270 has **one** measured quantity (TBW
  from the ten impedances) and fixed fractions for the rest (ECW 0.369·TBW, protein 0.275·TBW, cell mass 0.905·TBW,
  WHR from BMI…), so their extra numbers add no information on their own. Already ours: fat / water / protein /
  bone / muscle / skeletal / subcutaneous / visceral / BMR / body age / BMI / FFM / segments / control / ALMI (=
  their SMI) / heart rate / body type. Added (`ScaleDetail`, tiles + rows, every two-frequency scale, not only Lefu):
  **Извънклетъчна вода** `ecwPct` — ECW/TBW from the four limbs' ρ (Hanai: ∝ (Z100/Z20)^(2/3)), anchored 38 % at
  ρ 0.88 (`ScaleModel.RHO`), InBody normal 36–39 %; sub-line ECW / ICW kg and **cell mass** (ICW + protein, InBody's
  definition); one-frequency (`f1`) → none. **Мускулен баланс** — the worst of arms L/R, legs L/R, arms vs legs (%
  of their norms): < 5 balanced, 5–10 slight, > 10 uneven. **Дневни калории** — BMR × 1.55 (FAO/WHO PAL).
  **Степен на затлъстяване** — W / standard weight (BMI 22 / 21); over 110 % with normal fat = muscle, shown as
  normal, not red. **Оценка на тялото** — InBody's rule on our control values: 80 − kg fat over healthy − kg lean
  missing + kg lean over the floor (≤ 20). Not taken: WHR (BH270 guesses it from BMI and Zt — no waist is
  measured), kcal per sport (Korean list, MET × weight adds nothing to the page), mineral (in the composition bar),
  segment fat/muscle levels (our zones already). scale-sim: ECW rises with ρ, absent on one frequency, the athletic
  owner's 121 % is not an alarm.
- **Unique Health's sheet of the same standing** (owner, 02.12.2026 20:05, male 40, 175 cm, 81.85 kg): TBW 55 kg
  (67 % of weight), FFM 75.1, fat 11.1 % / 9.1 kg, protein 14.9, minerals 5.2, ECW 20.1 / ICW 34.9 (ECW/TBW 36.5 %),
  cell mass 49.5, SMM 43.6 kg (53 % of weight), BMR 1992, obesity 121 %, ideal 67.4, standard 88.3, weight / fat
  control +6.5 / +6.5, body age 43, score 103, kcal 2589, WHR 0.8. Read against their code:
  - **Fat is cosmetically raised:** `CalculateHelper8.filterFat` adds 3–8 points to any fat under 10 % (≥ 6 → +3,
    5–6 → +4 … < 1 → +8). Raw BH270 here = 1 − 75.1/81.85 = 8.2 % → shown 11.1 %; hence FFM + fat = 84.2 ≠ 81.85.
    It is also non-monotonic (raw 9.9 → 12.9 shown, raw 10.0 → 10.0). XEMS uses the raw BH270 (via TBW), never the
    filter.
  - **TBW 67 % of weight / SMM 53 %** sit at the edge of human data (Janssen's MRI men ≈ 30–45 % SMM); the one
    regression drives every value after it (BMR = Katch–McArdle 370 + 21.6·75.1 = 1992, exact; standard weight =
    FFM / 0.85 = 88.3, so "fat control +6.5 kg" advises gaining fat). Ours blends it with Sun 2003 for this reason.
  - **Body age 43** = `CalculateUtil.calcuteBodyAge(BMI, age)` — from BMI only, so the athletic owner reads older;
    ours is from muscle, fat and resting HR. **Score 103** is not capped; ours is 0–100. **kcal** = BMR × 1.3; ours
    × 1.55 (EMS clients train). **Obesity 121 % and ideal 67.4 kg** match ours exactly (`ScaleSim` checks).
  - The bh2 fixed fractions above (ICW 0.631·TBW − 1.33, protein 0.275·TBW − 1.36) do not reproduce bh5's sheet
    (34.9 / 14.9 vs 33.4 / 13.8): product 5's coefficients differ; only TBW is ported, so nothing of ours depends on them.
  - **Open:** the raw impedances of that standing from our `scale` log (`L result … z20 … z100`) → `ScaleLefu.tbw`
    must give 55.0 kg; that proves the BH270 port and the CF577_2 trim.
- **Owner's review of the page (1.1.627-ai)** on the real PS577 capture (81.85 kg, `ScaleSim.lefuReal`):
  - **Reading checked:** BH270 TBW from our decode = 55.1 kg vs Unique Health 55.0; limbs' ρ 0.87–0.89 (normal).
    The trunk reads ρ 0.49 (6.2 / 12.6 Ω) — the PS577's trunk path at 100 kHz is low, which is why BH270 rebuilds the
    trunk from the limbs; our ECW uses the limbs only, readiness compares the trunk to the client's own baseline.
  - **"Fat on the arms" was the colours, not the formula:** zone fat (WLA25) = trunk 6.4 kg 150 %, arms 0.4 kg
    65–68 %, legs 1.9 kg 113 % — the trunk carries the excess. But the status band was 80–160 % = standard and
    < 80 % = "low" (amber), so the fat figure painted the lean arms amber and the trunk teal. Now < 80 % = good
    (green), 80–120 standard, 120–160 elevated (orange), > 160 high (red); the zone bar edges the same.
  - **No "overweight / obesity" with normal fat:** BMI ≥ 25 with fat in or under its band = standard ("over 25 by
    muscle"); "Степен на затлъстяване" renamed **"Тегло спрямо стандарта"** (normal when fat is); the BMI bar's
    upper sectors "висок / много висок ИТМ" instead of "наднормено / затлъстяване".
  - **Intracellular water** tile (% of TBW, InBody 61–64 %, more is better; kg in the sub-line) and row.
- **Explanations per value (1.1.628-ai, `ScaleExplain`)** — owner: the ⓘ texts were general and poor; each value
  should say what ITS number means, why it may be so and what moves with it, for a wide audience. Tapping a tile
  (`ScaleAnalysis.focusMetric`) and the shared page (`ScaleShare`) now add blocks under the general line:
  **Вашата стойност** (the number in words, against the client's own norm), **Защо може да е така** (likely causes
  from the other values), **Свързано с** (what moves with it), **Какво помага**, **Промяна** (since the previous
  weigh-in; < 7 days and ≥ 0.5 kg of fat / muscle → "this is water").
  **Water** (total / ECW / ICW): the ECW share (≤ 36 hydrated muscular cells, 36–39 normal, 39–40 mild, > 40
  retention) + where it sits against the client's baseline (`ScaleInsight.readiness`: Δρ ≥ 1.2 % per segment, legs'
  Z20, weight): **legs only** → gravity (standing, sitting, heat; normal after 15:00), daily with visible ankle
  swelling → doctor; **one zone** → local load (soreness 1–3 days), knock, sprain, local inflammation; **≥ 3 zones**
  → salt / carbs, alcohol, little sleep, heat, cycle (women), a hard session 1–3 days ago, a starting infection;
  **dried** (Z20 up / weight −2 %) → drink, sweat, alcohol, coffee. Inflammation is named as a cause of a raised
  share but never diagnosed ("the scale only sees the water moved"); > 40 % on several morning weigh-ins without a
  reason, visible swelling or breathlessness → doctor. Fat: the zone that carries most against its norm (trunk
  over its share with normal total fat said as such). scale-sim: legs / whole body / one arm patterns, every value
  has a text in bg and en.
- No conflict with the suits (they advertise FFF0, but the scale takes a device only by name, FFB0, XS advert or the
  saved MAC) nor with MASTOGO (needs FFF4 / FFF5). The link lives only while the scale page is open.

## Test mode — hidden (1.1.634-ai, `ScaleTest`)
Owner: "a hidden test mode where I mark the situation". **Long press on the big weight** of the scale page → on /
off (prefs `xems_scale_test`, survives closing the page). While on:
- every standing goes to the **test log**, never to the client's history / upload / card weight (a deliberately
  disturbed reading would move the Kalman filter and the physiological limits). The status shows "🧪 Тест #N".
- a record = the standing (`s`), every sweep's raw weight + z20 / z100 (`sw`), the merged reading, device
  (`lefu5` / `icomon` / `single`), the scale's own fat %, our single-reading fat % (`fatRaw`), sex / age / height,
  and the situation marked at that moment (`tags`): `pose` 0 arms down / 1 raised · `toilet` 0 before / 1 urine /
  2 stool / 3 both · `clothes` 0 / 1 + `clothesKg` · `preWater` · `drinkMl` + `drinkMin` (minutes since the
  "изпих" tap) · `thirsty` · `emsMin` (since "EMS току-що свърши") · `coldHands` / `coldFeet` · `note`.
- "Изпрати" shares one file (header + one JSON per line) and posts it to `/v1/devlog` (kind "scale", text starts
  `[scale-test]`, ≤ 55 000 chars a post). Up to 400 records are kept.
- What it is for: per-condition shifts of the impedances (posture, water in the stomach vs absorbed, thirst,
  bladder / bowel, clothes = weight only, after EMS, cold skin) → protocol rules, "not comparable" flags and the
  state / trait split; repeated identical standings → the scale's precision and the least significant change.
  Skin temperature lowers impedance as it rises — cold hands / feet are marked until handle sensors exist.

## Guest with the scale (1.1.624-ai)
A guest (AI intake, no row: `AutoSession.isGuest()`) has a **⚖ Кантар** chip at the end of the sex / age / height /
weight line (`AiWizard.client`). It opens the scale page for a temporary client (`ai/AiGuestScale`: id −7, sex / age /
height from the intake). The weigh-in lives under that id **for this session only**: `ScaleUploader.schedule` skips ids
≤ 0 (nothing to the server), `ScaleScreen.cardWeight` writes no card, `ScaleStore.forget` wipes it when the intake
opens and when it closes. When the page closes (`ScaleScreen.open(a, u, after)`) the measurement goes into the intake's
input as for a client (`AutoSession.beginSetup`: weight, fat, channel fat, muscle, readiness) and the plan follows
(`AiTrain.changed`). Not tested on the tablet; app-sim could not run in the cloud session.

## EMS use (1.1.286-ai)
1. **Readiness → today's strength.** `ScaleInsight.readiness`: per segment Δρ = ρ / median(ρ of up to 8 earlier
   measurements ≥ 6 h before) − 1; arms weigh 0.7 (they get a fraction of the current). Worst ≥ 1.2 % → ×0.85,
   ≥ 2.5 % → ×0.7; legs' Z20 ≥ +5 % (drier) → ×0.85. Score = 100 − 22·(worst − 0.4) − 5·(dry − 2). [D] — validate
   on repeated measurements (day-to-day noise, the days after hard sessions). No baseline (first measurement) → no
   verdict. Used when the measurement is ≤ 12 h old: `AutoPlanner` (phiMax ×, note) (the manual mode no longer, 1.1.323)
   (the stronger of rest-days and scale wins, never both).
2. **Fat per suit channel → reach.** `ScaleInsight.channelFat`: whole-body fat % × (segment fat share / body
   share); channels → trunk / arms / legs (glutes half trunk, half legs). `AutoEngine.reach(k)` uses it instead of
   the one whole-body value.

## Where the scale's data goes — every algorithm that uses the body (1.1.292-ai)
A fresh measurement (≤ 60 days; readiness ≤ 12 h) reaches the engines through `AiProfile` → `AutoModel.Input` (Auto,
`AutoSession`) and `AiModel.SessionInput` (Smart Session, `AiProfile.applyTo`):

| Data | Algorithm | Effect |
|---|---|---|
| fat % (+ per channel) | `AutoEngine.fatPct / reach(k)` | current's reach per channel (fat insulates) — load, dose, total-load board |
| skeletal muscle kg | `AiEnergy.muscleScale` → `evokedVo2`; `AutoEngine.vo2Ref` | O₂ / kcal of the evoked contractions (was 31 / 38 % of weight) |
| muscle per channel (`ScaleInsight.channelMuscle`, mean 1) | `AiEnergy.evokedVo2`, `AutoEngine.zoneMass / metaDemand` | each channel's muscle mass: whole-body load, oxygen share, kcal |
| lean mass kg | `AiEnergy.restingVo2(…, lean)` (Katch–McArdle) | resting burn from muscle, not weight — kcal, intensity, HR-free load |
| readiness (×1 / 0.85 / 0.7) | `AutoPlanner`, `AiPlanner` (active), ⚙ advice | **+1 / +2 s pause** in tetanic work, no 2nd impulse (1.1.458: never the strength) |
| muscle low (FFMI) | `AutoPlanner`, ⚙ advice | +1 s pause, advised Мускули 70 Hz (1.1.458; the BMI < 18.5 −10 % proxy only without a weigh-in) |
| obese by FMI | `AutoPlanner.goalSlimBmi` (replaces BMI ≥ 30) | the fat-loss HR corridor's upper edge −5 % only for real fat, not muscle |
| weakest zone < 90 % | report / card only | shown; no longer +5 % on its channels (1.1.458: channel strength is by feel) |
| water low | inside readiness (legs' Z20) | +1 s pause + "drink" |
| fat % (vs sex) | ⚙ advice (`ai/PulseAdvice`) | depth: ≥ 25 % men / 33 % women → 400 µs (Масаж 200), ≤ 12 / 20 % → 300 µs |

Not changed on purpose: **HR max / HR zones / HrGuard** stay on the passport age (cardiovascular, not body
composition); **VO₂max** stays on fitness + age; the **strength actually sent** is never raised automatically from the
reach (skin tolerance limits it — Auto's model knows less reaches the muscle, the trainer decides).

**Sharing** (summary sheet): `ScaleShare.image` (the sheet as PNG) and `ScaleShare.html` (one self-contained page
for a phone, light/dark, figure + norm bars + change + recommendations), through the report's FileProvider path.

### Readiness and focus, second pass (1.1.311-ai)
- **Same time of day:** the baseline is taken from weigh-ins within ±3 h of the current clock time (standing all day
  moves fluid into the legs — an evening weigh-in against morning ones read as "swollen legs"). Without two such,
  every earlier weigh-in counts and the thresholds are ×1.5 (`sameTime` false, the gauge says so).
- **Weight lost:** ≥ 2 % under the last week's median weight → water lost → ×0.85 + "drink" (ACSM 2007 fluid
  replacement: ≥ 2 % body-mass loss impairs performance). Works on any scale, including the one-frequency KB-7853.
- **One frequency:** drier legs' |Z| alone no longer cuts strength (feet skin, sweat, temperature move it too) — shown only.
- **Trunk focus** only under 85 % of normal (limbs 90 %): segmental BIA reads the trunk least surely.
- **AutoPlanner:** "< 72 h since the last active" (−20 %) and the scale's readiness no longer multiply — the stronger
  applies (as `NextPlan.recommend`); ×0.85 alone and −20 % alone were stacking to −32 % for one cause.
- **Open (owner's decision):** pulse width by channel fat (≥ 30 % on a channel → 350–400 µs reaches deeper at a
  tolerable current), never automatic: a wider pulse is felt stronger at the same setting, so it would be a hint at the
  strength step, not a change.

### Client card — "Тяло" (1.1.310-ai)
- **Tablet report rail** (`session-report.html` `renderBody`, `ReportBridge.body()`): latest weigh-in (date, body type,
  body age, weight ± last, fat / muscle mass / water / visceral with their norm sector, muscle per zone as % of normal),
  change since the first weigh-in **with the trainings in between**, and **"В тренировката"** — what the scale changes in
  the training right now, the same values `AiProfile` hands Auto / Smart Session (readiness today and its strength
  cut, focus zone +5 %, low muscle −10 % ceiling, fat per channel → reach; > 60 days → "weigh again"). "Отвори кантара"
  opens the scale page over the report. The rail scrolls on its own across (history stays reachable).
- **Compact item** (`ScaleUploader.item`, server `measures.js`): + `zm` / `zf` = the five zones' muscle / fat as % of
  normal (0–400). Older servers drop unknown fields, so the tablet may ship first.
- **Web card** (`client-card.html`): weight ± last, visceral, the four bars, zones row; the card sent as a file (no server)
  carries the newest 24 weigh-ins itself (`d.body`, `ReportBridge.cardNow`).
- **Readiness needs two baselines** (`ScaleInsight.BASE_MIN = 2`, audit F12): one earlier weigh-in is one contact, its
  noise sits under the 1.2 % threshold.

### Weight: the newest entry wins — typed or weighed (1.1.458-ai, owner)
The last weight entered — typed in the client form / booking app, or measured on the scale — replaces the earlier
one. A typed weight stamps `xems_scale` `wm<id>` (`XemsLocalUserForm` only when the wheel was moved — an untouched
72 does not overwrite the scale's 72.4; `XemsClientSync` with the profile's save time). `ScaleStore.freshWeight`
returns NaN when that stamp is newer than the last weigh-in, so `AiProfile` (Auto, Smart Session, kcal) uses the
card's typed weight; the scale page pre-sends the newer of the two. Body composition always uses the measured weight.

### Strength is never derived from the body (1.1.458-ai, owner)
Profile, tissue analysis and scale suggest **impulses** — frequency, depth, impulse / pause, double impulse — per
mode (⚙ "Препоръка", `docs/xems-program-fit.md`), never the main strength, a channel's strength or the spread over
channels: those follow what the person feels now. Auto / Smart Session: the scale's readiness and low muscle now
lengthen the pause instead of cutting the ceiling; the weakest zone no longer adds +5 % to its channels.

### Weight: the scale wins over the card (1.1.315-ai, owner; superseded by "newest entry wins" above)
The weight the client types in the profile is a guess. Every weigh-in writes its weight into the client card
(`ScaleScreen.cardWeight` → `XemsLocalStore.saveUserQuiet`, by reflection — widget is compiled apart), and
`XemsClientSync` drops the profile's weight when the last weigh-in is newer than the profile. The weight sent to the
scale before stepping on is the last weigh-in (any age), the card's value only when there is none. Body composition
always uses the measured weight.

### Trend: tap a dot (1.1.315-ai)
`ScaleViews.Trend` (not compact): a tap on a dot shows a bubble with that weigh-in's value and date/time, a guide
line and a ring; a tap on the same dot or beside the dots hides it.

## Body type, physical age — what the fitness apps get wrong (1.1.287-ai)
Measured on WLA25 itself (sacoma port): same impedances, +10 kg → +9 % fat (its BMI / weight terms count weight
as fat → muscular men "fat / overweight"); "body age" = entered age + a fat-% band offset (25 / 45 / 65 → 22 / 42 /
62 for the same body). `ScaleInsight.body` adds a layer that does not carry those biases:
- **FFMI / FMI** (kg/m²) classify: muscle low / normal / athletic / very (men 17 · 20 · 23, women 14 · 17 · 19.5),
  fat very low only below essential fat (men 6 %, women 14 %), excess / obese by FMI (men 6 / 9, women 9 / 13).
  Types: athletic ("the weight is muscle"), balanced, strong with excess fat, excess fat / obese, fat with little
  muscle, slim with little muscle, very lean.
- **Physical age** (1.1.288-ai): the age whose **median ALMI and FMI** match, half each — DXA medians of 3 327
  adults by decade (Imboden et al. 2017, PLoS One 10.1371/journal.pone.0175110 / .0176161): ALMI men 9.3 · 9.1 ·
  8.7 · 8.6 · 8.5 · 8.0, women 6.9 · 6.8 · 6.7 · 6.6 · 6.5 · 6.3 (25…75 y); FMI men 5.0 · 6.8 · 8.0 · 8.7, women
  6.6 · 8.9 · 9.7 · 11.3 (25…55 y; it falls after 60). FMI classes = Kelly et al. 2009 (NHANES DXA) Table 4. BIA
  reads a little less fat than DXA → leans young. Entered age not used.
- **Fat layer per zone** = the zone's own fat share against the healthy middle (men 15 %, women 25 %), not
  against a BMI-22 standard weight. **Fat pattern**: legs' share of segment fat (≥ 45 % legs/hips, ≤ 32 % belly).
- Physical age (1.1.295-ai): half the gap to the passport, at most ±8 years (stored `pa`) — the medians move
  slowly with age, so a fit 40-year-old alone mapped to "19".
- The fat % itself: see "XEMS model" below (1.1.295-ai).

## XEMS model — sex-aware, steady (1.1.295-ai, `ScaleModel`)
Owner's real exports (03.10.2026) showed: a lean woman (168 cm, 53.3 kg) at **11.9 %** fat, "−14.4 kg muscle /
−12.8 kg fat in 0 days" (someone else's 81 kg weigh-in on her profile), physical age 19 for a 40-year-old. Causes and
fixes:
- **WLA25's fat regression has no sex and no age term** (sacoma `wla25.py` lines 515–536: impedances, height,
  weight, BMI only) → women read ~8–15 points low. Now: fat-free mass by **Sun 2003** (NHANES III, 1 829 adults vs a
  multi-component reference; men FFM = −10.678 + 0.652·H²/R + 0.262·W + 0.015·R, women −9.529 + 0.696·H²/R +
  0.168·W + 0.016·R) over R50 = log-frequency interpolation of 20 / 100 kHz, the two sides' arm + leg averaged, plus
  the trunk (gen A: +3.7 %), × `GEO` 0.8736 (foot-plate / handle → hand-to-foot geometry; calibrated once so that
  Sun = WLA25 = 17.0 % on the owner's vector — geometry is sex-independent). Fat % = mean of the sex-aware
  estimates: Sun, the scale's own value when sent (it uses sex + age); men without it also WLA25.
- **Skeletal muscle** = Janssen 2000 (MRI, 388 adults; sex, age) as a share of the lean. Water 0.733 of the lean
  (steady), protein, bone, segments, visceral by the WLA25 chain from the model's fat. Owner, 40 y: fat 17.0, water
  60.9 %, protein 16.6 %, muscle 63.1 kg, BMR 1830 — Fitdays 17.0 / 60.8 / 16.6 / 63.0 / 1828.
- **Steady**: lean through a Kalman filter over the client's weigh-ins — reading σ 1 kg, tissue drift 0.02 kg²/day,
  a weight change carries lean by its likely share (same day 75 % — water, food; weeks 30 %), a reading > 3 σ off
  counts less, a jump > max(4 kg, 7 %) or a 60-day gap restarts. Sim: ±4 % impedance noise → raw fat 15.8–18.0 %,
  shown 16.6–17.1 %; two steps a minute apart = their mean; −4 kg fat over 8 weeks → lean flat.
- **Wrong person**: a weight > max(4 kg, 7 %) off the last one within 30 days → "Това ли е <име>?" (save / discard).
  Tracking view: the last 4 measurements with ✕ (delete → the rest re-smoothed; the server row goes too,
  `{t, del: true}`).
- **History** keeps raw impedances, so every older weigh-in is rebuilt (`ScaleStore.upgrade`: v < 2, or sex / age /
  height changed) on the scale page, the upload and `AiProfile`; the server gets the rebuilt values again.
- Shared HTML carries the last 10 raw readings (`<script id=xems-raw>`, impedances, sex / age / height) — send one
  with a Fitdays / DXA report to calibrate further.

## Physiological limit between weigh-ins (1.1.342-ai, owner: "fat can't change that much in minutes")
**The weight is the measured base and is never interpreted** (no part of a weight change is "carried" to lean any
more). What is filtered are the **ratios**: `ScaleModel.step` holds the fat share of the weight (points of %) and cuts
each reading to what a body can change since the last weigh-in — **0.5 pt (hydration, food, contact) + 0.15 pt per
day** (≈ 0.12 kg of fat a day at 80 kg: a hard diet) — before the Kalman gain. Lean, water, protein, bone, muscle,
BMR, visceral follow from that share × the measured weight. The values that were still read from one step-on's
impedances (each limb's muscle / fat share, the skeletal share) go through `ScaleModel.ratios`: cut to ±(3 % + 1 %
per day) of their own value, then half way; stored on the entry as `sr`. `VERSION` 6 → every client's history is
rebuilt from raw impedances on next open. The first reading of a client still anchors the filter.

## State vs trait — why physical age jumped (1.1.300-ai)
Owner: the same client, an hour apart, got two different physical ages. Cause: physical age inverts population
medians that are almost flat — women's ALMI falls ~0.01 kg/m² a year (6.9 → 6.3 over 50 y), men's ~0.03 — so the
0.1–0.15 kg/m² a single step-on's limbs move with food, drink and contact (segmental BIA test-retest; meals lower
impedance for 2–4 h, Slinde 2001) became 4–10 years before the halving. Lean / fat were already Kalman-smoothed,
but ALMI came from **one** step-on's limb impedances (`segMus`). Measured: woman 168 cm / 61 kg, 6 step-ons in 2 h →
per-step age 37.7…41.9; held 40 (`ScaleSim`).
**Rule now (v3)**: two kinds of numbers. **State** (changes in hours, may move every weigh-in): weight, hydration,
ρ = Z100/Z20, readiness. **Trait** (changes in weeks; never from one step-on): fat, lean, muscle, ALMI, physical
age. Traits come only from filtered values: lean (Kalman, above) and the limbs' share of the lean `ash` (own
filter, σ 0.012 per reading, 0.001/√day drift, restarts with the lean's); ALMI = `ash` × smoothed lean / h².
Physical age `pag` is computed from those and **held** until it moves ≥ 2 years (least significant change) and
never within 12 h of the last change (`ScaleModel.trait`). A real change (fat ±5 kg over weeks) still shows.

## One session must be enough — per-value stability (1.1.301-ai)
Owner: accuracy must come from one session, not from a history. How the professional analysers do it: InBody 770
— 30 impedances (5 segments × 6 frequencies) per test, segments measured directly, no age / sex in the equations;
duplicates in one session differ by 0.0–0.2 kg / L, days apart by 0.1–0.7 kg under a strict protocol (07:00, ≥ 10 h
fasted, no hard exercise 48 h; PMC11649400). seca mBCA — equations fitted on a 4-compartment reference (124 + 130
adults). Both rely on (1) a precise sweep, (2) a standard state of the body, (3) equations whose output moves no
more than the input does. None publishes a "body age" from inverted population curves.
Our P1 gives one sweep (2 frequencies × 5 segments) per step-on; `ScaleSession` = 1–3 step-ons, merged by median.
**Sensitivity of every value to one session's disturbances** (fresh profile, no history; `Sens` harness — per-value
SD for ±2 % contact noise per segment, and the shift for a meal +0.8 kg with impedance unchanged, a drink +0.5 kg,
the meal absorbed −2 % limb impedance, z100 −1 %):

| Value | SD per step-on | meal / drink | absorbed | verdict |
|---|---|---|---|---|
| fat % | 0.35–0.38 | +0.4–0.8 / +0.2–0.5 | −0.2…0 | OK; food on the scale reads as fat (all BIA) → protocol |
| lean, muscle kg | 0.22–0.29 | +0.1–0.3 | +0.6–0.8 | OK |
| water / protein / skeletal % | 0.08–0.30 | −0.6…−0.1 | ≤ 0.2 | OK |
| BMR | 5–6 kcal | +2–6 | +13–17 | OK |
| segment muscle | 0.03–0.13 kg | ≤ 0.13 | ≤ 0.35 | OK (WLA25 limbs are mostly lean-driven) |
| ALMI | 0.05 | ≤ 0.05 | 0.12–0.13 | OK as a value |
| **physical age (median inversion, ≤ 1.1.300)** | **1.2 y** | — | **−2.8 y** | **broken: amplifier** |
| physical age (z vs own age group, 1.1.301) | 0.2 y | ≤ 0.13 | ≤ 0.4 | OK |
| visceral grade | 0–0.5 | 0 / +1 near a step | | integer edge, inherent |

**Physical age (1.1.301-ai)**: `ScaleInsight.physicalAge` = passport − 4 years × z, z = ½ z(ALMI) − ½ z(FMI)
against the client's **own age group** — median and IQR / 1.349 by decade (Imboden 2017, DXA, 3 327 adults; FMI on
a log scale), at most ±8 years; no passport → none. Why: within one age, people differ by ~1 kg/m² ALMI while the
median falls 0.01–0.03 kg/m² a year; inverting the medians turned 0.1 kg/m² of noise into years, against the
spread it is 0.1 SD. Owner's P1 report: 29 (Fitdays 29, passport 31). The cross-session hold of 1.1.300 stays.
**Heart (1.1.302-ai)**: with a measured resting HR, physical age has three equal parts — muscle (ALMI), fat (FMI)
and the heart: the client's typical resting HR (`RestHrStore`: prefs `xems_heart` r<userId> = [t, bpm], one per
half hour, median of the last 5 within 120 days; written by the Smart Session's `AiRestHr` via
`AiSession.rememberRestHr` and by the pulse guard's calibration in `HrGuard`) as z against sex and age, NHANES
1999–2008 quartiles (Ostchega 2011, 35 302 adults; men 61/69/76 · 61/68/77 · 60/67/75, women 66/74/82 ·
64/71/79 · 64/70/78 at 20–39 · 40–59 · 60–79; +10 bpm ≈ 1 SD; +10 bpm = +9 % all-cause mortality, Zhang 2016).
Stored on the weigh-in as `rhr`; a resting HR measured after the last weigh-in is stamped into it (`ScaleStore.upgrade`
rebuilds). Shown: "паспорт 40 · пулс 62". Not used, on purpose: **HR under EMS load** — the external work is not
known (no watts), so submaximal-HR fitness tests (Åstrand) do not apply and EMS barely raises HR; **HR recovery** —
validated only after a maximal treadmill test. Medicines that slow the pulse (β-blockers) make the heart read young —
not asked yet. Fat distribution is not used: the scale's trunk fat is ~55 % of total fat by the WLA25 regression
itself, not a measured split.
**Protocol is part of the measurement**: same time, before the session, ≥ 2 h after food, bladder empty, before
training — what the pros enforce; the scale cannot tell a meal on the scale from fat.
Step-ons agree when whole-body R ≤ 3 % and fat ≤ 1.5 points apart (was 2).

## Body age = the age of a typical body like this (1.1.642-ai)
Owner: "the body age is not computed right — the way it compares the data". Measured on the 1.1.301 formula
(passport − 4 y × z against the own age group): a body typical of 45 read **27.6** at a passport of 25 and **64** at
65 (it only followed the passport); obesity at 35 (FMI 13, median muscle) added **+1.9 y** (the peers' spread is wide
and the peers are overweight); 4 y/SD was not from data; and the 2-year hold froze it near the passport.
**Now** (`ScaleInsight.physicalAge`, `fatAge`, `muscleAge`, `heartAge`, `onCurve`): each part becomes years by how
fast it changes with age, anchored at the passport's own median (a median body = its passport):
- **fat** — the inverse of the median FMI curve (Imboden 2017), each decade's log-slope at least `FAT_RATE` 1.8 %/y
  (the medians' average climb 25 → 55, both sexes); past the plateau (45–55+) and 75 at that rate;
- **muscle** — ALMI against the passport's median at `MUSCLE_RATE` 1 %/y (longitudinal loss, Mitchell 2012,
  Front Physiol 3:260); the cross-sectional medians fall only 0.1–0.3 %/y (survivors) and are not inverted;
- **heart** — resting pulse z × 4 y (no age curve: it barely moves with age);
- weights 0.4 / 0.4 / 0.2 (re-weighted to what was measured), then `15 · tanh(Δ / 15)` around the passport, ≥ 18.
Held until it moves ≥ 1 year (`AGE_LSC`, was 2), never within 12 h. `VERSION` 7 → histories rebuilt.
Sim: body typical of 45 → 35.4 at 25, 62.2 at 65 (fat plateaus after 55, so an older body is judged mostly by
muscle); man 35, FMI 13 → 47.5; owner's P1 report → 24 (fat 23, muscle 24; Fitdays 29 from BMI, passport 31).
The explanation (ⓘ) now lists the part ages: "По мазнините: … По мускулите: … По пулса: …".
The vendor's `ScaleBody.bodyAge` (fat-% bands, stored `bage`) is kept only as the WLA25 replica; it is not shown.

## Principles by sex, age and input (1.1.643-ai)
Owner: "check every value — is any computed on a wrong principle, by sex, by age, by the input?" Found and fixed:
1. **Visceral** — WLA25 feeds the grade with fat kg alone (no sex, no age): a woman 70 kg / 35 % read 10 "high", a
   man 90 kg / 25 % 8 "normal". At the same total fat women carry ~½ the visceral fat of men (Lemieux 1993, CT),
   after menopause ~½ again more (Toth 2000). `ScaleBody.visceralSex`: × 1 men, × 0.5 women ≤ 45 → × 0.75 at 55+
   [D: the vendor grade taken as male-calibrated]. Sim: 70 kg / 35 % → man 10, woman 35 → 5, woman 60 → 7.
2. **Water** — 0.733 × lean (Wang 1999), so its status ("hydration" = water / lean) was "normal" by construction,
   and the summary's advice "hydration below normal" fired on % of the weight (= fat). Now the verdict is the
   measured split: `ScaleInsight.waterNorm(m, …)` — a bar in water % banded so the value sits where its
   extracellular share sits (36–39 % balanced, > 39 % retention / swelling; words `WATER_BG`); one frequency → no
   verdict. Advice: "Повече вода извън клетките" only at ECW > 39 %.
3. **Subcutaneous** — the vendor's fixed function of the fat % (≈ 0.72 ×) had its own sex-only bands (no age):
   a man of 65 at 24 % read fat "normal", subcutaneous "high". Its status is now the fat's; the tile's bands are
   the fat's Gallagher edges through the same function.
4. **Fat norm** — Gallagher's 20–39 / 40–59 / 60–79 table jumped 3 points on the 40th / 60th birthday (and with it
   the healthy weight, weight vs standard, zones, score). Now Gallagher's own equation
   (64.5 − 848/BMI + 0.079·age − 16.4·sex + 0.05·sex·age + 39.0·sex/BMI) at BMI 18.5 / 25 / 30, age 20–79 —
   the table to ±0.5 point, smooth.
5. **Bone** — no BIA scale measures it (6.7 % of the lean): "Костна маса (оценка)", no bar, no verdict.
6. **Under 18** — the adult norms (Gallagher 20+, Janssen 18+, WHO BMI, FFMI, EWGSOP2) do not apply: values only
   (`ScaleInsight.adult`, `forAge`; no bars, no verdicts, no healthy-weight target, no body advice).
7. **Men's fat** — the mean of Sun and WLA25, whose BMI term reads muscular men fatter: WLA25's weight ½ up to
   FFMI 19 (by Sun's lean), fading to 0 at 21. Owner's vector unchanged (GEO makes Sun = WLA25 there).
Correct as they were: Sun 2003 (sex), Janssen (sex, age), BMR / muscle from the lean, FFMI / FMI / ALMI by sex
against young adults (EWGSOP2), healthy weight from the own lean, ECW, body type. `VERSION` 8 → histories rebuilt.

## Each scale in its own terms; the known scale first (1.1.644-ai)
Owner: "the calculations must take the scale and its frequencies into account — the Webber PS577 (Liora) and the
P1 Lepulse are both two-frequency; and a tablet should listen for the scale it found before, not search all".
- **PS577 → P1 terms** (`ScaleModel.harmonised`): every P1-calibrated part (GEO for Sun, the WLA25 chain, the ECW
  anchor) read the PS577's native impedances. The owner on both (P1 02.10, 81.4 kg; PS577 02.12, 81.85 kg): limbs
  Σ z20 939 / 970.6 Ω, Σ z100 805 / 854 Ω, trunk z20 17.3 / 12.6 Ω, and the PS577's trunk 100 kHz ρ 0.49 (no tissue).
  Mapped per frequency (`LF_LIMB20`, `LF_LIMB100`, `LF_TRUNK20`), trunk z100 = trunk z20 × the P1's trunk ρ 0.9075.
  BH270 keeps the native values. Result: owner P1 17.0 % / PS577 17.3 % (was 13.5 % — BH270 alone 8.2 %); ECW
  37.3 / 37.3 %. [D] one person two months apart — refine with same-day pairs (hidden test mode).
- **Vendor equations by one rule** (`ScaleModel.fatPct`): Sun 2003 is the base on every scale; WLA25 (P1 gen B) and
  BH270 (PS577) have no sex term and a weight / BMI term → only for men, ½ up to FFMI 19, none from 21; women Sun
  only. A scale's own fat computed with sex + age (P1 gen A, Senssun) stays averaged with Sun. One frequency: Sun.
- **Kinds kept apart:** entries carry `dev` (`L` PS577 / Lefu, `1` one frequency, `I` P1); a change of kind restarts
  the Kalman filter (an offset between scales is not a change of the body); readiness takes its baseline only
  from the same kind (the P1 and the PS577 read limb ρ ~2 % apart); "Промяна" says when the previous weigh-in
  was on another scale. `VERSION` 9.
- **Known scales first** (`ScaleStore.known` / `remember`, `ScaleLink.startKnownScan`): every scale that gives a
  result goes first in the tablet's list (≤ 4, with protocol and Lefu calibration). The page then listens for the
  known scales only — a hardware scan filtered by address, so nothing else is even heard — for 20 s
  (`KNOWN_ONLY_MS`), then searches wide; "Избери кантара" widens at once. A known scale connects at any signal and
  keeps its protocol; an unknown one only from close (−70 dBm). An unknown protocol (gen X) is no longer saved.
  The status line names it: "Готов за измерване · <name>".

## Owner's Fitdays report = test vector (1.1.288-ai)
Lescale P1, 02.10.2026, male 31, 175 cm, 81.4 kg; Z20 / Z100 (Ω) trunk 17.3 / 15.7, LA 252.0 / 215.5, RA 234.0 /
199.5, LL 221.0 / 190.0, RL 232.0 / 200.0 — the P1 sends a **trunk** pair. With Fitdays' body fat (17.8 %) our
WLA25 chain reproduces the report (muscle 62.3, bone 4.5, water 60.2 %, protein 16.4 %, skeletal 47.0 %, BMR 1815,
visceral 4, body age 29, segments within 0.1–0.15 kg). WLA25's own age-free fat regression gives 17.0 % → the
17.8 % comes from an equation with the age in it (the scale's or the app's). `ScaleSim.ownerReport`.

## Figures (1.1.288-ai)
Owner's colour-coded anatomical art (`branding/body/scale/src/{male,female}.png`) → `scripts/gen-scale-figures.py`
→ grey art with full definition + map (R = segment, G = suit channel by colour). Layers: segment colour modulated by
the art's light (muscles stay drawn); **Ток** = per muscle group (channel) by reach.

## Measuring — the stage and the session (1.1.301-ai, owner: "why does it make me step off?")
**One standing = one measurement.** The scale makes one impedance sweep per step-on (~8–10 s after the weight
settles); the 1.1.297 session therefore asked for more step-ons (first measurement, poor contact, far from history,
disagreement) — the owner rejected that, and it also kept the results from appearing ("done" never came). Now:
- `ScaleLink` stays connected after a result while the client stands; every result frame is delivered. A sweep the
  scale sends again with the same impedances (only the weight moved) is a **repeat** (`ScaleSession.same`) — ignored;
  a really new sweep (a scale that re-measures while you stand) is **added** and the merge refines the same stored
  entry (`ScaleStore.save(…, replaceT)` keeps its "t", the server row is overwritten — `INSERT OR REPLACE`).
- **Contact** per sweep (`quality`): all four limbs 120–1200 Ω with 20 → 100 kHz dispersion (ratio 0.70–0.98), left
  vs right ≤ 15 % for arms and for legs, trunk 5–100 Ω when sent; a weight-only result = no handle contact. Shown as
  chips; nothing is demanded. **Merge**: the good sweeps (all if none was good); per segment and frequency the mean
  of two, the median of three or more; weight the mean; `"n"` = sweeps; `spread()` says when two differ (> 3 % R or
  > 2 fat points).
- **Results at once**: the first full sweep → "✓ Готово" with fat and muscle mass → the results fade in after 1.4 s.
  Weight only → the stage stays with what to do ("Мери пак" visible). While the results are open, the client may
  stay on; a refined sweep updates them in place ("✓ Записано · HH:mm · 2 отчитания" on the figure card).
- **Next person**: the page keeps listening. Weight < 5 kg after a result, or the scale dropping the link (it sleeps
  when nobody is on) = the scale is free; the next connection / weight on it opens a new measurement with the stage.
**Stage** (`ScaleStage`): left a dark theatre — the client's figure on the scale by sex
(`branding/body/scale/measure/*-hero.webp`), with **`ScanFx`** drawn over it: waiting = the plate glows where the feet
go; from the link on (the scale only wakes when someone stands on it — gen A sends no "stable" flag and possibly no
live weight, so the 1.1.297 film that waited for "stable" never played) a bright line sweeps the body up and down,
scan lines, the frame pulsing; done = a green flash. All drawn from `SystemClock` with `postInvalidateOnAnimation`
— it moves even with the system animator scale at 0 (which stops every `ValueAnimator`; the steps bar is time-driven
too). The film (`male.mp4` / `female.mp4`, 640 px H.264, looped) plays from the link on; the opaque cover comes off
only with its **first frame on screen** (`onSurfaceTextureUpdated`), so a film that cannot play leaves the drawn scan,
never a black box. Film events go to `WearableBleDiagLog` tag `scale` ("stage film ready / on screen / error"), as do
unknown gen A live frames ("live frame N B: hex"). Right — steps step on · link · weight · analysis · done, the
instruction now (30 sp), the live weight with its settling line into the ±0.1 kg band, the scan ring (~9 s), the
sweep count and the contact chips. Previews (HTML mocks, 1.1.297): `docs/scale/preview-stage-wait.png`,
`docs/scale/preview-stage-scan.png`.

## Scientific basis — "Научна основа" (1.1.298-ai, `ScaleSources`)
Behind the page's ⓘ (button at its foot), the Analysis ⓘ and the footers of Анализ / Обобщение; also a folded
section of the shared HTML. 21 sources in four honest tiers (1.1.302-ai: + NHANES resting pulse, Zhang 2016) — **Проучване** (peer-reviewed: Sun 2003, Janssen 2000,
Gallagher 2000, Schutz 2002, Kelly 2009, Imboden 2017, Wang 1999, Mifflin 1990, Kyle 2004 ESPEN, Kemmler 2016,
Kalman 1960), **Стандарт** (Katch–McArdle, WHO TRS 894), **Производител** (WLA25 zones / bone / visceral, vendor
ranges — no published validation), **XEMS** (readiness thresholds, scale geometry factor, the one-standing session,
healthy weight — how each was derived). Top: 11 studies (the equations and norms come from them) · over 13 000
people measured in those studies (not our database) · DXA / MRI / 4C; "how it is built" in 4 levels (measuring ·
published equations · published norms · XEMS rules); filter chips by tier; a "limits, honestly" note (1.1.299-ai:
no model trained on measurement data; calibration rests on one real measurement; XEMS rules not yet checked with
DXA of clients) (a guide, not a medical test; a few points off DXA for one
person → re-measure, smooth, read the trend). Preview (HTML mock): `docs/scale/preview-science.png`.

## Result page (`ScaleScreen`) — two views
**1.1.423-ai — zone board, markers** (owner: zone cards not tied to the figure; the norm dots sat at the left in the
reports): the summary, the image and the web page show `ScaleViews.ZoneBoard` — the front figure only (`Body.frontOnly`),
the five zone cards around it (muscle % · kg · word, fat kg in its colour), a line and a dot from each card to the
zone's centre (`Body.anchor`, centroid of the zone in the map). The web page embeds the board drawn off screen at
460 dp (`Page.boardPicture`). Off-screen pictures call `ScaleViews.settle` first: an animation started there stays at
its first frame (grow = 0), which put every `MiniNorm` / `NormBar` marker at the left end of its bar. Trunk = "Торс"
everywhere (`ScaleDetail.zoneBg` said "Тяло").
**1.1.310-ai — landscape only, upright exports** (owner: "rows still broken after the portrait turn; portrait only
for exporting"): the page and the report no longer unlock rotation (`ReportBridge.rotate` puts the host back across,
the report's rotate button is gone). The summary's footer has one button **"Изпрати на клиента"** → a pop with four
one-tap choices: image short / detailed, web page short / detailed. The image is built off screen, upright
(`Page.exportImage`: header + `summaryRow` stacked by `Columns.apply(portrait)` at 640 dp, detailed adds
`valuesCard` = every value with its status word + the five zones' muscle / fat against normal) → `ScaleShare.picture`
(≤ 1440 px across). The web page: `ScaleShare.page(…, full)` — short = profile, figure, four values, zones, change
since the first, three recommendations; detailed = + composition, all tiles, all recommendations, sources, raw readings.
The older portrait notes below describe the layout code that now serves the exports.
**Portrait too** (1.1.295-ai): the page unlocks rotation while open (restored on close, like the report); the summary
and analysis sheets follow the turn (`ScaleScreen.Columns`).
**One scrolling page, sized for any screen** (1.1.300-ai, owner: "on a big board it is insane", fonts mixed, phone
unreadable): the app runs on AutoSize (design 1280 × 720 dp across the landscape width), so upright the page was again
1280 dp wide — everything at ~45 %, and only the cards rebuilt after the turn shrank. `ScaleScreen.Dens` holds the
landscape dp while the page is open (re-set on every turn) → upright ≈ 600–800 dp wide, same text size as across.
Nothing is tied to the screen height any more: the figure card first, then the view's cards — **wide (≥ 960 dp)**
two by two, **narrow** one column; the bar splits into switch / Анализ·Обобщение / chips lines when narrow. Today =
figure card · one key card (4 numbers, readiness — the dial only with a verdict, before that one line "from the second
measurement" — body type) · zones · current per channel. Drawn text follows the system font size (`ScaleViews.sp`,
×1.12, font scale capped 1.3).
**1.1.307-ai — Summary, second pass** (examples: segmental analysers, shape-matrix reports): (1) the figure with each
zone's note beside it — name, % of normal in the status colour, kg, status word (right side of the client on the
image's left); the body-type chip and body age above; (2) four values (number · word · short scale); (3) the build
as a 4 × 4 muscle × fat grid with the client's cell lit (`ScaleViews.BuildGrid`) beside "Towards a healthy weight"
(fat −kg · muscle mass +kg · weight Δ, "в норма" when nothing is needed); (4) two recommendations at most. The
header line carries sex · age · height · weight · date.
**1.1.306-ai.** *Summary redesigned* by the result pages of body-composition systems (Withings, InBody, Fitdays,
Tanita): one verdict (body type chip + body age 56 sp + the figure), four large values (fat · muscle mass · water ·
visceral: number 34 sp, status word in its colour, a short `MiniNorm` scale — no full-width bars), at most three
recommendations (17 / 15 sp); BMI left to "Анализ"; two columns wide, one narrow, heights from content (no empty
stretches). *No video:* the measuring stage is a still figure that breathes, with the drawn scan and a tap ripple
(`ScanFx`); `male.mp4` / `female.mp4` removed from the APK. *Client list sizes after the page:* `Dens` kept the
page's dp on the activity's metrics after closing, so the list (AutoSize) came back with rows of mixed sizes —
`Dens.end` now restores the host's density, scaled density and dpi (again after 700 ms, when the turn back to
landscape has settled).
**Nothing cut, plain wording** (1.1.302-ai, owner: labels and blocks cut on some devices / after a turn; wording
unprofessional, "in development", odd Bulgarian): `Columns.apply` gives columns a **minimum** height (screen high in
landscape, `tallDp` upright) instead of a fixed one — content taller than the screen grows and the page scrolls
(the stage theatre alone keeps a set height: its picture would ask for its pixel size); every drawn label goes
through `ScaleViews.drawFit` (shrunk to its column / band, kept inside the view; long channel names on two lines);
explanation popups via `ScaleScreen.pop` (screen-wide at most, above or below the anchor, scrolling inside); the
analysis tiles go two a line on narrow screens; readiness reasons one per line; the analysis focus status on its own
line; the sources' filter chips scroll sideways. Copy: one register — standard terms (измерване, мускулна маса,
телосложение, сегментен анализ, възраст на тялото, проводимост по канали), polite form for the client on the stage
("Стъпете боси на кантара"), one short sentence per ⓘ, no "not yet checked / for now / our rule / honestly" in the
UI (the honest limits live in `docs/xems-scale-audit.md`; the sources sheet says "Точност" in three sentences).
**No "is this X?"** (1.1.300-ai): the page is the client's, so a measurement made on it is theirs; a wrong one is
removed in Tracking (✕).
**Анализ** (1.1.296-ai, `ScaleAnalysis`; Fitdays' list of values = the checklist, not the design): left — what the
weight is made of (fat · water · protein · minerals, one bar, tap a part), the figure painted by zone status (fat or
muscle by the focus; tap a zone), the way to the client's own healthy weight (track, now → healthy, fat − / muscle +);
middle — 13 tiles in 4 groups (fat · muscle · water and frame · body and energy): value, ▲▼ since last time coloured
by the good direction, status word, mini 5-sector norm (the word always = the lit sector, `ScaleDetail.metrics`);
right — the focus of whatever was tapped: big value + status, the full norm bar, what it means / what moves it, its
line through all weigh-ins with the change since last and since the first; a zone shows muscle and fat against
their standard and left vs right. Opens on the value that needs attention first (`focusOf`). The shared HTML has the
same composition bar and tiles (tap a tile = its explanation, `<details>`). Previews (HTML mocks, not device
screenshots): `docs/scale/preview-analysis.png`, `docs/scale/preview-detail-share.png`.

**Днес** (this measurement) | **Проследяване** (from: last time / 3 back / the first → now: figure by change per
segment, big trend of one metric, radar then vs now, from → to table, **change since the start**: muscle and fat
as kg from one dashed start line + "+0.6 кг мускули · −2.2 кг мазнини"). Day view: **body type as two band scales**
(muscle low · normal · athletic · very; fat very low · normal · excess · obese — from FFMI / FMI, no kg/m² on
screen; tick = last time). The FFMI × FMI scatter ("path of the body") was dropped in 1.1.289-ai: unclear to clients. Previews (HTML mocks from the real Java numbers, not device screenshots):
`docs/scale/preview-today.png`, `docs/scale/preview-tracking.png`.
**Обобщение и препоръки** (1.1.291-ai, button in the top bar → `ScaleScreen.showSummary`): profile (body type,
sex · age · height · weight, physical age vs passport, the figure by muscle), the five key values on their norm bars
(fat, muscle, water, visceral, BMI "weight only"), and the recommendations from `ScaleInsight.advice` — rules only
(no LLM): today's readiness, water, fat to normal (kg), low muscle (strength EMS + 1.6 g/kg protein), athletic
("BMI misleads"), visceral ≥ 10, the weakest zone (< 90 %), L/R ≥ 6 %, the channel the current reaches least, the
trend (recomposition / fat up / muscle down). Sorted by urgency, tagged ДНЕС · EMS · ТЯЛО · НАВИК, coloured by tone.
An LLM (the aidiet backend's Gemini) would only make sense later for free text (a letter to the client), never for
the numbers. Preview: `docs/scale/preview-summary.png`.

**ⓘ on every card and tile** (1.1.290-ai, `ScaleScreen.cardInfo`): what the value means in plain words + the value
on a **5-sector norm bar** (`ScaleViews.NormBar`, `ScaleInsight.*Norm`: far below · below · norm · above · far above,
coloured by what the direction means) with the client's marker and the source: fat % by sex/age (Gallagher 2000),
muscle FFMI (Schutz 2002, Kelly 2009), water %, physical age vs passport (±3 y), visceral (WLA25), BMI (WHO, with the
"weight is not fat" caveat), zone muscle % of normal (90–110), readiness. Preview: `docs/scale/preview-info.png`.
Landscape, three columns: (1) weight live + what to do now; figure front/back painted in the chosen layer
(Мускули / Мазнини / Възстановяване); (2) readiness gauge + verdict + reason chips; radar of the 5 segments
(100 = normal, normal band 90–110, dashed = last time), the tapped segment's numbers or the L/R balance;
(3) fat / muscle / water / visceral tiles with change + sparkline (tap = big trend), the current's reach per
channel. Segment maps: `scripts/gen-scale-segments.py` → `branding/body/*-seg.webp`.

Test: `bash scripts/scale-sim/run.sh` — 121 checks against the published captures and expected values
(sacoma DISPLAY/EXACT/PROFILES = Fitdays; Fitman A7 frame + formulas). Generation is chosen by FFB4.
First real run: check `WearableBleDiagLog` tag `scale` (found / gen / result) if anything stalls.

## What the hardware is
- Lescale P1: 8 electrodes (4 foot + 4 handle), 5 segments, app **Fitdays** ⇒ **ICOMON (Chipsea
  BIA chip)** platform. Not Qingniu/Yolanda: the `FFE0/FFE1/FFE2` + `FD 33…` spec and the
  `FFB2 0x10/0x20/0x30/0x40` packet tables circulated online are unverified/generated — ignore.
- Measures **|Z| only** (no reactance) at **2 frequencies, 20 kHz and 100 kHz**, per limb
  ⇒ 8 usable limb impedances. Gen A: **trunk bytes are not a usable impedance** (Fitman #320) — the
  scale sends its own fat %; gen B sends a trunk pair that WLA25's fat regression uses.
  So: no true phase angle; Z100/Z20 per limb is available (ECW/TBW-like index).
- Protocol is **plaintext** over service `FFB0` (XXTEA/DH in the vendor lib belongs to other
  protocol versions).

## Two verified open-source decoders (both MIT — portable to Java)
| | Fitman (`DaveNijhuis/Fitman`, `SCALE.md`, `backend/scale/`) | sacoma-lib (`ynsgnr/sacoma-lib`, `docs/protocol.md`) |
|---|---|---|
| Device | e.volve = iCOMON FG2305ULB | SACOMA Ultra |
| Chars | FFB1 write, FFB2 notify live, FFB3 indicate frames, FFB4 name image | FFB1 write, FFB2 notify live, FFB3 notify result |
| Frame | `[seq u16 LE][len u16 LE][type][payload][sum&0x1F]` | 20 B: `[seq][len][frag][16 B payload][sum(payload)&0x1F]` |
| Handshake | `AA`→`B0`, `BE` guest, `BF` profile, `BE` user, `BD`, `BC`; `A7`→`B0` | sustained `BA` heartbeat ~0.4 s + `BB` users + `BD 09`, `B0` ack each `A0/A3` |
| Live weight | FFB2, 12 B | `A2`: [4-5] u16 BE /1000 kg, [1] 01 live / 03 stable |
| Result | `A7` 43 B: [16-23] 4×Z20, [26-33] 4×Z100, int16 LE /10 Ω (LA, RA, RL, LL); [40-41] scale's fat % /10 | `A3`: [3-4] weight /1000, [6..] 10×u16 BE /10 Ω |
| Algorithm | WLA25 chain (Fitdays' own) from FFM — 44/50 values = Fitdays exactly; limbs ±0.1 kg | WLA25 port (`wla25.py`) |

Same family, two protocol generations ⇒ implement both, **auto-detect** by characteristic set
(FFB4 present / first frame type `AA` vs `A0/A2`). Confirm on the real P1 once (nRF Connect:
name, FFB1–FFB4, first frames) or by an HCI snoop of one Fitdays weigh-in.

Notes from those projects:
- The scale computes body fat itself from the profile sent in the handshake (height, age, sex,
  user id). Everything else is derived from FFM. We can also compute from the raw impedances.
- Repeats a minute apart reuse the same impedance reading (only weight changes).
- Without the handshake the scale shows `--` for composition; weight still streams.

## Measuring protocol (owner: no suit, thin clothes)
- Clothes don't matter; **bare feet + bare hands** on electrodes do. Weight: subtract ~0.3–0.5 kg
  for clothes (one fixed setting).
- Measure **before** the EMS session: after the session sweat/fluid shift lowers Z ⇒ fat %
  reads falsely low. Same time of day, ≥2 h after a meal, before training — trends only valid
  under the same conditions.
- The scale is one more BLE link: measure before the suit connects (see `EmsBleCoexist`).

## Validation path
Existing Fitdays history on the owner's phone = reference: decode the same weigh-in ourselves
and compare with the Fitdays report (target: Fitman's level — exact/±0.1). History import is
possible via the unofficial Fitdays cloud client (`AboveColin/fitdays`) — optional, fragile.

## Gemini / LLM
Not for numbers (non-deterministic, unverifiable). Optional later: short text interpretation of
the trend + sessions, through the license Worker (no key on the tablet), with client consent
(health data leaves the device).

## Licences of the ported code
`ScaleProtocol` / `ScaleBody` port MIT-licensed code; their notices apply to those parts:
- sacoma-lib — MIT License, Copyright (c) 2026 Yunus Gungor (github.com/ynsgnr/sacoma-lib)
- Fitman — MIT License, Copyright (c) 2026 Dave Nijhuis (github.com/DaveNijhuis/Fitman)

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated
documentation files (the "Software"), to deal in the Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to the following conditions: The above copyright
notice and this permission notice shall be included in all copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED.
