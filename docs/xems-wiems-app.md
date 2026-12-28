# XEMS WiEMS — light tablet app for one WiEMS unit, XEMS or bodytech suit (wiems/app, v1.21)

Owner (2026-10-16): a separate APK for a small 8" tablet (Lenovo Tab M8 HD, 1280×800, 2 GB RAM), only for WiEMS,
light, **in the same design and style as the XBody screen**. Not the XEMS app: no vendor APK, no music / AI /
server / band — one Activity, one painted View, ~40 KB APK, a few MB of RAM.

## What it is
| file | job |
|---|---|
| `wiems/app/src/bg/xems/wiems/XView.java` | the screen: XBody's manual-training screen as the XBody panel paints it (panel.cpp) — header, zones in two columns, body front / back, timer hump + ВСИЧКИ + phase box, СТАРТ / ПАУЗА / СТОП, MASTER hump, slider bar −/+, % bubble, "Настройки на сесията", XBody's red confirm band |
| `Session.java` | the unit's training: the panel's `Suit` (WIEMS / XEMS / BODYTECH) in Java — program, strength, zones, clock, soft rise, count-down, one op in flight |
| `Dev.java` | the unit kinds (WiEMS / XEMS / bodytech): which one an advertisement is (service, else name — the panel's `suitKind`), their names |
| `XemsProto.java` | XEMS suit frames (the panel's `xemsproto.cpp`); bodytech frames = the shared `branding/…/bodytech/BtProto.java` |
| `Ble.java` | Android BLE: scan for all three kinds, connect, WiEMS: vendor service + battery, run / battery notifications; a suit: its write + notify characteristic; one write at a time |
| `MainActivity.java` | the glue: views (no BT / permission / BT off / list / linking / training), 50 ms tick, saved program + last unit |
| `Channels.java` | which unit channel drives which body part, per suit standard (XBody / XEMS): starting maps, the service mode's "felt in …" swap, saved in the prefs (`channels`) |
| `Procs.java` | the ready programs: XBody's modes (Мускули / Кардио / Релакс) and the 7 passive procedures (the XBody panel's `xbprog`, plans per length identical) |
| `Safe.java` | the absolute limits (same rules as the tablet and the panel) |
| `branding/…/bodytech/WiProto.java` | the unit's frames — the same file the XEMS APK uses |

Layout on 16:10: 600 design units high, as wide as the screen (1280×800 → 960); the left column stays left, the
right column goes to the right edge, body / clock / MASTER stay centred; zone buttons a bit wider than XBody's
175 (room for the names). Landscape only (`sensorLandscape`), full screen, screen kept on.

Behaviour = the XBody panel with a WiEMS unit: ▶ starts the unit (its ~4 s count-down, "МИГ…") and the clock runs
when the unit does; phases set strengths (pause = 0); pause / stop = strengths 0 + run stop. Channels in XBody's
order. Width is not shown (the unit keeps its own widths). The last unit reconnects by itself.
Permissions: location (Android ≤ 11 needs it for BLE scans; targetSdk 29 also on Android 12+). Closing the app
stops the unit.

## Look (v1.1, owner: XBody's design level or better, never lower)
- The body: the XEMS anatomical figures (`branding/body`, female by default, male by choice — Настройки на сесията →
  КЛИЕНТ, also mid-training). Every zone in XBody's red, **as strong as its impulse now** (light at a low strength,
  deep at a high one, nothing in the pause); a selected zone that gives nothing is tinted lightly, as XBody lights its
  selection; a tap on a muscle selects its zone (`BodyFig`: the zone maps, the tablet's recolour that keeps the volume).
- XBody's elements redrawn in vector from its own pictures' measurements: the off-white grain background
  (MainWindowBg 247..255), the slider bar (slate #313741, recessed track, the LED line green → blue → violet → red with
  its glow, sampled from SliderLeds), the light fader chip, the MASTER hump (slate / red), the timer hump. Our logo
  (red disc with the X + EMS) in place of XBody's. No XBody picture is copied.

## v1.2 — lighter figures, double impulse, ramp (owner)
- Figures lifted to a light, slightly cool grey (85 + 0.65·v; `BodyFig.lift`), softer darks in the red.
- Zone colour in step with the output: light → deep red at 80 %; the second impulse in XBody's yellow.
- "Настройки на сесията": Рампа 0,5–5 s (the unit's Ru, whole seconds), Двоен импулс (switch, Hz₂, % → the unit's
  rest Hz / %; the strengths stay in the pause), limits as the tablet (Hz₂ ≤ 10 and under the main, ≤ 150 %, the
  pause from the fatigue model with the second impulse). Opens also mid-training (program greyed, sex works).

## v1.4 — ready programs, as on XBody (owner: "Както при xbody. Искам ги")
After a link the app opens XBody's **program screen** ("ИЗБОР НА ПРОГРАМА", its tiles, red line icons drawn in vector):
- **Мускули / Кардио / Релакс** — XBody's own modes with its defaults, read off its Impulse sheet in the emulator:
  Muscle development 80 Hz, burst 4 s / 2 s, no amplification, 20 min · Cardiovascular 7 Hz **continuous**, interval
  20 s move / 10 s rest, 25 min · Relax 100 Hz, burst 1 s / 1 s, 10 min. Through `Safe.apply` like every program
  (the 80 Hz pause may grow — the absolute limits win). Changeable in "Настройки на сесията" for this session.
  Continuous = the unit's rest at the same Hz, 100 % (`Program.cont`): the impulse goes on, the phase box shows the
  rest in XBody's yellow.
- **Ръчни настройки** — the saved manual program (as before).
- **Пасивни процедури** (in place of XBody's video training) — the XBody panel's page: 7 tiles (Дренаж, Оформяне,
  Антицелулит, Болки в гърба, След раждане, Регенерация, Пасивен метаболизъм; Health Icons CC0 from
  `xbody/overlay/opt/xems/art`), the chosen one right with its length (10 = after a training / 15 / 20 / 25 / 30, its
  own with a dot), its phases in proportion, the strategy → НАПРЕД. `Procs.plan` = `xbprog::plan` (checked: the same
  phases for every procedure × length).
- Playing a procedure (`Session` with a `Procs.Plan`): at a phase change outputs 0, the unit gets the phase's program
  (Hz, work / rest, Ru / Rd) with phase 0 and its rest (the second impulse) — as the vendor's program write right after
  the count-down — then the levels. Each impulse: channel = trainer's level × strength × the phase's share (envelope ×
  zone weight, or the drainage wave: one group per impulse, the previous at 50 %, a rest step = 0). 3 ↔ 8 Hz alternates
  by impulse (a program write). Pulse width stays the unit's. Header: the procedure's name, right = Hz + phase now.
- ← Програми (header left, only while nothing runs) goes back; the unit's name still disconnects.

Unverified on the unit: that it takes a program write mid-run (phases, 3 ↔ 8 Hz) — if not, it keeps the previous
phase's rhythm (still within limits) while the shares still follow the procedure.

## v1.5 — fixes from the first test on the unit (owner)
- **A single zone stopped the unit until a power cycle.** Our traffic differed from the vendor's (capture +
  its log "CCC-Corrientes enviadas"): we sent strengths **0..100** (the vendor's top is ~19: 94 % → 18, 80 % → 15,
  61 % → 12), wrote **0 in every pause and the levels at every impulse** (4 steps of an app-side rise), and a finger on
  the slider made dozens of writes. Now as the vendor: the strengths are written **only when they change** (at most
  every 250 ms, a newer value replaces a waiting one, the same value is never repeated), never at a work / rest change
  (the unit runs its own phases and its rise Ru), on the vendor's scale (`Session.unitValue`, 100 % = 20). A unit
  that stops by itself (run notify `00`) puts the session on pause with a note; ▶ arms it again.
- **Every zone starts at 0**, raised one by one (or ВСИЧКИ); СИЛА starts at 100 % and scales them all.
- **Ramp** = the unit's Ru in whole seconds, 0 … impulse − 1 s (a shorter impulse lowers it); ≥ 20 Hz with an
  impulse ≥ 2 s rises at least 1 s (`Safe.apply`).
- **The program screen uses XBody's own tiles** (its Strength / WeightLoss / Massage / Manual / MED selector pictures,
  normal + pressed, from the machine's resources → `wiems/app/xbody-art`, owner's request); MED = the passive
  procedures.

