# Bodytech suit in XEMS — plain training (1.1.351-ai)

> «Модулация» (passive 1–2 kHz procedures, only in the automatic mode for a client on a bodytech suit, 1.1.372):
> `docs/xems-modulation.md`. The test mode, the impulse test and the Australian / Russian currents are gone (1.1.372).

A bodytech suit (EMSFIT 5.1 hardware, BLE service `FE50`, name `EMS08-…` / `TZLJ…` / `ADT…`) trains from the stock XEMS
row: same screen, same ＋/− and sliders, same programs, ramp, double impulse, timer, battery, reconnect.
**Not covered on purpose:** music sync, pulse (band) control, Auto mode, Smart Session (AI) — only the plain training.
Protocol: `bodytech/PROTOCOL.md`. Probe app (hardware tests): `bodytech/probe/`.

## How it works
Everything the row says to its suit already goes through one place: `CommandSender` → `BleDeviceManager.write(device,
frame, cb)`, the XEMS frame `0x53 | len | cmd | pdu | sum`. For a bodytech suit that frame is turned into bodytech
frames and written one at a time (each after the ACK of the one before); the callback fires after the last, so the
row's own pacing (`isBusy`, SoftRamp, safety limits, reconnect) works unchanged.

| piece | where | job |
|---|---|---|
| `BtTranslator` | `branding/java/src/…/bodytech` | pure logic, one per suit: XEMS cmd → bodytech frames (tested offline) |
| `BtBridge` | same | glue: which suit, frame queue + ACK pacing, SYNC keep-alive, battery reply, fast link |
| `BtSettings` | same | the owner's map (SharedPreferences `xems_bodytech`) |
| `BtSettingsSection` | same | Settings → "Костюм bodytech": the map, waveform, strength scale |
| `BtProto` | same | frame encoders (verified byte for byte against EMSFIT) |
| `scripts/apply-bodytech.py` | build | installs the smali + 6 hooks + the Settings card; `verify-bodytech.py` checks them |

Hooks: `BleDeviceManager.getConfig` (FE50/FE51 for a bodytech suit), `BleDeviceManager.write`,
`CommandReceiver.onReceiveData` (battery), `CommandSender.sendDuration / sendActivePause / sendPause` (which phase:
main / second impulse / pause), `SettingFragment.onCreateView` (Settings card).

Which suit: its advertisement lists service `FE50` (XEMS suits list `FFF0`); else the vendor names; a suit seen once as
bodytech is remembered (`xems_bodytech_suits`).

## Translation (XEMS → bodytech)
| XEMS | bodytech |
|---|---|
| cmd 1: 10 sliders (`buwei`) | kept; applied by the cmd 3 that always follows it (one coherent step) |
| cmd 3 flag 1: Hz, width (pdu[4]·50 µs) | per working channel: Hz register, width register (only when changed) |
| strength of slider *s* | channel *c* with `slider(c) = s`: `strength × global gain × channel gain`, ≤ 99 % |
| channel works | its strength > 0 → bit in the SEL mask (written last) |
| pause (cmd 3 flag 0) | SEL all off |
| start (F1) / pause or stop (F2) | run gate open / closed: closed = SEL off + every strength 0, and a cmd 3 (a parameter change re-sends the impulse) only keeps its values (1.1.354) |
| stop (TrainItem.reset) | `BtBridge.reset`: off, strengths 0, the full program again (as at connect; skipped when the suit never ran since) |
| second impulse (`sendActivePause`) | channels set to "Основен" are silent, "Втори" work; Hz = pause Hz |
| battery (cmd 5) | STATUS query; the reply becomes the percent the row shows |
| — | first command after connect: SEL off, battery init, RESET, per-channel program, SEL off (≈ 3 s) |
| — | SYNC 6 s every 4.5–5 s while the link is up (the suit's watchdog) |

The suit's own cycle is programmed as one continuous burst (T1 = T3 = T4 = 0, T2 = 100 s): the tablet runs
impulse / pause / ramp itself (SoftRamp), as it does for the XEMS suit; every phase is a SEL / strength change.

**Channels stay on (owner, 1.1.450; Settings → Костюм bodytech → «Каналите остават включени», on by default).**
Owner: a hard knock for a fraction of a second at the start of every impulse — after a pause and at the switch to
the 2nd impulse alike, also while a ramp rises — then the strength settles; EMSFIT does not have it, and slots off
only eased it. The tablet's values were already smooth (ramp from 1, strengths written before SEL), so the suspect
is the switching itself: XEMS turned the channels off at every pause and on again at every impulse (and on a ramp,
as each channel rose from 0, with slots also the re-laying SEL off / on), while EMSFIT switches them on once and
lets the suit's cycle run. Now every mapped channel is switched on once per start (`BtTranslator.reconcile`,
silent ones at strength 0), a pause is strength 0 (`quiet`; probe 0.4: strength 0 with SEL on is silent), the 2nd
impulse only changes Hz / strengths; slots are laid only at that start (a Hz change keeps the channels on — the
places may then meet). Pause / stop from the row (F2), the keep-alive cut and a link drop still switch all off.
Off = as before. Not yet confirmed on a person.