## v1.6 — real-use scenarios against a simulated unit (`wiems/app/test/.../UnitSim.java`)
The simulated unit follows the capture (count-down ~4 s after `25`, `01` every second, `00` ~1.5 s after a stop, a
late `01` still on air after a stop) and flags what the vendor never does: a strength byte over its top, strengths
while not running, > 4 strength writes / s, an arm-program while running or a run-program while not, a rise ≥ the
impulse. Scenarios: a full training with taps and a pause, a START cancelled in the count-down, a finger on the
slider, A → B → A quicker than a write, the unit stopping by itself, a silent unit, the link dropping mid-training and
in the count-down, a shorter length on pause, every procedure at 10 / 30 min, XBody's modes untouched. Mutations of
the fixes below each fail it. Found and fixed:
- **A quick A → B → A left the unit on B** (the "already sent" mark was set when queued, not when sent).
- **A training that ended behind another app never stopped the unit** (the tick stopped before the last
  "outputs off" went out) — it now ticks until the queue is empty; closing the app waits 0.4 s after the stop write.
- **A dropped link lost the training** (zones, time): it is now kept on pause; the same unit reconnects by itself,
  gets 0 + stop first, and ПРОДЪЛЖИ goes on. A late `01` from before a stop no longer ends a new count-down early;
  a unit silent for 5 s (no `01`) or stopping by itself puts the training on pause with 0 + stop.
- **START cancelled in the count-down** still sent the queued start: now dropped.
- **Several zones + / slider set them all to one value** (arms 30 → 65 with legs at 60): they now move by the same step.
- **A new client** starts with ВСИЧКИ selected (all zones 0, so the slider raises them all at once); when a training
  finishes the zones go back to 0 for the next client. A shorter length on pause keeps the time already done.

## v1.7 — the unit still pauses when one channel is raised (owner): evidence first
- **Trace** (`Trace.java`): every write to the unit (name + bytes), its ack or rejection, every notification — run,
  battery, and now also, as the vendor subscribes them, the unit's status / current check (`b1f5a058`) and its clock
  (`7764f042`) — every zone / strength change, START / PAUSE / STOP and why the unit was taken as stopped ("00" from the
  unit vs. no "01" for 5 s). File: `Android/data/bg.xems.wiems/files/wiems-log.txt`; **a long press (1.2 s) on the
  logo** sends it (any app: Viber, mail, Drive). The pause note says which of the two it was.
- Strength writes at most every **600 ms** (the vendor: ≥ 0.8 s). A held "+" on a zone changed its byte on every
  repeat (~4 writes / s) while a held "+" on СИЛА changed it every ~5th — the one difference between "one channel"
  and "all together" on the wire; a unit limit on the write rate is a candidate for the stop.
- v1.8: the vendor's pace exactly — a strength change goes when the finger has settled (0.3 s) and ≥ 0.8 s after
  the previous one (a start / a phase still at once).
- With ВСИЧКИ on, a tap on a zone selects **that** zone (it used to take it out and raise the other nine).
- **The zones and СИЛА stay as set** — across trainings, links and app restarts (owner); no reset at the end.

## v1.9 — the trace from the unit: it trips on one channel
Owner's trace (1.8, Lenovo MNA-LX9): all zones at 25 % (byte 5) run fine; Корем (ch 6) raised to 45 % → `currents
05 05 05 05 05 05 09 05 05 05` → the run characteristic notifies **`86`** then `00` ~30 ms later — the unit stopped
itself. Every ▶ after that: count-down, the same strengths → `86`, `00` again (the "it pauses and won't come back"
of 1.4–1.8: the app re-sent the same strength each time). **`0x80 | n` = the unit's protection tripped on channel
n** (here 6 = Корем; the vendor's own `0x80` bits in the currents bytes are likely the same channel flag). The
strength itself is in the vendor's range (it sent up to 18), so the likely cause is that zone's electrode / contact.
Now: the zone the unit names goes back to 0, the note names it ("провери електрода"), ПРОДЪЛЖИ runs without it; the
simulated unit trips the same way (UnitSim 11). To confirm the channel meaning: raise another single zone — the code
should follow it (`84` for Ръце, …).
Also in the trace: the status characteristic (`b1f5a058`) at each work start sends `…a5…` then 20 values 1–2
(per-channel load / contact, likely); idle it carries `00 00 00 00 0N … c5 5c`.

## v1.10 — `86` is the unit's current protection, not a channel (second trace)
Second trace (no suit on, Cardio 7 Hz): all zones together at bytes 2, 3, 4, 1 ran; Предно бедро (ch 7) alone one step
higher (`01 01 01 01 01 01 01 02 01 01`) → `86`, `00` again — the same code as for Корем (ch 6). So `0x86` is a code,
and the trigger is **one channel set apart from the others with no load**. The status characteristic at each work
start carried per-channel readings that grow with the set level (byte 1 → ~2, byte 4 → ~4–5): the unit measures its
outputs and, with nothing on, sees them equal while they are set unequal — its "set vs. measured" check (the vendor's
`Curr_comp`) stops it. The vendor's capture (suit on, readings 0–1 at bytes 9–18) ran unequal channels fine.
The app now: on `0x80|x` restores the zones and strength the unit last ran with (not "zone n → 0"), names the zone
whose change set it off, says that without a suit the unit takes no unequal zones; a change made on pause that trips
on ▶ is undone the same way (UnitSim 11). **To confirm on the unit: a suit on and wet, then one zone alone.**

## v1.11 — the real cause: the strengths need the vendor's check bits
Third trace (suit on, a person in it): all zones at byte 4 ran; two zones 4 → 7 ran (`…04 07 07 04…`, XOR 0); one
zone 4 → 8 → `86`. The vendor's capture decoded: bit 7 of channels 3..7 carries the 5-bit XOR of the ten values
(`wiems/PROTOCOL.md`). Every write of ours lacked it — fine only while the XOR was 0 (all channels equal). Fixed in
the shared `WiProto.currents` (byte-exact with the vendor's frames) → this app, the XEMS APK 1.1.449-ai and the XBody
panel (mod v15); the scale `WiProto.unit` moved there too (XEMS / XBody sent % 1 : 1 — 5× the vendor's top). The
simulated unit now trips exactly on a missing check (UnitSim 11). The 1.9 / 1.10 "86 = channel / no load" readings
were wrong; the restore-on-trip stays as a safety net.

## v1.12 — both suit standards, switchable (owner)
"Настройки на сесията" → КЛИЕНТ: **Костюм XBody | Костюм XEMS** (saved; changed only while not running). XBody: a
zone drives the unit's channel of that name (`Session.ZONE_CH`). XEMS: an XEMS suit on the unit's XBody-standard
leads — each zone drives the lead that reaches it, the owner's table as on the XBody panel (`ZONE_CH_XEMS`
= xbcable::xemsLead: Ръце→Корем, Гърди→Допълнителен, Корем→Задно бедро, Предно бедро→Предно бедро, Гръб→Седалище,
Трапец→Кръст, Кръст→Гръб, Седалище→Трапец, Задно бедро→Ръце, Прасец→Гърди). Zones keep their % on a switch;
procedure weights follow the body part. The header says "XEMS костюм" when on.

## v1.13 — picking and sliding like the XEMS focus board (owner)
- **A pick ends by itself after 5 s with no touch** (`XView.SEL_IDLE_MS`): back to СИЛА. Any touch counts — another
  zone, the slider, ± (held too), the figure, anywhere on the screen. Not while a finger is down or the sheet is open.
  The "new client = ВСИЧКИ" default is gone (it would just time out).
- **A tap on a muscle of the figure picks its zone** like its label (then ± / the slider move it).
- **A sideways slide on a zone label = that zone's strength** — the XEMS focus chip (`docs/xems-focus-board.md`):
  relative to the finger (starts after 12 units, no jump), right = more on both columns, the label's width = 20 %,
  ≤ 20 per slide, the value and a thin bar on the label and the big % card while sliding; an unpicked zone is
  picked first; it goes out on release (one write).

## v1.14 — the two 1.7 lines merged (owner: "the changes in main are missing here")
Two sessions built 1.7+ at the same time: this line (1.7–1.13: trace, vendor pace, trip handling, check bits, both
suit standards in the sheet, 5 s pick, label slide) and main's 1.7–1.8 (below). 1.14 has both:
- **Zones are body parts** (`Session.ZONE_PART`, XBody's measured order, 5 Корем / 6 Седалище); the unit channel
  comes from `Channels` (per suit, set by the service mode). The 1.12 tables `ZONE_CH` / `ZONE_CH_XEMS` are gone: the
  sheet's **Костюм XBody | XEMS** now sets `Channels.suit` (not while running), the same switch as the service panel;
  a saved `wiring_xems` from 1.12–1.13 becomes `suit = XEMS`. Note: `Channels.DEFAULT[XEMS]` follows the measured
  order, so Гръб / Ръце of an XEMS suit land on к.7 / к.6 (1.12: к.6 / к.7).
- Trip restore (`accepted` / `onAir`) and the zones kept across restarts work per body part, independent of the map.
- **Logo hold:** on the training screen 2 s = the service mode (main); its panel has **Лог** (the unit trace);
  elsewhere a 1.2 s hold still shares the trace. No 5 s auto-unpick and no label slide inside the service mode.
- Check bits on every frame (main's tests had none): expectations recomputed.

### Channel map per suit + hidden service mode (parallel 1.7)
**Where the error came from.** The WiEMS channel order was written as "XBody's order" from the *first, static*
decode of XBody's channel table, which had abdomen / bottom swapped (5 Седалище, 6 Корем). XBody's order was later
**measured** (docs/xbody-protocol.md "Measured", mod v7: 5 Корем, 6 Седалище) and fixed for XBody's cable — but the
WiEMS copies kept the old one (`Session.ZONE_CH`, and `Procs.UEMS_TO_CH` swapped the procedure weights to match).
On top of that the whole order is an assumption ("a WiEMS suit = an XBody-standard suit"): the unit's channel →
connector pin was never measured, and an XEMS-standard suit had no map at all.

**Fix, smallest that holds.** Everything on the screen and in the procedures works on **body parts** (XBody's
measured order); the unit channel of a part comes from the **suit's map** (`Channels`) only where the strengths go
out (`Session.levels`). Two maps: XBody suit (starts = XBody's measured order) and XEMS suit (starts from the owner's
XEMS → XBody table). The training screen never changes — only which channel a zone drives.

**Hidden service mode** — hold the logo (top left) **2 s** on the training screen (again, or "✓ Готово", to leave):
- the body figures give way to a panel: **Костюм XBody | Костюм XEMS** (the map in use and being set — it stays the
  suit used after leaving), and the ten body parts with the unit channel behind each (`к.N`);
- tap a zone (one at a time), СТАРТ, raise its % a little, feel where it works, tap that part in the panel:
  the same part → **✓ checked** (green, also a ✓ badge on the zone button); another part → that channel now belongs
  to the part felt (✓), and the zone gets the channel that part had — try it again; "Проверени N / 10";
- **Отначало** = the suit's starting map again; on leaving: a running unit pauses, every zone 0, the map is saved.
Tests: `AppTest` (swap, save / load, a broken saved value, a remap while running = one write, the service screen
taps; shots `7a`–`7d`), `UnitSim` uses `Session.unitCh`.
**Still open:** the XEMS tablet (`WiTranslator.SLIDER_TO_CH`) and the XBody panel (`WI_ZONES`) keep the old WiEMS
order — once the service mode has checked both suits, port the two maps (the `к.N` column) there.

### Figures with relief, a slider that needs its fader (parallel 1.8)
- **The figures read as a grey blot** (no contrast): the art is nearly flat (half the body in 52..68 / 255) and the
  v1.2 lift (85 + 0.65·v) kept that 16-step range. `BodyFig.lighten` now spreads the figure's own range: 3×3 blur
  (no webp grain) → its 1..99.5 % luminance stretched, ⅓ by its histogram (the muscles' relief) → deep slate
  #3F4552 … pale cool grey #EEF0F4, plus a soft slate rim on the silhouette (it stands off the light background).
  The working zones' red takes the same tone (volume in the red too); a light impulse starts at 45 % opacity
  (was 28 %: a pink haze).
- **The slider moves only from its fader**: a touch / tap / swipe on the bar beside the chip (±34 design units)
  changes nothing; a grabbed fader follows the finger by how far it moved (no jump to the touch point) and waits
  for 3 units of real movement. − / + stay as they are. Tests: `AppTest` "the fader …".

## v1.15 — XEMS and bodytech suits, dark theme, the measured WiEMS map (owner)
- **Three kinds in one list** ("ИЗБЕРИ УСТРОЙСТВО"): WiEMS, an XEMS suit (service FFF0 / Nordic UART, names nbee / nord /
  NB- / …ems…) and a bodytech suit (FE50, EMS08-… / TZLJ / ADT). The tile says the kind; the header's small label after
  the logo too; the last unit (and its kind) reconnects by itself. Same screen, same programs, procedures, double
  impulse, limits — only the driver differs (`Session.kind`), ported from the XBody panel's `suit.cpp`:
  - **XEMS**: the tablet runs impulse / pause / the soft rise (4 steps over the ramp) as the stock XEMS row: link = F2 +
    battery; ▶ = F1, then cmd 1 (every channel's % + the strength) + cmd 3 (Hz, width 350 µs — Relax 150 —, on / off
    s, output on); pause phase = cmd 3 output off; the double impulse = its % and Hz₂ in the pause; ⏸ / ■ = output off +
    F2; battery every 10 s. Continuous (Cardio) keeps the output through the rest.
  - **bodytech**: the link programs the suit (~110 frames: battery init, SYNC, RESET, 8 × 13 registers, all off; ▶
    waits for it, "МИГ…"); SYNC 6 s every 4.5 s, battery every 10 s. The XEMS row's later lessons are in: every
    mapped channel switched on once per start, a pause = strength 0 with the channels on (1.1.450), a new Hz on running
    channels (the double impulse) = registers first, then SEL off → on back to back (1.1.452 / 1.1.453); only what
    changed is written (what the suit has = what was sent + what is still queued). 7 zones (4 + 3): **Бедра** (both
    thighs, C5 + C7), Седалище, Корем, Кръст | Гръб, Трапец, Ръце — no chest / calf (the figure leaves them grey).
    One layout (C1 Кръст … C8 Корем, the owner's from the XEMS row): no service mode, no suit switch.
- **Channel maps per kind** (`Channels.DEFAULT[kind][suit]`), the suit standard per kind (WiEMS starts on XBody's,
  an XEMS unit on its own suit; the sheet's Костюм XBody | XEMS switches the one in use). An XEMS unit with an XBody suit
  = the panel's `XEMS_ZONES_XBODY`. Saved: `channels` = "suit;w0;w1;wok0;wok1;x0;x1;xok0;xok1;xsuit" (1.14's five
  fields still load). Zones are kept per body part (`part0..9`; 1.14's `zone0..9` read once).
- **WiEMS + XBody suit, measured** (owner's service-mode photo, 9 / 10 checked): Предно бедро к.9, Задно бедро к.1,
  Седалище к.2, Корем к.6, Кръст к.3 | Гръб к.5, Трапец к.4, Гърди к.7, Ръце к.8, Прасец к.10 (the one left) — the new
  start. WiEMS + XEMS suit = the owner's XEMS → XBody lead table on that map. A saved 1.14 map still at the old start
  and never checked moves to the new one; a checked one stays.
- **Dark theme**: the moon / sun in the header's right block (list, program screens) and top right of "Настройки на
  сесията"; saved (`dark`). Slate surfaces on a near-black grain, the same red / green / yellow, the figures stay
  light; XBody's own program tiles in both themes (v1.16, owner: the drawn stand-ins were ugly and unlike light) —
  the tiles are see-through (a 30 % slate rim + the red / green icon), so on dark only the rim turns INK (`darkTile`).
  **v1.17 figures on dark** (owner: the silver figures were unaesthetic on dark): `BodyFig.artDark` = the same tone
  mapped to graphite (`G_DARK` … `G_LIGHT`) with a cool rim light (`G_RIM`) instead of the light theme's slate rim —
  the body sits back, the values lead. Working zones: `shadeDark` (saturated, lights only a little paler), a weak
  impulse = deeper red (not pink), a soft halo (`BodyFig.glow`, two box-blur passes of the zones) drawn between the
  figure and the zones. Light theme unchanged (shots 1–7 pixel-identical).
  Colours are theme tokens in `XView.theme` (SURF, INK, LINE, …); WHITE stays for text on coloured fills.
- Tests: `SuitTest` (XEMS frames = the panel's goldens, an XEMS and a bodytech session, keep-alive, the double
  impulse's restart, advertisement kinds, maps per kind); `AppTest` keeps the WiEMS protocol checks on an identity map
  and checks the measured one on its own; shots `8a`–`8e` (dark list / programs / bodytech training / sheet, XEMS).
- The measured map is also in the XEMS tablet (1.1.457-ai) and the XBody panel (mod v20) — `docs/xems-wiems.md`
  "Channel map — measured". Not yet tried: XEMS / bodytech suits with this app on the Lenovo.

## v1.18 — smooth figures (owner: "jagged at the edges, smeared inside")
- The figures come from `wiems/app/body/<key>-art.webp` (light) / `-dark.webp` / `-idx.webp`, made by
  `scripts/gen-wiems-figures.py` (via `scripts/figure_looks.py`, shared with the XBody panel) from the report's
  full-size art at 500 px (372 design px × 1.33 on the Lenovo): every step at full size, one premultiplied Lanczos
  downscale, lossless WebP. `BodyFig` only loads them — the run-time stretch / 3×3 blur / hard-mask rim of 1.15–1.17 on
  the 640-px lossy copies made the stair steps and the smear.

## v1.19 — a unit that links but does not start says so (owner: "links, ▶ does nothing, LEDs dark — show where it fails")
- Before: no "01" from the unit 6 s after `25` → the clock ran anyway (the screen trained, the unit did nothing, no word).
  Now, with the run notifications on (their CCCD written OK — `Ble.runNotifyOk`), no "01" in `Session.NO_START_MS`
  (9 s) = **did not start**: 0 + stop to the unit, the session stays where it was, and a card (XBody's red band,
  `XView.paintProblem`, `Host.problem()`) says "WiEMS не стартира", what the unit answered on the run control during
  the count-down (a code or nothing) and its battery, the likely causes side by side (the unit held by another
  device; stuck in an error → power cycle; a weak battery), ИЗПРАТИ ДНЕВНИКА /
  РАЗБРАХ. No CCCD on the run control → the old blind 6 s start, with a note at the link.
- A refused write → the same card with the op and its GATT code (5 / 8 / 15 / 137 → "pair it again"); no answer in
  1.5 s → the trace names the op.
- At the link the app reads (trace only, after the battery): minutes used `7764d000` (ASCII), DIS model / serial /
  firmware (2A24 / 2A25 / 2A26), `7764f19a`, `776416cb`; refused CCCDs are traced. The capture's unit had used 72323
  of 73200 bought minutes (2026-10-16) — the prime suspect when a unit stops starting.
- Tests: `UnitSim` 5b (a unit that takes `25` and never runs; ▶ again works; no CCCD = blind start), shots `9a` / `9b`.

## v1.20 — the trace reaches us by itself (owner: "the client only tests; nothing else asked of them")
- Every failure card (no start, a refused write), a unit that stops by itself and a link lost mid-training send the
  trace to the server **without a tap** (`Report.java`, a daemon thread, no lambdas): `POST
  https://license.biocode-bg.com/v1/unit/log?app=wiems&unit=<the unit's MAC, 12 hex>&ver=<versionCode>`, first lines
  `REPORT <why>` + app / tablet / unit / minutes / battery / halt reason, then the trace (last 200 000 chars). At most one
  a minute; no internet → again every minute, 10 tries. The card's left button shows it: ИЗПРАЩАМ… / ✓ ДНЕВНИКЪТ Е
  ИЗПРАТЕН (a tap still shares it by hand). INTERNET permission added.