**Two impulses: a late first impulse (owner, 1.1.452).** With the double impulse on, the pause was fine but impulse 1
came up late after impulse 2: the suit lets a running channel take a new Hz only later (its period), and the double
impulse changes Hz on live channels at every switch (85 → 8 Hz and back) — the pause never does. Now a switch that
changes the Hz of a running channel restarts it: SEL off for those channels → their Hz → SEL on (`BtTranslator.reconcile`,
`restart`). Probe 0.6 showed SEL restarts a channel on its register values. A switch with the same Hz (pause, a ramp)
does not restart. Not yet confirmed on a person.
- **1.1.453 — the holes.** Owner on 1.1.452: random gaps without impulses with two impulses. 1.1.452 took the
  channels out of SEL *before* their Hz / strength writes, so they were silent for the whole command (≈ 17 frames at
  25–90 ms per ACK = 0.5–1.5 s, a different length every time). Now the registers go first and the SEL off → on are the
  last two frames, back to back (one ACK apart).

## Owner's settings (Settings → Костюм bodytech)
Per channel C1–C8 (▲ ▼ moves the channel in the sheet; the sheet is two columns, four channels each):
- **name** (free text, up to 24 characters; empty = "C<n>");
- **slider** (muscle) or "Няма" — several channels may share one slider;
- **works in the impulse**: both / main / second. With the double impulse on, a channel can work in the main one only,
  in the second only, in both, or (slider "Няма") in none;
- **Параметри ▾**: strength % of this channel on top of the slider (0–150), pulse width µs, Hz of the main impulse and
  Hz of the second impulse. "Авто" = as the program says. Width and Hz can only **lower** the program's value
  (main limits of `docs/xems-safety-limits.md` stay upstream).
Global: waveform (the suit's own / square / sine / trapezoid) and a strength scale 50–150 %.
Defaults: EMSFIT labels and the nearest slider — C1 Кръст→Кръст, C2 Седалище→Седалище, C3 Рамене→Трапец, C4 Среден
гръб→Гръб, **C5 Ляв крак** (front-thigh slider), C6 Ръце→Ръце, **C7 Десен крак** (back-thigh slider), C8 Корем→Корем.
"По подразбиране" resets everything.
- **The legs (owner, 1.1.376):** on bodytech EMSFIT's "Гърди" (C5) and "Бедра" (C7) are the left and right thigh (each
  front + back). Each leg has its own slider: the row's front-thigh slider drives the left leg, the back-thigh slider
  the right one, and on a bodytech row their percents read **"Л 45%" / "Д 45%"** (`PartLook.legTags` ←
  `BtSettings.rowTag`: the tag comes from the channel names — "Ляв…" / "Дясн…" — so renaming or swapping in the
  settings moves it; mixed or other names = no tag). The muscle icons above are shared by every row and stay.
  A tablet that still holds the old untouched C5 Гърди→Гърди / C7 Бедра→Предно бедро is moved once on load
  (`BtSettings.legs`); an owner's own map is not touched. Which leg is C5 is still to be confirmed on a person.
- **Equal legs (owner, 1.1.377):** a program that gives front and back thigh different values would give the two legs
  different strengths, so on bodytech the legs get **the same strength — the higher of the two** (`BtTranslator.legValue`;
  the row's two leg bars and texts show it, `PartLook.legs`). A hand on **one** leg (its bar, or ± with only that leg
  picked — one slider changes alone) sets that leg to the finger's value and keeps the other where it is; from then on
  each leg is its row value × its own factor, so a program step or ± moves both in proportion and 0 stays 0. Stop
  (`reset`) = equal again. A program step that happens to change exactly one leg and nothing else reads as a hand.
  The second impulse's (yellow) look is not redrawn — the suit still gets the equal value.