- Read without the admin (BLE trace only, no client data): `GET /v1/unit/log/recent?app=wiems[&since=<unix s>]`
  (≤ 50, with the first 300 chars), `GET /v1/unit/log/<id>?app=wiems` (`server/src/units.js handleUnitLogRead`).
  A scheduled Claude Code check reads them every hour and starts on the fix.

## v1.21 — no vendor anything (owner: "unlimited minutes; a full bypass of their server, nothing needs their internet")
- The app never talks to WiEMS / WiemsPro servers and needs no internet to train: BLE to the unit only. Its one network
  call is `Report` to **our** server (license.biocode-bg.com), only after a failure, and a failed upload changes nothing.
- The no-start card no longer names minutes or the vendor app (the owner's units are unlimited); the minutes counter
  stays in the trace only.

## v1.23 — also what nobody would notice to report (owner: "automatic, no button, nothing asked of anyone")
Reported by itself as well (the same `Report`, no button anywhere):
- **a crash**: `MainActivity.Crash` (the default uncaught-exception handler) writes `REPORT app crash` + the stack +
  the trace to `files/pending-report.txt` as the app dies; the next start sends it (kept until the server says OK);
- **an error caught in the app's loop** (the tick's catch — the screen goes on, but it is a bug): once per run;
- **a unit seen but not linking**: the 2nd failed link in a row (no answer in 15 s, GATT error, missing service), once
  until a link works.
Together with v1.20 (no start, a refused write, a unit that stops, no answer, a link lost mid-training) every failure
the app can see reaches the server and the hourly check. The logo's long press (share by hand) stays, unneeded.

## v1.24 — everything the unit says, and updates with no tap (owner)
- **Owner: "the problem is the start — see what the unit sends; there usually is a reason".** At the link the trace
  gets the unit's **GATT map** (every service / characteristic with R W w N I); notifications are switched on for
  **every** notifiable characteristic (run first, then battery, status, clock, then the rest of its services — not
  1801), so whatever the unit says is in the trace (`← <uuid> <hex>`). A **snapshot** (`Ble.snapshot`: every readable
  characteristic once, `snap <uuid> <hex>`) is taken at the link (before our first write) and when a failure card
  shows (no start…): the report waits for it (≤ 5 s), writes wait while it reads. So a report holds the unit's state
  as it came, everything it notified during the start, and its state right after the failure.
- **Updates with no tap**: Android installs without asking only for a device-owner app. One-time set-up per tablet
  (a computer with adb, USB debugging on, no Google / other accounts on the tablet — Android refuses device owner
  otherwise): `adb shell dpm set-device-owner bg.xems.wiems/.Admin` (`Admin.java`, a DeviceAdminReceiver with no
  policies). Without it the update still comes by itself, Android shows "Инсталирай" once. Android 12+: the session
  asks `setRequireUserAction(NOT_REQUIRED)` too. `Relaunch` (MY_PACKAGE_REPLACED) opens the app again after an update.

## v1.25 — the link loop of 1.24, and the unit's minutes quota (owner: "the counter must not stop the training")
- **1.24 never linked** (reports 9, 10: "no answer in 15 s", the battery read ~10× a second): `Ble.INFO` was 10, under
  the new `BATT` 45, so the step after the battery read fell back into the notification steps → battery again, for ever.
  `INFO` = 50 now.
- **"02" to `25` = the unit's own minutes quota** (reports 7, 8: 73160 minutes used; the vendor sold 73200; the vendor's
  Dur byte 41 → 73160 + 41 > 73200). The unit, not the vendor server, refuses. `Session.retryDur`: "02" in the
  count-down → stop, arm again with Dur = the session's minutes (≤ 40), then 1; the Dur that ran stays. UnitSim 5c.
- Still "02" after that → the card says it plainly: the counter is at its limit; one link with the vendor's Wiems app
  (with internet) renews it. Truly unlimited needs that renewal decoded: capture (`.pklg`) the Wiems app renewing
  it — the unit's write-only `7764a25c` / `77645cb2` are the candidates — and the app can do it itself.

## v1.26 — a wider bypass of the unit's minutes quota (owner: "more than 40 minutes, until the renewal is found")
`Quota.java` — what the app learnt about one unit, kept per unit (prefs `quota_<mac>`: tight, Dur, verdict), in the
trace and every report header. Layers, each checked against the counter (`7764d000`, read after every stop / re-arm
via `Ble.readMinutes`, also its notifications):
- **Dur ladder** on "02": 41 → the session's minutes (≤ 40) → 1 → 0; the Dur that ran is kept and used first on a
  "tight" unit (one that said "02").
- **Segments**: on a tight unit every unit run stays under a minute — armed again in a pause after 48 s (55 s at the
  latest), its ~4 s count-down given back to the session clock (`Session.rearm` / `segmentCheck`). If the counter counts
  whole minutes of one run, it never moves. The procedure's phases wait for the run; pause / stop drop a re-arm.
- **Verdict**: the counter moved although every run since the last read was < 60 s → segments off for the unit;
  ≥ 3 min of segments with the counter still → "segments work".
- **Self-stop**: a tight unit that notifies "00" by itself is armed again (≤ 3 per start) instead of the pause.
- All Dur refused / a re-arm refused → the quota card. UnitSim 5c–5g (a minute counter, a counter that counts
  anyway, a stop at the quota, a quota gone for every Dur).
Not known yet (the first real trainings will tell, the trace says it): what Dur means to the unit, and whether the
counter counts whole minutes of a run. The real fix stays the renewal (capture the Wiems app renewing it).

## v1.27 — find the unit's quota key ourselves, then the limit is simply gone (owner: "our own engineering, no vendor, nothing in the way of real work")
`Probe.java` — an offline, on-the-unit search for the one write that opens the unit's minutes gate, so the app sends
it at every link and no relaxed cycle or lowered Dur is ever needed again.
- The unit refuses "25" with "02" when used + Dur > bought (used = `7764d000`, read; bought is written by the vendor's
  purchase sync, never in our capture). Two writes would open it — zero the used counter, or raise the bought one — so
  the oracle that settles both is **"does ▶ run after this write?"**, not the counter alone.
- The probe tries a short ordered list of candidate writes to the unit's write-only / counter characteristics
  (`7764d000`, `7764a25c`, `77645cb2`: `000000`, `999999`, byte clears, `ff` fills) and, after each, really **arms the
  unit with every channel at zero current — no output on the body** — and watches the run notify: `01` = that write
  opened the gate (winner), `02` / silence = next. Only when idle and linked; a training, pause or lost link cancels it.
- The winner is stored per unit (`reset_<mac>` = `uuid hex`) and sent once at every later link (`applyReset`), before
  any training; then the unit never says "02", so the 1.25/1.26 fallbacks never trigger. The probe runs once per unit:
  on the first "02" (`wantProbe`), or at link for a unit already marked tight with no stored reset.
- Nothing reaches the vendor or any server except our own report (`Report`): the probe's result (winner / none) and
  the full trace go to license.biocode-bg.com so the hourly check sees which key worked.
- Trace / report header carry the known reset and every probe step. `ProbeTest` (5 scenarios): the winning candidate
  found and saved, every arm at zero current, nothing-opens-it, first-candidate, cancel mid-probe.

If no candidate opens the gate, the app says so and keeps the 1.26 fallback (short runs). The candidate list is the
place to extend once a real unit narrows it down — the trace from the first run names what each write did.

## v1.28 — the quota search runs itself, verifies, and never touches a real training (owner: "no people in the loop, auto-approve what works, instant fallback to the safe path, nothing felt during a training")
The whole decision loop is in the app (the algorithm the owner asked for); a person is never needed, and Claude only
reads the auto-sent reports when asked — no standing cost.
- **Unattended search.** A tight unit with no working key runs the probe on its own, idle and linked (on the first
  "02", and at each later link), skipping candidates already tried (`tried_<mac>`) so it converges and never repeats.
  A definite refusal ("02") moves to the next candidate in ~1.5 s, so a full pass is seconds, not minutes.