- **Whole left / right legs, no chest, no calf (owner, 1.1.379):** bodytech has two whole legs on separate electrodes —
  no front / back thigh, no chest, no calf. Everywhere in the bodytech interface the front-thigh slider is **"Ляв крак"**
  and the back-thigh slider **"Десен крак"** (`BtSettings.SLIDERS`; channel names too — the 1.1.376 "Ляво / Дясно
  бедро" are renamed once on load). Chest and calf (`BtSettings.hidden`) are not offered in the settings, cannot be
  set, and a channel still on one of them moves to the free leg (`BtSettings.legs`).
  - **A bodytech row:** the chest and calf columns are hidden (INVISIBLE, so the columns stay under the shared header);
    the two leg columns carry Л / Д (`PartLook.columns`).
  - **The header** (muscle icons + labels above all rows, `PartLook.header`): when every row on the screen with a suit
    runs a bodytech one, chest and calf go and the leg columns read "Ляв крак" / "Десен крак" with the same leg icon.
    Any XEMS suit on the screen → the stock header (its rows need front / back thigh).
- **«Крака» — the channel of each leg (owner, 1.1.386):** on top of the sheet, "Ляв крак" | "Десен крак", each a row of
  chips C1–C8 (one tap) and ▶ (hold = feel that channel). The picked channel takes the leg's whole role — slider, name,
  impulse, own strength / Hz / width / waveform, place in the sheet — and gives its own role to the channel that had the
  leg (left ⇄ right is a plain swap; no muscle loses its channel; `BtSettings.setLegChannel`). The row's Л / Д tags and
  the equal-legs rule now follow the **slider** (front thigh = left, back thigh = right, when a channel is on it), no
  longer the channel names — a renamed leg channel stays a leg (`BtSettings.rowTag`).
Changes are saved at once and used by the next command the row sends.

## Test of a channel and the left → right order (1.1.346)
- **▶ on each channel card (hold)**: only that channel works, at the test level (1–30 %, start at 1–3 %), so the owner
  feels which muscle it is and names / maps it. Release, close the sheet, or 1.5 s without a renewal = off. Refused while a
  training runs on the suit. The suit must have been connected from Тренировка before (the bridge knows it from its first
  command); the sheet says "no suit" otherwise.
- **Подреди ляво → дясно** sorts the channels by where their slider sits in the training row (calf, front thigh, back
  thigh, glutes, abs, lower back, back, trapezius, chest, arms); channels without a slider go last. The slider chips of
  every channel are listed in the same order.
- The training row's header icons are shared by all rows and stay the XEMS muscle icons: a channel appears under the
  slider (icon) it is mapped to. The channel names are the owner's labels in this sheet.

## Feel a channel (1.1.372)
The same sheet has one line on top: hold **▶** on a channel and the plain impulse (85 Hz, 360 µs, the owner's waveform)
runs on that muscle at the chosen level (chips 1–30 %, − / + up to 99 %) — to find which electrode is which
(`BtTest`). The free impulse test (Hz 1–10 000, width, bursts, STEP_NOR gain, the plain / Australian / Russian
protocols, 1.1.347–1.1.361) was for choosing what to work with and is removed (owner, 1.1.372).

## Full parameters from the row's gear (1.1.350) — no limits
The gear on a bodytech row offers two things: **Настройки на програмата** (stock) and **Пълни параметри**.
"Пълни параметри" (`BtFull`) sets, for the selected channel, separately for the **main** and the **2nd impulse**: Hz
(1–1000), width (50–511 µs), waveform (square / sine / trapezoid / trapezoid 2 / "Авто" = the global one), plus the channel's
strength (0–300 % of the slider, ≤ 99 % on the suit). "Авто" = as the program says. Chips for quick values, − / + with fine
steps low and coarse high, "Копирай на всички канали", "Върни на Авто".
- **"Без ограничения" (on by default)**: the owner's per-channel Hz / width rule in the training exactly as set, whatever
  the program or the XEMS limits say (they act on the XEMS values, the translator applies these after them). Off: they can
  only lower the program's value (the old rule).
- The waveform is sent per channel when the impulse changes (main ↔ 2nd) and put back to square when a channel returns to "Авто".
- Not limited by the app anymore: only by the suit's own ranges. The effect on the body of > 120 Hz, wide pulses and the
  waveforms is the owner's to judge (start low).

## What bodytech has that the XEMS suit has not (and what is used)
| bodytech | used |
|---|---|
| Hz, width, strength, waveform are registers **per channel** (XEMS: one Hz / width for all) | per-channel width, Hz (main / 2nd), strength; waveform global |
| 8 independent channels on a SEL mask | per-channel "works in main / 2nd impulse / none" |
| the suit can run ramps and pauses itself (T1–T4, int / width steps) | **not used**: effect unproven on a person; the tablet's SoftRamp does it |
| no feedback except battery | the held channel test is the only way to learn the muscle map |
| 8 channels, not 10 sliders | owner's map; several channels may share a slider |

## Safety
- Strength ≤ 99 % per channel, a channel is on only when its slider gives it strength, width 50–511 µs.
- Upstream limits (`docs/xems-safety-limits.md`, `XemsGuard`) act on the XEMS values before they reach the translator.
- An output nobody renewed for its phase length + 3 s is switched off by the keep-alive tick (impulse → `pulseContinue`,
  second impulse → `pulsePause`, never longer than the time left).
- Any write failure or a new GATT connection: state forgotten, next frame is SEL all off, then the program again.
- If the app dies, SYNC stops and the suit's watchdog should stop the output — **not yet measured** (probe step "Watchdog").

## Not verified on a person yet
1. That T1 = T3 = T4 = 0 with T2 = 100 s really gives a steady burst (suit register semantics).
2. Strength feel: XEMS % → bodytech % is 1 : 1 × gain. Start at low strength (or gain 50 %).
3. The watchdog stop time without SYNC.
4. Phase switch speed with the double impulse (each change is a few frames at ≈ 30 ms).

## Tests
`bash bodytech/xems/test/run.sh` (translator + settings, JVM) · `bash bodytech/probe/test/run.sh` (frames vs EMSFIT) ·
`python3 scripts/verify-bodytech.py` after a build.

## What still limits (not the app)
Strength 99 % (the suit reads 100 as 0) · Hz ≤ 1000 (above it a 511 µs pulse is longer than the period — the output turns into
a steady current) · width ≤ 511 µs (the vendor's encoder: a longer value falls back to 160 µs). Everything else is the owner's.

## Second impulse without limits (1.1.353)
On a bodytech row the second impulse is not capped: any Hz (also ≥ main, stepper to 1000 in the parameters dialog), strength as set, also at main strength 0. `SafeGuard.free2(item)` (MAC is bodytech) → `SafeLimits.apply(…, free2)` / `pauseSend(…, free2)`; `BtGear.freeSecond` lifts the `PauseSetting` stepper. XEMS suits keep ≤ 10 Hz.

## Own device names (1.1.353)
Device list (both connect dialogs): long-press a row (or tap its "i") → own name; `bodytech/DeviceAlias`, tablet only (`xems_device_alias`, by MAC), never synced. Hook: `scripts/apply-device-alias.py`.

## Sound signals (1.1.360)
`BtBeep`, tablet speaker, bodytech suits only. Start (F1 opens the gate) = one long HIGH tone (1319 Hz, 400 ms);
pause (F2, the row's stop button) = one long LOW tone (880 Hz, 400 ms); stop (TrainItem.reset after a run, the suit
is reprogrammed) = the low tone twice as long (800 ms); link problem (a write refused, or the link gone while started;
at most every 5 s) = three short low tones. Bell-like: sine + soft 2nd / 3rd harmonic, 8 ms attack, exponential decay
(a square wave was tried and was unpleasant). One PCM buffer on an AudioTrack.

## Start waits for the program (1.1.371)
Programming the suit (connect, stop = `TrainItem.reset`, a new link) is ~108 frames ≈ 3 s. ▶ pressed meanwhile used to start
the row's clock at once while the frames still queued, so the first impulse was lost (or its rise ran out unseen).
Now `BtLoad.hold` (hook: `TrainItem.start` start) holds the start: the row shows "Зареждане на програмата… N %"
with a bar (`BtLoad.mark`, hook: `TrainViewHolder.updateUI` end) and the training starts by itself when the program is
in. ▶ again keeps waiting; stop (`BtBridge.reset`) calls the wait off; so do a lost link and 20 s.
`BtBridge.loadPercent(device)`: the program batch is marked when queued (`BtTranslator.programmed()` turned true) and
ends with a marker item; frames ACKed / in all = the percent. XEMS suits never wait.

## Pulse slots (1.1.380; on by default since 1.1.382, Settings → Костюм bodytech → «Разделени импулси»)
The suit has no galvanic isolation. Owner, on a person:
- channels pulsing **together** (switch off; as before 1.1.380): a strong channel leaks hard into ONE electrode of its
  neighbour — the one of opposite polarity at that moment — and jumps to far electrodes, the other electrode gets none;
- channels in **slots** (switch on): the leak is weak and even on both electrodes of the neighbour — preferred.
(1.1.381 kept them together on the reading «together = less leak»; the owner then saw where the leak went and asked
for the slots back.)
With the switch on, BtTranslator.reconcile:
- all working channels get one Hz (the lowest any of them is held to); at every impulse start (pause = SEL off), a
  new Hz or a channel added / dropped, one SEL starts them, then channel k of n runs slower by d_k µs for 2 s
  (`startSlide`, d_k = off·P / (2 000 000 − off), off = k·P/n) and so falls k/n of the period behind the first;
  `BtBridge.SlideAnchor` starts the 2 s when those frames are ACKed, `SlideEnd` puts the channels back on the plain
  period (fastest first). Same period on the suit's one clock keeps the places (probe 0.7: 62 s clean, a strength
  write does not move them); laid again every impulse;
- below 30 Hz (2nd impulse ≤ 10 Hz) no slots — pulses that rare hardly meet;
- **equal slide time for every channel (1.1.455):** the slow frames go C2 → C8 one ACK apart; the 2 s now start at the
  ACK of the first of them (`BtBridge.write` splits the command there, `takeSlide()[2]` = how many slow frames) and the
  frames back go in the same order C2 → C8 (`stopSlide`). Before, the 2 s started after the last slow frame and the
  frames back went C8 → C2, so C2..C7 stayed slow 2–12 ACKs too long — off their place by ≈ 270–550 µs at 31 ms per
  ACK and by more than a whole place (1 470 µs at 85 Hz, 8 channels) at ~90 ms: the places could meet again;
- not proven: that one SEL from all-off starts the channels in step (probe: twice yes, twice no) — if not, the places
  are random for that impulse.
Tests: `bash bodytech/xems/test/run.sh` (BtTranslatorTest «slots: …»).

## Phase of every command; the second impulse's setup (1.1.386)
Owner: after the double impulse was switched on, a pause of over 3 s came before the first impulse and that impulse
was cut short; legs and channels sometimes misbehaved at the switch between the impulses. Three causes, all fixed:
- **The phase went with the queue, not with the command.** `BtBridge.phase` (hook: start of `CommandSender.sendDuration /
  sendActivePause / sendPause`) set the translator's phase at once, but CommandSender writes its queue later, one command
  after the other — and a bodytech command is many frames, so at a phase switch the last ramp step of the phase before
  was often still queued and went out as the new phase (other channels, Hz, the leg "hand" detection, the off-time).
  Now every queued command keeps its phase: `BtBridge.tag` (hook: `CommandSender.sendCommend`, by the pdu's identity)
  and `BtBridge.sending` (hook: `CommandSender.writeCommend`) gives it to the translator when that command is written.
- **The keep-alive cut the second impulse.** It switches off an output not renewed within its phase + 3 s; a second
  impulse counted the *pause* length — but the setup (`DoubleImpulse`, 1.1.383) sends it in the ON phase too, so a
  long ON phase lost it mid-way (silence). Now the limit is the longer of impulse / pause.
- **The setup ended mid-phase.** While the double impulse's setup lasts (from the tap until 5 s without an action), the
  suit gets the second impulse only — felt as a long pause; then the row went on in whatever was left of the phase, so
  the first main impulse was its remainder. Now the end of the setup (and a tap back to the plain pause) starts the ON
  phase afresh — the whole main impulse with its rise, the row's clock with it (`TrainItem.xemsRestartPulse`, added by
  `scripts/apply-double-impulse.py`; `DoubleImpulse.resume`). Taken away elsewhere (⚙, mode, Smart) → as before.

**No program load after a change (unlike EMSFIT).** EMSFIT runs the impulse / pause / ramps on the suit's own T1–T4
cycle, so every change other than strength needs RESET + the whole program (its "loading"). XEMS keeps that cycle as
one 100 s burst and times every phase on the tablet; Hz, width, waveform and strength are per-channel registers written
live (probe 0.6: a write does not restart the channel). The program is written only at connect, stop and a new link
(`BtLoad`, ~3 s) — nothing else needs it.

## Double impulse on time: the link, not the suit (owner, 1.1.460)
Owner: with impulse + pause all fine; with two impulses one runs into the other's time or starts late.
**Root cause — the link's throughput.** One 8-byte frame per write ACK (≈ 31 ms HIGH priority, ≈ 90 ms BALANCED), one
register per frame. A plain pause is cheap (strengths 0 or SEL off), but the switch to the other impulse writes, per
channel, Hz (+ width / waveform) and strength, then the restart SEL: ≈ 18–26 frames = 0.6–2.3 s. The tablet ramp
(SoftRamp) sends a step whenever the link is free — 8 strength frames each — so the link is always full and the
switch first waited for the ramp step on the link, then the channels changed one after another over the whole
command; the next rise stalled on the busy link (`STALL_MS`), so the late tail ate into the next phase. Fixes:
- **The switch never waits for a ramp step:** `BtBridge.tag` sees a command of the other phase queued →
  `Dev.preempt()` drops the strength frames of the training command still queued (marked by `write`, `Item.dropCh`),
  answers that command at once and `BtTranslator.lost(ch)` makes the switch rewrite those strengths. Never during a
  program load; Hz / SEL / slide frames are never dropped.
- **The impulse that ends stops first:** `reconcile` writes every lowered strength before any Hz / width frame.
- **«Плавно нарастване и спад»** (Settings → Костюм bodytech, `BtSettings.ramp`, default on): off = no tablet ramp on
  this suit (`SoftRamp.rampMs` → 0, also the 0.3 s safety rise and Smart / Auto's) — hard, exact switches and a free link.
Tests: `BtTranslatorTest` «switch: …», «lost: …». Not verified on a suit yet.

## The switch as EMSFIT starts the suit (owner, 1.1.461)
Owner after 1.1.460: still a dead pause, no impulse felt — **at the return to impulse 1**. So it is the Hz going UP on a
running channel: the period register goes from the 2nd impulse's long period (8 Hz = 125 000 µs) to the main one's short
one (85 Hz = 11 764 µs). Most likely the channel's period counter is already past the new value, does not meet it and
runs on until it wraps (20-bit register: up to ≈ 1 s, or longer) — no pulse meanwhile. Going down (main → 2nd) never
has it, nor does a plain pause (no Hz write), nor the slots' slide (period a little longer). 1.1.452–1.1.460 wrote the
new Hz on the running channel and only then SEL off → on, which did not cure it.
Now (`BtTranslator.reconcile`, `restart`): a switch that changes the Hz of a channel on the suit goes
1. lowered strengths (live) → 2. **SEL all off** → 3. the new Hz / width (all outputs off; a running slide ends here)
→ 4. **SEL on** (the vendor's own start) → 5. the rising strengths (live, probe 0.6).
No period is ever written to a running channel at a switch. The off gap holds only the Hz frames: 8 channels + SEL ≈
9 frames ≈ 0.3 s at 31 ms per ACK. With hold + slots the places are not laid again after the restart (as before).
**Diag:** every switch is logged to `wearable-ble.log` — `suit bodytech switch <mac> 2→1 N frames T ms` (`BtBridge.Timed`).
Not verified on a suit yet.

## The 2nd impulse gated on the main Hz (owner, 1.1.463 — his EMSFIT pause script)
Owner: on EMSFIT he made the 2nd impulse with a script that pressed the app's pause N times a second, and it worked
perfectly. EMSFIT's pause / resume is only SEL off / on — the Hz register never changes. So (Settings → Костюм bodytech →
Разширени → «Втори импулс чрез прекъсване», `BtSettings.gate`, on by default), for a 2nd impulse of ≤ 12 Hz
(`BtTranslator.GATE_MAX_HZ`):
- the switch into it: lowered strengths, SEL all off — every channel stays on the MAIN impulse's Hz (`mainHz`, a channel's
  own 2nd-impulse Hz is not used), the 2nd impulse's strengths written while off;
- `BtBridge.Gate` runs on its own clock (start + k · 1000 / Hz ms): each tick one burst — SEL on (`gateOn`), at its ACK
  SEL off (`GateOff` → `gateOff`) ≈ one ACK (25–35 ms ≈ 2–3 pulses at 85 Hz); a burst still on the link skips a tick;
- back to the main impulse: SEL on, no Hz frame; a burst end that comes late is void (`gateGen`);
- the tablet does not ramp the gated 2nd impulse (SoftRamp: the strength frames would delay the bursts).
Above 12 Hz (2 frames per burst would not fit the link) or with the switch off: the register 2nd impulse of 1.1.461.
Tests: `BtTranslatorTest` «gate: …». Not verified on a suit yet.

## From the hardware photos (owner, 1.1.462)
Main board «BodyTech 8Z_M V4»: a 256-ball BGA with 1.2 V core and an SPI flash beside it (almost surely an FPGA — the
1 MHz clock and 20-bit period registers), 8 separate boost converters (15 µH «150», one high voltage per channel — strength
is most likely a voltage, a capacitor charged while the channel is off), one Li-ion cell, an ST BlueNRG-2 module with a
PCB antenna (frames `36 … C9` look like UART packets it forwards). Output board: 8 bridges (B360 diodes, MOSFETs), the
harness to the suit's connector. Changes:
- **«Костюмът сам отмерва импулса (тест)»** (`BtSettings.cycle`, default off): the plain impulse / pause runs in the
  suit's own T1–T4 cycle — T1 = rise, T2 = impulse − rise − fall, T3 = fall, T4 = pause (`BtTranslator.cycleT`). The
  rise / fall come from SoftRamp (`SoftRamp.suitCycle` → `BtBridge.cycle`), the tablet then ramps nothing. A new cycle
  is RESET + the program (~3 s) — loaded in the pause (`progT`); every impulse start restarts the cycle (SEL off → on)
  so the suit and the tablet's clock agree; the pause sends nothing; + / − send strengths only. Not with the double
  impulse, its setup or Smart / Auto (`SoftRamp.cycleOk`) — then back to the plain 100 s burst (one more load). A test /
  «Модулация» puts the plain program back. The first session after a connect loads the cycle at its first impulse.
- **Soft start:** the first impulse after a start or a stand (≥ 5 s without a phase) rises ≥ 1.5 s, also with the ramp
  off (`SoftRamp.SOFT_START_MS`, `Slot.afterGap`) — the channel's capacitor was charged while it was off.
- **Keep-alive SYNC 3 s every 1 s** (was 6 s / 4.5 s): a lost link stops the output within ~3 s (2 s would trip on a
  busy main thread).
- **Settings simpler:** visible — waveform, strength, «Плавно нарастване и спад», «Костюмът сам отмерва импулса»;
  under «Разширени ▾» — «Разделени импулси», «Каналите остават включени», «Сервизен режим». Outside service mode a
  channel's own waveform is not applied (`BtSettings.waveFor`) nor shown, and a channel's own Hz reads ≤ 150
  (`chHz`, `HZ_TRAINING_MAX`; «Модулация» keeps its kHz).
Not verified on a suit yet (above all: that T1/T3 ramp and T4 pause work as EMSFIT uses them).

## All ten XEMS channels (owner, 1.1.388)
The settings map **bodytech channel → XEMS channel**, and every one of the row's ten channels may be picked —
Гърди and Прасец too (1.1.379–1.1.387 hid them and, on every load, moved a channel left on them to a leg, so e.g. the
left thigh put on "Гърди" could not work). The chips carry the row's own names (Гърди, Корем, Предно бедро, Прасец, Ръце,
Трапец, Гръб, Кръст, Седалище, Задно бедро); a bodytech row shows all ten columns.
- The legs are **bodytech channels** (`BtSettings.legL / legR`, default C5 / C7, «Крака» picks them); a leg is on whatever
  XEMS channel its bodytech channel is on. The row's Л / Д tags, the equal-legs rule and the header's "Ляв крак" /
  "Десен крак" follow that XEMS channel (both legs on one channel → none of these).
- The old-name migration (`BtSettings.legs`) runs once (`legsdone`); after that the owner's map is never rewritten.

## The thighs (owner, 1.1.389)
Every bodytech channel answers to exactly one of the ten XEMS channels. EMSFIT's names stay, except two:
| bodytech | name | XEMS channel |
|---|---|---|
| C5 (EMSFIT "Гърди") | **Ляво бедро** | Гърди |
| C7 (EMSFIT "Крака") | **Дясно бедро** | Предно бедро |
C1 Кръст → Кръст, C2 Седалище → Седалище, C3 Рамене → Трапец, C4 Среден гръб → Гръб, C6 Ръце → Ръце, C8 Корем → Корем
as before. A tablet on the 1.1.379–1.1.388 legs ("Ляв / Десен крак" on front / back thigh) or the EMSFIT names is moved
once (`BtSettings.legs`, flag `legs389`); a slider the owner picked himself stays, only the name follows. The row's
header reads "Ляво бедро" / "Дясно бедро" over the legs' XEMS columns; «Модулация» leg zones include the chest slider.

## «Бедра» — the two thighs, one channel (owner, 1.1.456)
Owner: the left and right leg are not two channels of the interface any more but ONE, "Бедра", under one slider —
its strength moves both at once. Default (and moved once on every tablet, flag `thighs456`): C5 (left thigh) and C7
(right thigh) both on the XEMS **front-thigh** channel (`BtSettings.DEFAULT_SLIDER`, `thighs()` — onto the right leg's
channel when it has one); the chest channel is then free. `BtSettings.thighSlider()` / `rowName()` name that column
"Бедра". Two channels on one XEMS channel already worked (1.1.388): no Л / Д tags, no equal-legs rule
(`legSliders()` empty), each channel keeps its own strength / Hz / width on top.
- **Classic row:** the header over that column reads "Бедра" (when every row is bodytech); chest, calf and back thigh
  are idle columns (dimmed, 0, not touchable — 1.1.394), so no separate front / back thigh.
- **Focus board** (`FocusBoard.zone`): for a bodytech client the chips of muscles without a bodytech channel are gone
  (chest, calf, back thigh), the front-thigh chip reads "Бедра"; on the figure both thighs (front and back) light with
  that one channel and a tap on either picks it.
- Splitting them again by hand in Settings (a leg on another XEMS channel) brings back Л / Д and is not undone.

## The settings sheet, simple (owner, 1.1.390)
Settings → Костюм bodytech = the eight bodytech channels C1–C8 (two columns, fixed order), each card: number, name,
▶ (hold = feel it) and under them the ten XEMS channels in the row's order (+ "Няма") — one tap ties that bodytech
channel to that XEMS channel, so any mismatch is fixed by hand. "Още ▾" folds the rest (which impulse, own strength /
width / Hz). Gone: the «Крака» block (1.1.386 — the thighs are C5 / C7 by the suit's own wiring), ▲ ▼, "Подреди",
editing the names. Above the cards: the test level; below: waveform, strength scale, «Разделени импулси».

## The bodytech training row: 8 zones (owner, 1.1.391)
A bodytech row shows only the 8 zones of the suit: Ляво бедро (XEMS chest column, renamed), Дясно бедро (XEMS front
thigh column, renamed), Седалище, Корем, Кръст, Гръб, Трапец, Ръце. The XEMS columns no bodytech channel is on — back
thigh and calf (no electrodes) — are hidden (INVISIBLE) on the row and, when every row on screen is bodytech, in the
header (`PartLook.columns / header`, `BtSettings.hasChannel`). The settings chips offer **all ten** XEMS channels + "Няма" (1.1.392 — the owner
ties any of them by hand; 1.1.391 left back thigh and calf out by mistake): a tied one appears on the row by itself.

## The bodytech row's column order (owner, 1.1.393)
Settings as in 1.1.392 (all ten XEMS channels, untouched). On the training screen, when the header is the bodytech one
(every row with a suit is bodytech), the row and the header put the columns in the XEMS order with the two legs — Л, Д
(the XEMS channels of the leg channels, by default chest and front thigh) — right after the calf, side by side
(`PartLook.order / arrange`, the ten column views moved among their own places). A column no bodytech channel is on
(by default calf and back thigh) stays in its place, at 0 %, dimmed, its bar not touchable (`PartLook.Block`) and its
header cell not clickable — no empty gap. Any XEMS suit on the screen → the stock order and look.

## Link drops: keep-alive from the connect, the reason in the log (1.1.410)
Owner: the tablet loses a bodytech suit every few minutes. The app never closes the link itself (only when a row is
closed), so the drop comes from the radio or from the suit.
- **Keep-alive from the connect:** `BtBridge.linked` (hook `BleDeviceManager$2.onConnectSuccess` and
  `SuitReconnect.Gatt`) starts SYNC 6 s every 4.5 s 1.5 s after the link is up — before, it started with the first
  command, so an idle row (or one bound again after a drop) could leave the suit's watchdog silent.
- **Every drop is logged** (`BtBridge.dropped`, hook `BleDeviceManager$2.onDisConnected` and `SuitReconnect.Gatt`) to
  `wearable-ble.log` (`suit` lines): Android's status (8 = signal lost — distance / interference, 19 = the suit
  closed it, 22 = the tablet, 34 = link-layer timeout), how long the link was up, ms since the last ACK and the last
  SYNC, the queue, whether outputs were on, refused writes. A refused write is logged too.
- Not verified on a suit. Next step depends on the status the log shows.
## Aussie face test — the feel test on one channel (owner, 2026-12-06; 1.1.640-ai)
Owner: the bodytech unit is to make the Australian current for the face procedures; first a plain feel test with
metal electrodes (no skin-impedance layer): channels the owner picks, **one at a time, never two together**, he only
raises the strength and changes the depth.
- **Where:** Settings → Костюм bodytech → "Aussie тест · лице →" (`bodytech/BtAusTest`). The suit is connected from
  the training screen, no training running (the same rule as the channel test).
- **One channel:** a tap on C1–C8 runs that one only (a running one stops first); a tap again or ■ stops it;
  closing the page stops it. Held like the channel test: renewed every 200 ms, the suit stops itself 1.5 s after
  the last renewal.
- **Fixed — the Australian current:** sine carrier, pulse = half its period, bursts at 50 / s (T2 = depth, T4 =
  20 ms − depth on the suit's own cycle, `BtBridge.test` → `BtTranslator.programOn`).
- **The owner's two controls:** Сила (1–99 %, chips 1…30 %) and Дълбочина = burst length 1–4 ms (more ms = more
  charge per burst = a deeper, stronger contraction). Carrier chips 1 kHz (most force) / 2 kHz / 4 kHz (softest,
  most superficial) — pulse 500 / 250 / 125 µs.
- **Recommended (chips):** Начало 4 kHz · 2 ms → Лице 2 kHz · 2 ms → Aussie комфорт 1 kHz · 2 ms (Ward: the comfort
  optimum) → Aussie сила 1 kHz · 4 ms (Ward: the most torque).
- **No jump on the face:** every start and every change of depth or carrier ramps the strength again from 0 over
  1.5 s; a level chip above the current level ramps from where it is.
- **Log:** each run → "C3 ARM  1 kHz · 2 ms · до 14 %" at the top of a list on the page (`xems_bodytech` /
  `aus_face_log`, 40 rows) — what was tried and the highest strength reached.
- Not measured: the suit's real current (no feedback); the feel decides. Next, from the log: the face programs'
  Aussie variant on bodytech (carrier, depth, strength cap per site).


**1.1.641-ai — owner: "weak, does not get through the skin, only a light superficial prickle at 4 ms".**
- Depth now 1, 2, 3, 4, 6, 8, 10 ms (10 ms = the Russian current, 50 % of the 20 ms period).
- Carriers 500 Hz (pulse 1000 µs, deepest) / 1 kHz / 2.5 kHz (Russian) / 4 kHz, plus **85 Hz = the plain impulse**
  (360 µs, no bursts) on the same channel and electrodes — the comparison: if it contracts and the kHz bursts at the
  same strength do not, the limit is the suit's output at kHz, not the face.
- 1.1.646-ai: the preset "Aussie · сила" is now **"⚡ Aussie · максимум"** (1 kHz · 4 ms · square, 500 µs); the level
  chips go to 60 % (the stepper to 99 %).
- Waveform: square (default now — ≈ 1/0.64 the charge of a sine at the same strength) or sine.
- The page shows the charge per second against the plain impulse, from the parameters only (pulses per burst × width
  × 50 / s, sine × 0.64): 1 kHz · 4 ms square ≈ ×3.3, sine ≈ ×2.1; Russian 2.5 kHz · 10 ms ≈ ×8.2; 500 Hz · 4 ms ≈ ×3.3.
- Presets: Сравнение (85 Hz) · Aussie комфорт (1 kHz · 2 ms · sine) · Aussie сила (1 kHz · 4 ms · square) · Руски
  (2.5 kHz · 10 ms) · Дълбоко (500 Hz · 4 ms) · Меко (4 kHz · 4 ms).
- Why a prickle without a contraction: dry metal touches the skin at a few points — the current crowds there (high
  local density → the sensory nerves fire first) long before the muscle under it gets enough. The kHz carrier lowers
  the skin's own (capacitive) impedance, not the contact's. Wet skin or a thin gel spreads it.