- **Auto-approval.** A candidate that makes the unit run ("01") at zero current is the approval — stored as the unit's
  reset (`reset_<mac>`) with no human step.
- **Silent verification before every training.** At each link a stored key is re-applied and re-checked by one
  zero-current arm (`Probe.verify`) *before* the client trains. Still works → ready, nothing shown. Stale → the key is
  discarded and the search restarts; the client never meets a dead key.
- **Instant fallback, training untouched.** The probe only ever runs when the unit is idle; linking ▶ / any session
  activity cancels it at once. If a key ever fails on a real start ("02"), the 1.25/1.26 safe path (shorter Dur, short
  runs) carries that session with no interruption, the key is dropped, and the search re-runs when the unit is next idle.
- **All data to Claude automatically.** Every probe / verify outcome and the full trace go to license.biocode-bg.com
  (`Report`); the report header now carries the current key, whether it is verified, and how many candidates were
  tried — enough to analyse a unit's quota behaviour from the logs alone, on demand.
- Tests: `ProbeTest` (16 checks) — find / save / none / first-hit / cancel, skip-already-tried, verify good / stale,
  and the fast all-refused pass.

Zero output on the body at any point (every arm is all-channels-0). The candidate list is where a real unit's first
logs let us add or reorder strategies — but the loop above needs no change to pick a new winner.

## v1.29 — a working key switches the 1.26 cycles off; segments off by default (audit of 1.26–1.28)
The audit found that a verified key did **not** stop the 1.26 cycles: `Session` never knew about the key
(`MainActivity.knownReset`), `Quota.tight` stays true for good, so a keyed unit was still cut into 48 s runs with a
~4 s re-arm count-down each — exactly what the owner wanted gone.
- **`Quota.keyed`** (not saved — proved again at every link): set by `MainActivity` only when the key is verified on
  this link (probe win / `Probe.verify` ok), cleared when it is discarded. While keyed: no segments, no auto re-arm on
  "00" (a real stop pauses as on any unit), the vendor's Dur 41. `Quota.relaxed()` = tight && !keyed gates the 1.26 layer.
- **Stale key on a real start:** "02" with the key on → `keyed` off, `keyStale` flagged, the Dur ladder starts that
  same session at once (no interruption); `MainActivity` drops `reset_<mac>` and searches again when idle.
- **Segments off by default** (`Quota.segmentsOn = false`): no real log has shown a per-minute counter yet, and they
  are the only layer that re-arms a live training. The counter trace (moves vs. run length) still logs the evidence;
  the switch is kept for an explicit experiment. The cheap fallback (smaller Dur) stays on.
- Removed the unused `Probe.CONFIG`. Tests: `UnitSim` 5h (one run by default), 5i (keyed: vendor Dur, one run, "00"
  pauses), 5j (stale key → fallback Dur, flagged once); 5d/5e switch the segments on explicitly.

## v1.30 — the unit never stops a training by itself (owner: "uninterrupted work — nothing stops, nothing gets in the way during a training")
- **Self-stop "00" after a real run (≥ `SELF_STOP_RUN_MS` = 20 s) → armed again at once, every time**, on any unit,
  with or without a quota key (was: only a tight unit without a key, at most 3 times, then the pause). This covers the
  unit's own Dur running out on a long session and its quota stopping it; the client feels only the unit's ~4 s
  count-down, the session clock goes on. A "02" on that re-arm takes the Dur ladder as at the start.
- A stop **sooner** than 20 s after a (re)start is not a limit (a fault / the unit's own button) → the pause, as before.
- What still pauses, on purpose (safety, not the quota): the unit's current protection (0x8_), no "01" for 5 s, a
  re-arm that never starts, a lost link (kept, paused — never re-started on its own on a body).
- Test: `UnitSim` 5k — a unit that stops itself every minute; the 10 min training finishes with no pause.

## v1.32 — the version always on the screen (owner: "the tablet is not with me — we work remotely")
- Every screen: `v1.32 (33)` small under the logo (`XView.paintHeader`).
- The device list (the first screen after a start, like a splash): a pill at the foot — `XEMS WiEMS <name> (<code>)` and
  what the self-update does (`Updater.state`): checking / последна версия ✓ / downloading / waits for the training to
  end / press „Инсталирай“ / no server; green when fine, red when it failed (`XView.paintVersion`).
- After an update, once: the note „Обновено: 1.31 → 1.32 ✓“ and the pill says „обновена от 1.31 ✓“ (prefs
  `ran_code` / `ran_name`; the trace gets `updated … → …`).

## v1.33 — the server sees which version runs where (owner: "do it" — see the tablet's version from here)
- Each update check also says: the version name, the tablet (`Build.MANUFACTURER MODEL`), the last unit's MAC, what
  the previous check said (`Updater.name / device / unit / said`). Checks: at start, on resume and **hourly while the
  app runs** (was 6 h) — so the last check is also the tablet's last sign of life.
- Server: every `/v1/wiems/update` is kept in `wiems_seen` (no IP; 90 days), read with
  `GET https://license.biocode-bg.com/v1/wiems/seen[?since=<unix s>]` → the last 50 `{ts, code, name, device, unit,
  state, offered, country}`. Apps before 1.33 show there too, with their code only.

## v1.34 — the key search really runs (reports 13–15, 16–17.11)
What the reports showed:
- **The search never got past candidate 1.** At every link (1.30, 1.33): `try 1/10: used counter 7764d000 = 000000`
  → `quota probe cancelled (write to 7764d000 refused)`. 7764d000 is read-only on this unit (GATT map: `RN`), Android
  refuses the write locally, and the probe treated that as "stop everything" — without recording it as tried, so the
  same thing happened at the next link. The other nine candidates were **never** tried on the unit.
- **The unit is now fully locked:** counter 73223 (over the 73200 thought to be its limit), "02" for Dur 25, 10, 1
  and 0 — the Dur ladder has nothing left; only a key can open it.
- The counter is not read live: after 23 min of run (Dur 25, 17.11 09:25–09:48) it still read 73163 at the stop,
  and 73223 at the next link (+60). So "the counter did not move after a stop" is not proof of anything — one more
  reason the segments stay off.
- `776416cb` (config) notifies at every arm: byte 0 `da` → `00`, byte 8 `0c` → `01` (refused) / `02` (ran) — the
  unit's own start state. Logged, not written.

Fixed:
- `Probe.writeRefused`: a candidate whose write cannot go out (not writable) **or that the unit rejects (GATT error)**
  is a definite no → recorded as tried, the next candidate at the next tick. The search goes through the whole list.
- `MainActivity.cancelProbe`: a cancelled search (▶, link lost) keeps what it already tried (`tried_<mac>`), so the
  next idle moment goes on from there instead of starting over.
- Tests: `ProbeTest` 10 — a read-only first candidate is skipped (no arm), the winner #4 is found; with none, the
  search ends with every candidate tried.

## v1.35 — the vendor app has no quota key (decompiled NooFit Pro 1.1.4, 17.11)
The owner provided the vendor APK (NooFit Pro = Wiems Easy, `com.wiemspro.wiemsProEasy`). Decompiled its .NET MAUI IL
(`WiemsProEasy.Models.Aux.DispositivoConectado`). Findings (full table in wiems/PROTOCOL.md):
- **No BLE write renews the minutes quota.** The app only *reads* minutes used (`7764d000` = `uuidMinutosUsados`),
  and runs the whole quota server-side (Cuotas / códigos de activación). The limit is firmware-enforced on the unit.
- `77645cb2` = **`uuidSerieMinutos`** — defined but **never read or written by the app**. It is the vendor's
  provisioning/top-up characteristic; the consumer app never touches it, so its value format is unknown.
- `7764a25c` = **`uuidFirmware`** (DFU) — NOT a quota key. v1.27–1.34 probed it; a stray write there can brick the
  unit. **Removed from the candidates.**
- `7764d000` is read-only — which is exactly why every probe since 1.27 stopped at candidate 1 (1.34 fixed the stop;
  this fixes the premise).

Changes:
- `Probe.candidates()` now targets **only** `77645cb2` (uuidSerieMinutos), at zero current — a clearly-labelled
  experiment, not a known key. The firmware characteristic and the read-only counter are never written.
- Honest status: a real key needs a capture of a vendor top-up (or the firmware). The probe stays safe (zero current,
  idle only) and may still surface a win if the format is simple; otherwise the unit only runs once the vendor tops it up.
- Tests: `ProbeTest` updated (refuse-by-value); 20 checks pass.

## v1.36 — broad quota-key sweep on uuidSerieMinutos (after the 1.35 live test)
Report #18 (1.35, real unit): all 6 crude values on `77645cb2` still got `02`, **except** the 2- and 4-byte all-FF
writes, which made the unit go **silent** instead of refusing — a hint the real shape is a binary integer. v1.36
widens `Probe.candidates()` from 6 to 23 (the 6 are kept first and skipped as already-tried): binary LE/BE ints of
3–4 bytes with sane-large values (999999 / 100000), ASCII numbers of several widths, BCD, zero-resets, one
command-prefixed form. All on `77645cb2` only, zero current; firmware char and the read-only counter are never
written. Still a guess, not a known key — if the unlock is a signed/per-device token none open it. New helpers
`Probe.le/be(value,width)`. Tests unchanged (ProbeTest 20, dynamic candidate count).

## v1.47 — the automatic zero-current shape self-test (owner, 2026-12-28)
Report #63 (1.46) was **again** a 7 Hz / 20 s-work program refused with `02` — the trainer kept launching low-Hz
programs and never the vendor-proven 80 Hz / 4 s, so we still could not isolate WHICH part of the shape the unit
rejects (the low frequency, the long work phase, or their combination). The owner's call: don't depend on the trainer —
the app should test the unit itself.
- **What it does.** On the **first link** to a unit (and once after each app update — prefs `selftest_<mac>` = the app
  `versionCode` that last ran it), the app automatically drives the unit through four program shapes and records
  whether it ran (`01`) or refused (`02`) each, then logs the 2×2 + a one-line cause and **sends the report by itself**.
  The trainer only sees a note ("Автоматична проверка на модула… не пипай ~20 с"); a `▶` tap cancels it and starts the
  training at once.
- **Zero current, always.** Each shape is armed with the vendor's **exact double-arm recipe** (so `02` means the shape,
  not the start sequence), but **no `levels()` is ever sent** — the only currents written are `WiProto.zero()`. The
  state stays `IDLE` (no clock, no training); the trainer's program, strength and zones are left untouched.
- **The 2×2 (rest held constant at 5 Hz / 100 %, only the program bytes change):** `80 Hz · 4 s` (vendor control),
  `80 Hz · 20 s`, `7 Hz · 4 s`, `7 Hz · 20 s` (Кардио). From which ran, `SelfTest.conclusion()` names the cause: the long
  work phase, the low frequency, their combination, or — if even the vendor shape is refused — the connection / unit.
- **Code.** `SelfTest.java` (orchestrator: the shape list, the 2×2 verdict, the summary) drives `Session`'s real start
  machinery via `Session.selfTestShape()` / `takeSelfTestVerdict()` / `endSelfTest()`; `MainActivity` arms it on link
  (idle, run-notifications on), ticks it, and on done logs the summary + `autoReport("shape self-test")`.
- Tests: `wiems/app/test/run.sh` 94 + 92 + 65 + 20 green (`UnitSim` test 12: a shape-limited sim unit — the self-test
  isolates the long work phase, and separately the low frequency; output stays at 0; no fault).
- **Not verified on the unit yet** — awaiting the next field report (#64), which will carry the 2×2 and the cause.

## v1.46 — "02" is not a counter: drop the minutes-quota story and the Dur ladder (owner, 2026-12-23)
v1.45 added the vendor's `currents=0` keep-alive (good — the protocol mirror), but it kept telling the user the unit's
**minutes counter** had hit its limit and kept running the Dur ladder (41 → 25 → 1 → 0). The owner's own **Apple
sysdiagnose** of the vendor app starting this unit (decoded with `wiems/pklg_att.py`) settles it: the vendor **never
writes** a quota characteristic (`7764a25c`, `77645cb2` untouched), the counter `7764d000` stays **frozen** the whole
session and the unit runs (184× `01`). So `02` is **not** a minutes/counter limit and there is **no activation packet** —
the v1.25–1.42 quota saga chased a wall that is not there. Fix (on top of v1.45's keep-alive):
- `Session.start()` always uses the vendor's Dur (41); the "tight → smaller Dur" path is gone, so a stale
  `quota tight · Dur 25` in a field tablet's prefs no longer arms a non-vendor program.
- On `02`, `retryDur` re-arms with the vendor's **own recipe (same Dur 41), up to `RELATCH_TRIES` (2)** times, never a
  shrunk Dur; if it still refuses, an **honest** no-start card ("модулът не прие старта (код 2) … това НЕ е лимит на
  минути"), and the retired probe is **not** re-armed from it.
- `Quota` / `Probe` stay (still unit-tested) but the live start path no longer drives the ladder, the segments or the
  key probe.
- Tests: `wiems/app/test/run.sh` 94 + 86 + 65 + 20 green (`UnitSim` 5c/5g rewritten, 5d/5e/5j retired).
- **Verified on the unit (report #62, 2026-12-23):** 1.46 ran on the Lenovo — the honest card showed (no "брояч" claim),
  the two re-arms stayed at Dur 41 (no ladder). The residual `02` is now pinned to the **program shape**: the refused
  start was the **Кардио** mode (`29 07 14 0a` = 7 Hz, 20 s work), while every vendor-confirmed start on this unit is
  84–92 Hz / 4 s work (`wiems/PROTOCOL.md` "Report #62"). The unit accepts every arm write and refuses only the run, so
  it is a unit-side limit on low-Hz / long-work programs, not an app bug. Next test: run **Мускули** (80 Hz) on the
  tablet — if it starts, the Кардио shape is the cause; then narrow (7 Hz vs 20 s work) with a vendor capture before
  touching the Кардио table (evidence-first).

## v1.45 — currents=0 keep-alive through arm + count-down (owner's capture finding, 2026-12-23)
Reports 52–61 (on-terrain Lenovo TB-8505F) showed 1.44 running many sessions, then refusing every start with "02"
again — and the app still mislabelling it "броячът на минути". The owner decoded a fresh iPad sysdiagnose (28–29.11)
with `pklg_att.py` and found the real difference: **the vendor keeps writing a zero-current frame (`966e06c6`
/ 0x002e) roughly every 0.5 s through the arm phase and the count-down; our app went silent after the arm block, so
the unit aborted the start.** (The quota reading is a red herring: the vendor runs with the `7764d000` counter
frozen and never writes the "quota" characteristics.) Fix: `Session.tick` now sends `WiProto.zero()` every
`KEEPALIVE_MS` = 500 ms while `wi` is WI_ARM or WI_COUNT — but only when the queue is idle (`out.isEmpty()
&& !inflight`), so it never disturbs the arm / "25" writes. Zero current throughout — no output on the body. Honest
caveat kept in the trace/commit: on the two starts in the capture Claude decoded, the count-down had ~4 s quiet gaps
yet still ran, so this is the best lead from the owner's analysis, confirmed by the on-terrain Android, not proven
from Claude's own read. Tests updated for the extra keep-alive zero (AppTest), green (94+97+65+20).

## v1.44 — retire the quota probe (it was the phantom second start) (owner, 2026-11-28)
After 1.43 the unit started, but the owner heard it "start twice": a ready-beep + a start the moment the training
screen opened (no impulses), then a second start on ▶ where the strengths work. Cause: the unit is still marked
"tight" in prefs from the 1.25–1.42 era, so **on every link the quota key probe ran and armed the unit with "25" at
zero current** — a real start the unit beeps for, with no output. Since capture 2 proved there is no quota wall
(v1.43), the probe is pointless and this was its only visible effect. Fix: at link the unit is never marked tight,
`knownReset` is dropped and `wantProbe` / `wantVerify` stay false — the probe and verify never run, so the only start
is the owner's ▶ (the clean double-arm), exactly one ready-beep, as the vendor app does. The `Probe` / `Quota` classes
stay in the tree (still unit-tested) but are no longer triggered from a link.

## v1.43 — the real cause: the start sequence, not the minutes (vendor capture 2, 2026-11-28)
A BLE capture of the **vendor's own iPad app starting this exact unit** (`wiems/PROTOCOL.md` "capture 2") settled it:
the unit **ran** — 184 "01" notifications, no "02" ever — with its minutes counter frozen at **73226**, i.e. *above*
the 73200 the whole v1.25–1.42 quota saga assumed was a hard cap. So "02" was never the minutes quota. The 17 versions
of quota workarounds (Dur ladder, segments, the `77645cb2` key probe) were chasing a wall that is not there.
- **What the vendor does that we did not:** it arms the unit, **waits ~1.5 s, arms the SAME block again, and only then
  sends "25"** (capture 2: program/rest/widths/currents at t≈25.7 s, again at t≈27.6 s, "25" at t≈28.0 s, "01" at
  t≈32 s). Our app sent the arm block once and "25" ~250 ms later; the unit refused that with "02" in ~40 ms (a
  "program not latched / not ready" reject, which we had misread as the quota).
- **Fix:** `Session` now mirrors the vendor — `WI_ARM` sends the first arm block, `tick()` sends the second block +
  "25" after `ARM_GAP_MS` (1.5 s), on the initial start, on a re-arm and on the "02" fallback. Zero current
  throughout (no output on the body). The Dur ladder / probe stay as a harmless fallback but should never fire now.
- Tests: `wiems/app/test/run.sh` (94+97+65+20) green; `AppTest` golden sequences updated to the double-arm, `UnitSim`
  budgets widened for the ~1.5 s settle.

## v1.42 — the hold covers a full pass (report #40, 17.11)
Report #40 (1.41) proved the 1.41 hold works: 13/23 candidates tried in one link (was 1-2), all refused ("02"), none
opened the gate — the 20 s ran out mid-candidate 14, the real start fell back to the Dur ladder (refused too, unit
still fully locked). Timed from the report: ~1.95 s/candidate, so a clean 23-candidate pass is ~45 s.
`PROBE_HOLD_MS` → 50 000 ms, enough margin for a full fresh pass in one hold; a second ▶ still escapes it at once,
any time. If this full pass still finds no winner (candidates 14-23 are still just guesses — ascii / BCD / a
command-prefixed form — the vendor app itself never writes this characteristic, confirmed in 1.35), the unit has
nothing left to try and the Dur ladder stays the only fallback until a real vendor top-up capture narrows the format.

## v1.41 — the quota search gets a fair chance before a real start (report #39, 17.11)
Report #39 (1.40): the probe ran at all — a sign-in into the owner's own WiemsPro account, baked into every build
(1.40, encoded, no build secret), then v1.27's search — but got only to candidate 2/23 before the owner's own ▶ tap
cancelled it 2 s after the link (as it always does: `MainActivity` cancels the probe the instant the session leaves
IDLE). So the search has never converged on this unit; every real link restarts near candidate 1, and the Dur ladder
(41 → 20 → 1 → 0) is the only thing that ever ran to its end — all four refused ("02"), the unit fully locked
(counter 73223, vendor sold 73200).
- **First ▶ on a fresh, unexhausted search holds the real start** up to `PROBE_HOLD_MS` = 20 s and lets the probe run
  instead (note: "Търся начин да заобиколи лимита на модула… ще стартира до N с"); the search finishing (win or
  exhausted) or the 20 s starts the real training at once. A **second ▶ during the hold** cancels the search and
  starts right away — the owner is never made to wait twice, and never more than once. Once a unit's search is
  exhausted (every candidate in `tried_<mac>`) or a key is found, `probe.start()` returns instantly and this never
  holds again.
- Login (entrenador returned "Login not allowed" for 1.40 — a version-gate on the vendor side, not fatal: the app
  never depends on that call) and the quota search are independent; the WiEMS unit itself never needs the internet.
- Tests: `wiems/app/test/run.sh` (93+97+65+20 checks) green with the change; no new BLE write, every arm still at
  zero current.

## v1.37 — the self-update retries a failed install by itself (owner: the client tablet must update with no one there)
Reports #17/#22/#27/#28/#29: the install reaches the installer, then fails with **status 3
`INSTALL_FAILED_VERIFICATION_FAILURE`** — the device's package verifier (Play Protect) rejects it, a **transient**
failure (it hit 1.35 too, yet 1.35 eventually installed on a later attempt). The old updater stopped on failure and
needed a manual app restart to try again. v1.37 keeps the downloaded APK and **re-arms the install automatically**
(`Updater.scheduleRetry`, up to `MAX_INSTALL_TRIES`=6, every `RETRY_MS`=90 s), so the tablet keeps trying until the
verification passes — no person at the tablet. A fresh version resets the retry count; on success the app is replaced
and relaunches as before. (Note: this helps from 1.37 onward — 1.37 itself still lands via the current flaky path, so
it may take a few auto-checks the first time. A guaranteed one-time fix is disabling Play Protect "Verify apps" on the
tablet, or making the app device owner: `adb shell dpm set-device-owner bg.xems.wiems/.BootReceiver`.)

## Build / test
```
sh scripts/build-wiems-app.sh     # → wiems/dist/xems-wiems.apk (committed); version in wiems/app/VERSION
sh wiems/app/test/run.sh          # session ops (golden) + screenshots of the real XView at 1280×800 (Java2D shim)
```
dx-safe Java (no lambdas / anonymous classes — the build refuses a `$1` class). Bump `wiems/app/VERSION` on every change.

## Not verified yet
On the Lenovo itself and with the real unit (as for the XEMS driver: strength scale, the unit's behaviour on a lost
link — `docs/xems-wiems.md` "First test").
