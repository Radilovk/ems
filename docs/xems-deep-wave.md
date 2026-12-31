# Deep Wave — passive Aussie-current procedures on the bodytech suit

Owner's request (2026-12-15): a separate function of the APK, **Deep Wave**: passive procedures with the Australian
current for **abdomen, glutes, thighs** (alone or together). Its own full-screen page with its own brand
(logo + navy / cyan / magenta from the brochures), simple flow **client → goal → zones → run (strength per zone)**.

Code: `branding/java/src/com/isaigu/gymapp/bodytech/Dw*.java` (compile: `scripts/compile-bodytech-java.sh`).
Menu ☰ → "Deep Wave" (`XemsNav.K_DEEPWAVE`, unlocked tablets only, like Bluetens / MASTOGO).
Assets: `scripts/gen-deepwave-assets.py` → `branding/deepwave/` → `assets/xems/deepwave/` (apply-exercise-assets.py).
Test: `bash bodytech/xems/test/run.sh` (DwModelTest). Screens off-device: `sh tools/app-sim/run.sh -Dtest=SimDeepWave`.

## Files

| Class | What |
|---|---|
| `DwModel` | pure model: zones, the 9 phase kinds, the 8 programs, envelopes, levels, postpartum / contraindication rules |
| `DwRun` | the runner: every 200 ms the phase, each zone's factor → `BtBridge.program(...)` (held like a test: the suit stops 1.5 s after renewals stop) |
| `DwStore` | prefs `xems_deepwave`, per client (uid ≤ 0 = guest, nothing kept): levels per kind × zone, sessions, contraindication answer (90 days), birth date / C-section, the tablet's «плавна вълна» (the waveform is always sine) |
| `DwArt` | drawn parts: Theme, Logo (vector from `logo.txt`), Backdrop, Body (the report's figures head to toe, zones in the client's gamut), Ring, Meter, Glyph, Strip |
| `DwScreen` | the page: header (logo, steps, client, suit, ⓘ, ✕), content, footer; steps CLIENT / GOAL / ZONES / RUN / DONE |

## The suit's limits (they shape the design)

- One **carrier, width, waveform and burst** (T2 / T4 ms) for **all channels**; strength and Hz per channel.
  ⇒ a phase has one impulse; the zones differ by **strength over time** (the tablet's envelope), never by impulse.
- Zones → bodytech channels via `BtSettings.slider(ch)` (`DwModel.ZONE_SLIDERS`; owner, 1.1.682 — the channel names
  are those of the Xbody standard suit; the pads are placed for Deep Wave): abdomen = Корем (C8), **left leg** (left
  thigh + left glute) = Гръб (C4), **right leg** (right thigh + right glute) = Седалище (C2), **left calf** = Ръце (C6),
  **right calf** = Трапец (C3). Кръст (C1) and «Бедра» (C5 / C7) are not used. Five zones, each its own strength; a
  zone with no channel is locked ("няма канал"). Legs on in every program but men; calves on by default except in lift
  and smooth (allowed, off). Five zones ⇒ the run screen's cards are compact; the zones step shows tiles 3 + 2.
  The figure: idx R 3 / 9 / 10 → the leg of that side, R 4 → the calf of that side (side from the figure's axis,
  mirrored on the front view; `DwArt.zoneOfIdx`).
- `BtTranslator.programOn` restores the waveform only when it really changed or the channel set changed
  (no waveform frames on every zone change of the wave).
- Burst T2 / T4 ≤ 1000 ms (`BURST_MAX_MS`); width ≤ `maxUsAt(carrier)`.

## One zone at a time (owner, 1.1.647)

The zones **never work at the same moment**; they take turns from the ankle up — **3 turns** since 1.1.682: both calves
(C6 + C3) → both legs (C4 + C2) → abdomen — with `GAP_S` 0.5 s of nothing between two turns; a resting zone's
channels are at 0 → **SEL off** on the suit (program mode has no "keep on"). The left / right pair of a turn works
together, each at its own strength (owner: the pads are placed for it; no left ↔ right alternation, also not in the
drain). `DwModel.turn(z)` / `turns(on)` / `turnName(z)` ("Прасци", "Крака").

Why (owner's question: does the Aussie current leak less between non-paired electrodes?):
- The leak comes from the **circuit**, not from the waveform: the suit has no galvanic isolation (8 boost converters +
  8 bridges on one ground). Two channels on at the same instant → current also flows from one channel's electrode to
  the nearest electrode of the other that is at the opposite potential at that moment. The owner felt it on a person
  (`docs/xems-bodytech.md` «Pulse slots»): together = strong, into one electrode; in slots = weak and even.
- At kHz the skin's capacitive impedance is lower (~1/(2πfC)) — for the paired electrodes **and** for the stray path
  alike, so the share that strays (set by geometry and the voltage between electrodes) does **not** drop; the current
  spreads at least as easily (Aussie's gain is comfort / force, not focus).
- The real difference is the **overlap**: plain EMS (≈ 400 µs at 85 Hz) is on ~3–7 % of the time and the slots keep
  channels apart entirely. Aussie fills the whole burst (1 kHz with 500 µs phases = continuous sine, no gap for a slot),
  and bursts started by one SEL run in step ⇒ two zones together overlap for **100 %** of their active time.
  ⇒ Together under Aussie = the worst case of the owner's test, for the whole session.
- Taking turns removes it (only one bridge drives; the others are off). Physiology keeps what it needs: LIFT needs
  6 s work / ≥ 12 s rest — three zones in turn give each 6 s / 13.5 s (the same dose, better recovery); the wave is
  a cleaner sequential pump (the veins' valves stop backflow, no overlap needed); pelvic cue kinds keep the client's
  rhythm (one zone per 8 s / 10 s cycle). Cost: FIRM (4 s) gets more rest than its 4 s (3 zones: 4 s / 9.5 s) and
  steady kinds run in 6 s blocks per zone — less total time per zone in those phases.
- Rejected alternative — burst slots (zones' 4 ms bursts interleaved in each 20 ms): would look like "together"
  without overlap, but needs the suit's T2/T4 burst cycles phase-locked across channels over BLE (31 ms per ACK);
  not possible to verify without a probe. Possible later if measured.

Rules (`DwModel.cycle / factor(kind, u, n, t)`; test: "never two zones at once", gap ≥ 0.4 s, full, rest ≥ OFF):
| Mode | Turn |
|---|---|
| rhythmic (FIRM, LIFT) | zone after zone, each its ON, gap between; round = max(n·(ON+gap), ON+OFF) |
| pelvic cue (HOLD, QUICK) | the kind's own ON+OFF cycle; a set of `CUE_SET` 3 cycles per zone, then the next |
| wave | zone after zone (ON 3.5 s + gap), then `WAVE_REST` 4.5 s |
| steady (WAKE, PUMP, MICRO, CALM) | one zone: continuous; more: blocks per zone (WAKE 15 s, others 20 s), soft edges |

Only the zones that are on take part: abdomen off ⇒ glutes ↔ thighs only (test).

**Sets of several cycles per zone or one contraction each? (owner, 1.1.648)** Decided per kind by the dose:
- where the zone **must rest** between contractions (FIRM, LIFT: rest ≥ 1–2 × work), a set of k contractions on one
  zone leaves the suit idle in that zone's rests (the others may not fill them — that would be alternation again) ⇒
  each zone gets **1/n** of the phase: LIFT 12 min, 3 zones = ~11 contractions per zone instead of ~30 with the same
  rest; or shorter rests inside the set ⇒ Aussie fatigue, weaker contractions. So these alternate per contraction —
  the other zones work exactly in this zone's rest (a travelling wave, no idle time).
- where only **one zone works per cycle anyway** (pelvic cue kinds) or there is no rest (steady twitch / sensory
  kinds), sets cost nothing ⇒ sets: 3 squeezes per zone (the client feels one place and follows it; fewer switches),
  15–20 s blocks per zone (blood flow builds over 10–30 s of stimulation; fewer switches = calmer).
- the wave stays a sweep (thighs → glutes → abdomen), the drainage direction.

`BtTranslator.programOn(…, owned, …)`: the channels of the program keep its waveform while they rest (no waveform
frames on every turn); a channel outside the program is put back as before.

## Smooth wave (owner, 1.1.648)

Settings → Костюм bodytech → toggle **«Deep Wave · плавна вълна»** (default on, `DwStore.smooth`; off = **стегнато**,
the first design). Since 1.1.649 a tablet setting, not a row on the procedure's page (owner: settings belong in the
settings menu). Smooth =
S-shaped ramps (half a cosine: no corner at the start or at the top) of **1–1.5 s** (owner's limit, test), the
plateau kept or lengthened, the rest grown with it. Runner tick 150 ms (≈ 7–10 strength steps per ramp; one zone at a
time ⇒ 1–2 strength frames per tick).

| Kind | Firm: ON (ramp) / OFF | Smooth: ↑ · plateau · ↓ / OFF | Longest ON (`MAX_ON`) | Why that ceiling |
|---|---|---|---|---|
| FIRM tone, 1 kHz 50 Hz × 2 ms | 4 s (1) / 4 | 1 · 3 · 1 / 5 (1:1) | 7 s | tone = many medium reps |
| LIFT strength, 1 kHz 50 Hz × 4 ms | 6 s (1.5) / 12 | 1.5 · 5 · 1 / 15 (1:2) | 10.5 s | kHz force fades past ~8 s at full; NMES strength protocols 5–10 s on, 1:2–1:3 |
| WAVE drainage, 1 kHz 30 Hz × 4 ms | 3.5 s (0.8) | 1 · 2 · 1, then rest 4.5 | 6 s | plateau 1.5–6 s gives the same venous flow (Flodin 2023) |
| HOLD pelvic slow, 1 kHz 20 Hz × 4 ms | 8 s (1.5) / 10 | 1.5 · 5 · 1 / 12 | 10 s | pelvic-floor holds ≤ 10 s; ES trials 5 s / 10 s |
| QUICK pelvic fast, 1 kHz 50 Hz × 2 ms | 3 s (0.5) / 6 | 1 · 2 · 1 / 8 (1:2) | 5 s | fast fibres: short, brisk |
| WAKE / PUMP / MICRO / CALM (twitch, sensory) | blocks 6 s (1) | blocks 1.5 · 4 · 1.5 | — | no sustained contraction |

Does smooth cost the effect? Computed per program (plateau + ⅓ of the ramps = time near full strength, per zone):
- **strength / tone (lift, shape, renew, flat, smooth's FIRM/LIFT): no** — ≈ 20 % fewer contractions but each longer:
  **+12–18 %** time at full strength; ramps change comfort, not strength gain (NMES reviews recommend 1–3 s ramps;
  Conley 2021: 2–3 s ramp, 1:2–1:3).
- **drainage (WAVE): a little** — same plateau time, but the measured venous push is lower with a 1 s ramp than with
  none (peak venous velocity +122 % vs +178 % at the stronger level, Flodin 2023; discomfort the same). Hence the
  wave keeps the shortest ramp (1 s); the setting's text says «стегнато» pushes drainage a little harder. The PUMP twitches
  (no envelope) are untouched.
- **pelvic floor: a little** — cycles 18 → 19.5 s (HOLD) and 9 → 12 s (QUICK): ≈ 10–14 % fewer squeezes; the fast
  squeezes lose their brisk rise. The cue turns to «ОТПУСНИ» at the top of the smooth fall.

## Phase kinds

Aussie = a kHz sine carrier in short bursts (Ward). All working kinds: 1 kHz, 500 µs; calm: 4 kHz, 125 µs.
**The waveform is fixed: sine** (owner, 1.1.649). The Australian current is by definition a sinusoidal medium-frequency
carrier in short bursts; a square carrier would be a different current (more charge per phase, harsher), not a
variant of it. So there is no sine / square choice anywhere (`DwStore.wave()` = `SINE`, `DwRun.wave` = `SINE`).

| Kind | Bursts | Rhythm | Purpose |
|---|---|---|---|
| WAKE · Събуждане | 6 Hz × 4 ms | steady, ramp 4 s | twitches: warm-up, blood flow, skin impedance down |
| FIRM · Стягане | 50 Hz × 2 ms | 4 s per zone (alone: 4 s / 4 s) | tetanic but comfortable (2 ms = Ward's comfort optimum): tone, type IIa |
| LIFT · Лифтинг | 50 Hz × 4 ms | 6 s per zone, rest ≥ 12 s, ramp 1.5 s | max torque (4 ms = Ward's force optimum): type II, hypertrophy stimulus |
| WAVE · Вълна | 30 Hz × 4 ms | calves → legs → abdomen, 3.5 s (smooth 4 s) each + 0.5 s gap, rest 4.5 s | muscle pump in the drainage direction |
| PUMP · Помпа | 2 Hz × 4 ms | steady | venous / lymph pump with least fatigue |
| MICRO · Микромасаж | 8 Hz × 4 ms | steady | biggest blood-flow rise from rhythmic stimulation; mechanical stimulus |
| HOLD · Тазово дъно задържане | 20 Hz × 4 ms | 8 s / 10 s + cue | slow fibres (~70 % of the pelvic floor) through co-activation |
| QUICK · Тазово дъно бързи | 50 Hz × 2 ms | 3 s / 6 s + cue | fast reflex fibres (cough, laugh, lift) |
| CALM · Отпускане | 80 Hz × 4 ms at 4 kHz | steady | sensory, below motor threshold: relax, keep the flow |

Cue kinds show **СТЕГНИ n / ОТПУСНИ n** on the ring: the client squeezes along (voluntary + ES beats ES alone).

## Programs

**Men (owner, 1.1.651): the abdomen only.** A man's electrodes for a passive procedure are on the abdomen, no other
zone is used. `DwModel.forSex(female)`: a woman sees the eight below (never the men's), a man only **«Корем за
мъже»** (`men`, `SEX_MALE`): WAKE 2 · FIRM 4 · LIFT 14 · MICRO 3 · CALM 2 = 25 min, abdomen on and the only zone
allowed, course 12, 48 h. More LIFT than «Стегнат корем» (strength and relief of the rectus; a man's thicker
subcutaneous fat over the abdomen — the kHz carrier passes it deeper and softer, so the level can go high). Evidence:
8 weeks of abdominal EMS → more abdominal strength and endurance and a smaller waist, no change in fat or weight
(Porcari 2005). Flow: a man (client or «Гост · мъж») goes from the client straight to the zones (no goal to choose;
the header says «Корем»; back = to the client). Zones a program never uses are not shown at all (zones step and run
cards); with one zone the run has no «Всички зони» row.

| id | Name | Phases (min) | Zones on / may add | Course · gap |
|---|---|---|---|---|
| lift | Лифтинг на седалището | WAKE 3 · FIRM 4 · LIFT 12 · WAVE 4 · CALM 2 = 25 | legs / all | 10 · 48 h |
| shape | Стягане на тялото | WAKE 3 · FIRM 10 · LIFT 6 · WAVE 4 · CALM 2 = 25 | all | 10 · 48 h |
| drain | Дренаж | WAKE 2 · PUMP 4 · WAVE 15 · PUMP 2 · CALM 2 = 25 | all | 8 · 24 h |
| smooth | Гладка кожа | WAKE 2 · MICRO 6 · WAVE 6 · FIRM 5 · LIFT 4 · CALM 2 = 25 | legs / all | 10 · 48 h |
| renew | Стягане на тялото (40+ form) | WAKE 3 · FIRM 4 · LIFT 10 · MICRO 3 · WAVE 3 · CALM 2 = 25 | all | 10 · 72 h |
| mama | След раждане (women only) | WAKE 3 · HOLD 5 · FIRM 6 · QUICK 3 · WAVE 5 · CALM 3 = 25 | all | 12 · 48 h |
| core | Тазово дъно | WAKE 2 · HOLD 6 · QUICK 4 · HOLD 4 · QUICK 2 · CALM 2 = 20 | abdomen, legs / + calves | 12 · 48 h |
| flat | Стегнат корем | WAKE 2 · FIRM 6 · LIFT 12 · MICRO 3 · CALM 2 = 25 | abdomen / + legs | 10 · 48 h |

Every program starts with WAKE and ends with CALM (test). Collagen + drainage = **smooth** (micro + wave); a
stretched abdomen after pregnancy / weight loss = **flat** (or **mama** when postpartum). Each program carries
`how` (mechanism) and `evidence` (what is proven) — shown behind ⓘ on its card.

## Levels (strength)

- Per **zone**, raised by the trainer or the client (−/+, hold to repeat; "Всички зони"); step 1 / 2 / 3 %
  (below 15 / below 40 / above). Cap 99 %. Channel gain from `BtSettings` multiplies.
- Remembered per client × **kind** × zone the moment it changes. Since 1.1.687/690 (owner, real test: the levels fell
  between the phases and the sessions) a kind starts at the **remembered level**, a **motor** kind one step more
  (habituation, a progressive course); never below the kind's own first level; a kind already set today keeps it.
- **Carried from phase to phase (owner, 1.1.689):** every next phase starts at the strength the client has now,
  re-weighed for the new kind — `DwModel.carry` / `eq` — so the trainer sets it once and needs no + / − at each phase
  (before: each kind restarted at its own 6–8 % and the strength fell far down). `eq(kind)` = the level a kind needs
  for the same felt strength, «Стягане» = 1:
  burst (Lapicque, effective chronaxie 1.5 ms: 4 ms ≈ 0.79 of 2 ms; Ward: 1 kHz, 2–4 ms bursts) × carrier
  ((kHz)^0.46: 4 kHz ≈ 1.9×; Ward & Robertson) × burst rate (twitches feel lighter than a fused contraction,
  (50 / Hz)^0.12) × hold ((4 s / ON)^0.1) × role (how strong the kind is meant to feel: WAKE 0.85, FIRM 1, LIFT 1.05,
  WAVE 0.97, PUMP 0.92, MICRO 0.90, HOLD / QUICK 0.95, CALM 0.47 — under the motor threshold).

  | Kind | eq | WAKE set at 20 → |
  |---|---|---|
  | Събуждане | 0.86 | 20 |
  | Стягане | 1.00 | 23 |
  | Лифтинг | 0.79 | 18 (a 4 ms burst: the same feel at fewer %) |
  | Вълна | 0.82 | 19 |
  | Помпа | 1.06 | 25 |
  | Микромасаж | 0.88 | 20 |
  | Тазово дъно · задържане / бързи | 0.78 / 0.98 | 18 / 23 |
  | Отпускане | 0.66 | 15 |

  The client's own ratio wins once known: both kinds remembered → today's level × remembered(next) / remembered(prev)
  (kept within 0.6–1.6× the model) — a correction made once is not needed next time. Only the next kind remembered →
  at least its start level. **Habituation:** a motor next kind starts 5 % above the felt strength carried
  (`HABITUATION` 1.05; not the calm). Never up more than **1.4×** in one step (and the 2.5 s soft start), never below the kind's
  first level, cap 99 %.
- Soft start 2.5 s on every start / resume. Motor kinds record the top level (shown on DONE).
- A session counts for the course from **60 %** of its minutes; under that, ■ asks for a second tap.

## Safety

- Contraindications (`DwModel.CONTRA`, 10 lines: pacemaker / implanted device, pregnancy, epilepsy, thrombosis,
  active cancer, fever / acute inflammation, metal implant in the zone, wound / eczema / fresh surgery, uncontrolled
  hypertension / heart disease, impaired skin sensation). One question on ZONES; "Няма противопоказания · Старт"
  confirms it (kept 90 days per client); "Има" blocks today.
- Postpartum (mama): asks the birth (4 one-tap ranges) and C-section; blocked before **6 weeks**; after a C-section
  the abdomen stays off until **12 weeks**.
- Rest hint: a motor program inside 48 h (renew 72 h) of the last one ⇒ amber hint "днес по-добре Дренаж".
- Suit busy with a training ⇒ no start ("На костюма върви тренировка"). Suit lost ⇒ pause + message.

## UI (landscape)

- **CLIENT:** title, three facts (25 min · 3 zones · 8 goals), letter chips, client tiles (in a course first), guest.
- **Figures (owner, 1.1.649):** the whole body head to toe, front + back (`gen-deepwave-assets.py`, crop 0…1, the
  idx keeps only the Deep Wave zones). Zones are painted in the **client's own gamut**, the one the focus board,
  report and card use (`AutoViews.bodyHeat`): a woman's violet → magenta pink, a man's blue → cyan; brighter while
  the zone works. The zone toggles, % pills and zone meters take the same colour (`DwScreen.zoneCol`). The phase
  colours (ring, strip, cue) stay the program's own.
- **Material: fine glass (owner, 1.1.650).** The anthracite figure read heavy (the darkest thing on a dark page, a
  "statue"). `gen-deepwave-assets.py` re-makes the report art as mid slate-blue glass (not too light): the report's
  shading as its light, three scales kept — the broad form, the muscles' forms, the fine separations (grooves a
  touch deeper, ridges a thin cool light) — a sheen on the brightest planes, a hair-thin fresnel edge instead of an
  outline, the background faintly through the dark parts, a very faint halo. A zone = the glass's own grey light ×
  the client's colour (`DwArt.Body.light`: shade 0.10 + 1.12 × brightness, MULTIPLY colour filter) + its sheen, at
  62–98 % by the envelope, plus a soft glow: the hue stays the focus board's, every muscle line stays visible.
  Light theme: the same glass (deep blue on the light page). Mock-ups of the six materials considered: anthracite,
  pearl, cyber glass, satin silver, liquid chrome, frosted glass.
- **GOAL:** body preview (front + back, zones glow while the preview cycles) + phase strip | 2 × 4 program cards
  (glyph, name, brand tag, result, zones, minutes, course progress). Hint: course step / rest.
- **ZONES:** body (tap a zone) | 3 zone toggles (channels, last level) · postpartum card · safety card ·
  "Как минават N минути" strip (no settings on the page: «плавна вълна» is in Settings, the waveform is fixed). Start disabled with the reason in the hint.
- **RUN:** live body (only the zone whose turn it is lights, % pills) | ring (time left, phase arcs, breathing head, cue) +
  phase name / spec / feel | zone cards (level, meter, −/+; an off zone folds to one line, tap to add) + all zones;
  strip with progress; each zone card says "● работи сега" / "почива"; ⏭ next phase · ❚❚ / ▶ · ■.
- **DONE:** ✓ / ■, course dots, next date, top levels, aftercare tip; "Следващ клиент".
- Hide (e.g. "Към Тренировка") keeps the run going; menu → Deep Wave brings the page back.
- **Always dark** (owner, 1.1.651: no light theme) — `DwArt.Theme(true)`, whatever the app's theme.
- **Material switch (owner, 1.1.651):** hold a finger on a figure's head **3 s** (`FigureLook.HOLD_MS`; a cyan ring
  fills around the head from 0.35 s) → glass ↔ anthracite, a toast names it. One setting for the tablet
  (`bodytech/FigureLook`, prefs `xems_figure`, anthracite by default since 1.1.678 — the owner's reference look), shared with the focus board. Assets: glass
  `<key>-art.webp`, anthracite `<key>-classic.webp`; only the current material is kept in memory.
- **Ground follows the material (owner, 1.1.652):** a light figure wants a dark neutral ground, a dark figure the
  blue one. Glass → obsidian (`#040507 → #080B10`, a faint cool light behind the figures, quieter ribbons);
  anthracite → the brand's navy. `DwArt.Backdrop` reads `FigureLook` on every frame, so the hold switches both.
- **Zones whole and symmetric (owner, 1.1.652):** the report's map left the grooves between the muscles out and
  reached the ribs on one side only (the abdomen looked lopsided). `gen-deepwave-assets.py zones_map`: each zone's
  holes filled, the abdomen mirror-symmetric about its own axis, soft edges. The relief now comes from the figure's
  own light on both materials (anthracite: shade 0.28 + 1.75 × brightness, sheen from 0.42).

### Run screen: no stretched controls (owner, 1.1.653)
Free height is never filled by blowing up buttons. Zone cards are compact (name | − 52 dp · level · + 52 dp, meter
below). The space goes to content:
- **«Ритъм сега»** (`DwArt.Rhythm`) — a lane per working zone: the envelope ahead in the zone colour, the "now" line,
  the past dimmed; caption = what works now / which zone follows and when; legend chips ↑ / задържане / ↓ / почивка.
- **«Как се усеща?»** (one or two zones) — the client's word in one tap: Слабо = +2 steps, Силно = −3 steps,
  Приятно = this level is kept for next time (`DwRun.keepAll`); the line on the right says what changed.

### Zones screen: calm, no filler (owner, 1.1.655)
Not every gap is filled; nothing is oversized and nothing is noise. The right column (title, zone tiles, the plan
card, one quiet contraindications line) is centred in the height. Contraindications are never a card: one line
"Противопоказания ⓘ · „Старт“ потвърждава, че няма" (✓ checked <day> / ⊘ there is one) opens the list sheet, whose
buttons set or clear it. The start button is just "▶ Старт"; disabled = plain outline in hint text, never a faded
coloured copy. A single zone (men) is one 220 dp tile, not a band across the column. The 1.1.654 «Преди старта»
card was removed (owner: noise). No gradient buttons anywhere in Deep Wave: accents are solid, the current step
is a quiet outlined chip, a chosen tile is an even tint with a 1.5 dp line.

### No labels on the figures (owner, 1.1.656)
The zones on the figures carry no name / level pills (`DwArt.Body.pills = false`): the colour shows the zone,
the cards beside it name it and hold its level.

### A ground with depth (owner, 1.1.657)
Not a flat black / flat navy: `DwArt.Body.halo` lays, before each figure, a soft elliptic lift of light around the
body (glass: cool grey-blue ~11 %; anthracite: lighter navy ~17 %) and, behind each chosen zone, a faint breath of
the zone colour (stronger with the envelope). Every halo fades out inside the view (radii clamped to its edges —
a cut light draws a hard line).
Glass (light figure) gets the exact mirror of anthracite (owner, 1.1.660): the same bluish ground, and where
anthracite has its wide cyan light (Backdrop glow, low left) glass has a wide black pool of the same spread, plus one
soft wide halo (`0x70000000`, dw·1.15 × dh·0.62). Never a tight dark outline around the figure (1.1.659 drew one —
owner: harsh).

### Glass relief (owner, 1.1.665)
The glass shade follows the art's own shading at near full detail plus a local-contrast boost (each muscle's
volume against its surroundings); the broad light is only a third of it — before, it dominated and the inside of
the figure read as one flat tone. Same assets serve the focus board at full size.

### One ground, shared with the focus board (owner, 1.1.666)
Deep Wave and the focus board now draw the same thing: one navy ground (`th.bg*`) for both materials, and under the
figures one soft spot from `FigureLook.spot` (superellipse p 2.6, radii 50 % × 52 % of the figures' area, one
smoothstep fall to zero) in `FigureLook.spotColor` — glass `0xB8000000` (dark), anthracite `0x584D86C8` (light).
The earlier per-figure halos and the Backdrop's low-left glow are gone; the zones' colour breath stays. The 3 s hold
on a figure's head switches material and spot on both screens (`FigureLook`, one global pref).

### The wider spot (owner, 1.1.667)
On Deep Wave the spot is drawn by the `Backdrop` (the whole page), not inside the figures' view, so it can reach
past it: the figures' view publishes its window rect at layout (`Body.FIG`, `figShown`), the Backdrop draws
`FigureLook.spotWide` over that rect grown 35 % of its width each side and 22 % of its height top and bottom.
`spotWide`: superellipse p 2.4, a gaussian fall e^(−2.4·d²) eased to exactly zero over the last 40 % — a very slow
blend with no rim. Colours `spotWideColor`: glass `0xD8000000`, anthracite `0x684D86C8`. The focus board keeps
`FigureLook.spot`.

## Evidence (what the texts may claim)

| Claim | Status | Source |
|---|---|---|
| Aussie (1 kHz, 2–4 ms bursts) gives more torque than Russian current | RCT 2024 | [PMC11480646](https://pmc.ncbi.nlm.nih.gov/articles/PMC11480646/) |
| kHz currents are not superior to pulsed (low-frequency) current for force / comfort | meta-analysis 2018 | [PMC5915276](https://pmc.ncbi.nlm.nih.gov/articles/PMC5915276/) |
| 1 kHz / 4 ms = max torque, 2 ms = comfort, 4 kHz = most comfortable carrier | Ward's lab series | (Ward & Robertson; reviewed in PMC5915276) |
| NMES + exercise closes postpartum diastasis more than exercise alone | RCT 2017 | [PubMed 28758085](https://pubmed.ncbi.nlm.nih.gov/28758085/) |
| Trunk NMES (5–35 Hz, 600 µs, 30 min, 8 weeks) postpartum | RCT 2025 | [PMC12724349](https://pmc.ncbi.nlm.nih.gov/articles/PMC12724349/) |
| Pelvic floor co-activates with the abdominals (TrA) | physiology | [PubMed 12054180](https://pubmed.ncbi.nlm.nih.gov/12054180/) |
| 1 Hz NMES as effective as 36 Hz for venous return, more comfortable | trial 2025 | [PMC12000413](https://pmc.ncbi.nlm.nih.gov/articles/PMC12000413/) |
| NMES raises muscle protein synthesis (older men, T2D) | trial 2012 | [PubMed 22739107](https://pubmed.ncbi.nlm.nih.gov/22739107/) |
| Electrical stimulation → fibroblast proliferation / collagen | in vitro / animal only | [PMC6028041](https://pmc.ncbi.nlm.nih.gov/articles/PMC6028041/) |
| Electrophysical treatment of cellulite | weak evidence (review 2024) | [PubMed 38695965](https://pubmed.ncbi.nlm.nih.gov/38695965/) |
| Local fat loss from surface NMES | **not established** — never claimed | — |

Rules for texts: say "доказано" only for the rows marked RCT / meta / trial; collagen and cellulite are "непряко";
no spot fat reduction; drainage of a lymphoedema is not a Deep Wave claim (medical).

### 1.1.668 — one first screen, smooth figures, zones that belong to the figure
- **First screen = client + goal.** The full-screen client list is gone. Steps are now two (`Клиент и цел` → `Зони и старт`).
  Above the programs is one row of chips: Гост · жена, Гост · мъж, up to 5 clients (those in a course first), and
  "Всички клиенти ›" (a sheet with letter filters) only when there are more. A man goes straight to the abdomen zones.
- **Figures are no longer oversharp.** The art is pre-scaled once to its on-screen size with a smooth downscale
  (`FigureLook.fit`: repeated filtered halving), so the GPU doesn't nearest-sample a 1400 px bitmap. The masks,
  shade and sheen layers are pre-scaled the same way.
- **Zones:** the mask edge is feathered (blur 1 at load). The glow is much weaker (10+38·lv). The glass shading now
  uses lum^1.5 (`SHADE_0 0.06`, `SHADE_K 0.98`, strength 0.52+0.30·lv), so the muscle relief stays and the
  colour no longer clips to a flat fill.
- **The movement follows the procedure** (`DwScreen.motion`): MICRO → fine fast ripples; CALM / the release →
  a wide band sinking slowly; WAVE / PUMP → a soft band rising; the rest (contractions) → an even veil that breathes
  with the envelope. Every band fades to clear and stays inside the muscle.

### 1.1.669 — matte glare on the glass
Owner: the shine was too white. Only the glare changed (`gen-deepwave-assets.py`, `glass()`): the top of the ramp is
bluer (`top` 140,176,216), the specular add is off, and the ridge is dimmed only where the shading is at its top
(the glare streaks). The relief, the muscle lines and the outline are as before. The same art is used by Focus.

### 1.1.670 — smooth glass (owner's own retouch as the reference)
The glass no longer carries the source art's pen hatching: the shading is taken at blur 1.3 (was 0.8), the lines are
the muscle separations only (`blur 0.9 − blur 2.6`, groove 0.45, ridge 0.22), and the ramp is a deeper, more
saturated blue (`deep` 8,20,46 · `mid` 38,72,120 · `high` 104,146,198). The look is smooth, like rubber or clay.
The muscles' volume and their separations stay. Focus uses the same art.

### 1.1.680 — anthracite zones with the focus board's relief
Owner: the zones on the black figures read flat, like a translucent layer. On anthracite a zone is now coloured
exactly as the focus board does it (`AutoViews.BodyHeat.shadeOf`): the report's own muscle shading `l` — kept in the
zone map's G channel by `gen-deepwave-assets.py` (filled grooves take their neighbours' shade × 0.85) — darkens the
colour below 0.5 (× 2l) and lifts it toward white above ((2l − 1) × 0.55): round volumes, darker edges, the abdomen's
blocks. The zone covers more (0.66 + 0.34 × level, was 0.52 + 0.30). Glass is unchanged (its own light).

## Deep Wave per tablet (owner, 1.1.681)
Set in the XEMS admin → Таблети → column **Deep Wave** (`activations.deepwave`, migration 0026), sent with every
license refresh (`deepwave`), kept on the tablet by `widget/XemsDwMode` (prefs `xems_deepwave_mode`):

| Value | Admin label | The tablet |
|---|---|---|
| 0 | — | no Deep Wave anywhere (every tablet by default) |
| 1 | В менюто | Deep Wave in the menu / bar (the owner's tablet) |
| 2 | Само Deep Wave | the studio's Deep Wave tablet (Ergoline) — see below |
| 3 | Студио | the studio's tablet by the studio code (1.1.685) — Клиенти · Deep Wave · Настройки, see below |

Either value 1 / 2 also lets the tablet drive a bodytech suit without the admin's setup (`SuitStandard.bodytech()` =
setup **or** Deep Wave given; used by `BtBridge.isBodytech / isBodytechMac`, `BtSettingsSection`). The suit itself must
still be allowed on the license by MAC (admin → Ключове → Управление → Костюми), as every suit.

**Само Deep Wave — the practical day:**
1. The app starts (license, splash) → Deep Wave opens by itself (`XemsNav.attachImpl` → `OpenDeepWave`, 0.7 s).
   A change in the admin reaches the tablet with its next refresh and applies at once (`XemsDwMode.onChange` →
   `XemsNav.DwModeChanged`: the bar rebuilt, Deep Wave opened).
2. Clients: the license's own clients (the Ergoline tablet is on Ergoline's own license — clients, accounting and the
   studio report all go per license); Deep Wave pulls the booking app's new profiles when it opens
   (`XemsClientSync.poke`); the tablet's Demo is hidden; a walk-in is «Гост · жена / мъж».
3. No suit yet → «Към Тренировка ›»: the training page, where the suit is connected as always; its bar holds only
   «Deep Wave» (no menu, no other tiles, the bar can't be rearranged). Once a suit is connected Deep Wave comes back by
   itself (`DwScreen.SuitWatch`, every 1 s, up to 15 min; else the Deep Wave tile).
4. Deep Wave has no ✕; back / «Затвори» never close it — a finished page goes to the first step («Следващ клиент»).
5. The owner's way out: hold the Deep Wave logo **5 s** → «Сервизен режим» — the whole app (settings, Костюм
   bodytech, clients) until the app restarts (`XemsDwMode.service`, memory only). Not during a running session.

**Студио (3) — a tablet activated with the studio code** (e.g. `ergoline` in „Потребителски ключ“, 1.1.685):
- the server's join (`server/src/studiojoin.js`) gives the row `deepwave = 3` (an active row with none gets it too;
  the owner's choice in Таблети stays) and sends `deepwave` in the activate answer — `XemsLicenseClient.activate`
  applies it at once, not at the next daily refresh;
- the bar is fixed: **Клиенти** (the scale «⚖ Гост», body analysis, new profiles) · **Deep Wave** · **Настройки** —
  no menu, no other modes, never the training page (`XemsNav.dwStudio`, owner 1.1.687); the app opens into Deep Wave
  with Клиенти behind it once the tablet is set up (`studioReady`: setup over, or a Deep Wave device approved), else on
  Клиенти; Deep Wave has its ✕ and «Затвори», both go to Клиенти (`XemsNav.goClients`);
- Deep Wave's first step has **Клиенти** (studio) and **⚖ Измерване** (`DwScreen.scale`: the chosen client's scale
  page, else the guest's weigh-in) next to «Зони и старт»;
- every suit it connects is allowed at once (`XemsLocalStore.pairsAny`), bodytech included (`visible` ≥ 1): no MAC
  on the license is needed; the tablet's Demo is hidden; Settings → «Таблет и данни» has the 4th choice «Студио».
**«Свържи устройство» in Deep Wave (1.1.687, every mode):** the header chip («○ Свържи устройство» / «● Устройство
…XX») and the zones step's button open `DwDevices`: a BLE scan (15 s) lists the bodytech devices near (FE50 / names) and
the approved ones; on a locked tablet without the studio's Deep Wave only those the licence allows (`BtBridge.mayPair`).
A tap connects (`BtBridge.connectPicked` → stock connect) and, linked, approves it on the tablet
(`XemsLocalStore.onDeviceConnected`). «Към Тренировка ›» stays only on a tablet with Deep Wave in the menu. Deep Wave's
texts say «устройство», not «костюм»; Settings' card is «Устройство bodytech».

**An approved suit connects by itself (1.1.686, every Deep Wave mode):** while Deep Wave is open and no suit is
connected, `DwScreen.Tick` calls `BtBridge.seek` — the suits paired on this tablet (`xems_local_store/paired_macs`)
that are bodytech (`isBodytechMac`) and not linked are tried in turn, one `BleDeviceManager.connect(mac)` every 12 s
(the stock connect, 10 s timeout; only the connect dialog listens to its event). Switch the suit on → it connects in
≤ 12 s, no «Към Тренировка». A device never connected on this tablet is approved once, from «Свържи устройство».
Log: `suit seek MAC`.
Older apps (≤ 1.1.684) read 3 as «no Deep Wave»: the studio's tablet needs 1.1.685.

## Left / right legs and calves (owner, 1.1.682)

The glutes and thighs are no longer separate zones: **Ляв крак** (Гръб C4) and **Десен крак** (Седалище C2), each the
thigh and the glute of its side; **Ляв прасец** (Ръце C6) and **Десен прасец** (Трапец C3) separate as well — 5 zones.
Programs: lift / smooth = the legs (calves allowed), core = abdomen + legs (+ calves), flat = abdomen (+ legs), drain /
shape = all, men = abdomen. Older data: a 4-value session line (abdomen, glutes, thighs, calves) is read as abdomen,
legs = max(glutes, thighs), calves; the per-kind remembered levels moved to the key `lv2:` (the old ones belonged to
other pads — every zone starts again from the kind's first level).

### Set on the tablet, suits allowed by themselves (owner, 1.1.683)

No server step needed: Settings → «Таблет и данни» → **Deep Wave на този таблет**: Без Deep Wave · В менюто · Само
Deep Wave (shown in the admin setup, or once Deep Wave is on). «Само Deep Wave» asks once, ends the setup if open and
opens Deep Wave. On a «Само Deep Wave» tablet every suit found is shown and the one connected is paired at once
(`XemsLocalStore.pairsAny`) — no MAC on the server. The admin's Таблети still works: the last change wins (a refresh
changes the mode only when the server's value itself changed; `XemsDwMode` keeps it as `srv`). Sim: `SimDwChoice`.

### Лифтинг, the calves at rest (owner, 1.1.684)

«Лифтинг на седалището» (not «Лифт»), the phase «Лифтинг». The texts speak of thigh and glute of each side as one
(one channel, its own strength). The calves are **off by default in every program** (allowed where they were): the
usual set is the left and the right leg (+ abdomen where the program has it); the zones step decides before the start.

## One name per idea, the active pause (owner, 1.1.686)

**Names.** Two close names were one idea ("lifting or firming — is it the same?"), so a client sees one name per
effect: **Лифтинг на седалището** (strength, volume and lift of the glutes — the hardest hold leads), **Стягане на
тялото** (tone and density of legs + abdomen, no volume — rhythmic firming leads; FIRM 10 · LIFT 6), **Стегнат корем**,
**Дренаж**, **Гладка кожа**, **След раждане**, **Тазово дъно** — seven for a woman, one (Стегнат корем) for a man.
«Оформяне и стягане» became «Стягане на тялото»; «Антиейджинг 40+» is its **40+ form** (`renew`: longer rests,
72 h), picked by the client's age (`DwModel.forClient / forAge`, `DwScreen.ageOf`; unknown age = the base form);
«Корем за мъже» shows as «Стегнат корем». Ids stay (sessions keep counting).

**Active pause.** In the common rest of a rhythmic kind (FIRM, LIFT, WAVE) the muscle gets soft twitches, 6 a second:
Aussie bursts at a low rate (`PAUSE_HZ` 6, `PAUSE_MS` 4, the same 1 kHz carrier — no waveform change), at a share of
the zone's level (`PAUSE_SHARE`: tone / wave 0.5, strength 0.4 — the fast fibres still rest). Why: a twitch, not a
contraction (fusion starts ≈ 15 Hz) — the muscle pump moves blood and water in the rest, almost without fatigue;
stimulation in the rest raises muscle blood flow (proven), the effect on lactate / next force is mixed — so the texts
promise flow and a pleasant pause, never more strength. Rules (`DwModel.pauseFactor`, test): only in the rest after
the round's last turn, ≥ 1 s clear of every contraction (one zone at a time holds), a window ≥ 1.5 s, soft 0.5 s
edges; the turn that twitches is the legs, else the calves, else the abdomen. Never in the pelvic kinds (their rest
is "relax"), the steady kinds and the calm. Automatic; Settings → «Костюм bodytech» → «Deep Wave · масаж в паузите»
turns it off (`DwStore.pauseMassage`). The run cards say «● масаж в паузата»; the figure glows softly.
The suit: the runner switches the burst T2 / T4 between the kind's and the pause's — to be felt on the suit.

## The run screen, lighter (owner, 1.1.691)

- Under the phase name only "още M:SS от фазата" and the feel; the rhythm numbers live in «Ритъм сега» (its chips),
  the impulse (kHz, Hz × ms) in ⓘ.
- «Ритъм сега» draws the active pause on the zone's own line (1.1.692, owner: no second line, no sharp edges): a low
  swell (0.32–0.54 of the twitch share) with small round ripples every 6 dp, anchored to time so they glide with the
  curve (`Rhythm.g`); the caption says «масаж в паузата · следващо стягане след N с»; the rest chip «почивка с масаж
  N с».
- 1.1.693 (owner): the rhythm card is **the graph only** — no title, no caption, no chips; the words now / next
  (`Rhythm.captionNow`) are in the middle under the phase name (`tvNow`, only while it runs), then «още M:SS от
  фазата», then the feel. Colours along the time: **cyan** where the zone contracts, **magenta** for the pause
  ripples, blended over ~0.8 s (`Rhythm.laneColours`, a horizontal gradient for the line, its glow and the fill —
  the fill masked by the vertical fade with a ComposeShader). **«Масаж в паузите»** is a button in the bottom row
  with the other actions: on = magenta outline + ●, off = plain + ○; the same setting as Settings, live on the next
  tick; shown only when the program has a phase with a pause (`DwModel.hasPause`).
- The bottom line says the program (and the client's procedure count) only: the client is on the chip above, the
  next phase on the strip.
- Every lane has the same soft glow under its outline. Bug fixed: the paint's alpha multiplies a shader, and the last
  frame left the fill paint at the dim rectangles' 0x40 / 0x80, so the first lane's fill came out paler than the
  others; the zone cards' live bar had the same fault (it kept the track's 0x55). Both paints are set opaque first.

## Zone cards and the 2nd impulse control (owner, 1.1.694)

- The legs are **Лява страна / Дясна страна** (`DwModel.ZONE`). A zone card holds only − (left end), the name and
  the level (middle), + (right end); the middle switches the zone, the keys only step (hold = repeat). An off zone
  says «изключена» and is one tap to turn on. No channel / state words in the card.
- Keys are calm glass keys with a thin cyan edge (+ a shade stronger than −); no solid colours, no pink. The graph
  is blue only: contraction cyan, the 2nd impulse's ripples a softer blue (`Rhythm.RIPPLE`), the meters cyan.
- **«Всички зони»** sits in the middle under the phase's text (320 dp, − | name | +).
- **«Втори импулс»** takes its place in the right column (only with a pause phase): off = «▶ Старт втори импулс»,
  a tap anywhere turns it on; on = − / + at the ends and the level in the middle, a tap in the middle turns it off
  (the keys and the card's edges never do). One control for every twitching zone: the shown level is the strongest
  side's level × the share (`DwRun.pauseLevel`); − / + step that level and move the share (`adjustPause`), so every
  side keeps its ratio. Share default **50 %** (`DwModel.PAUSE_PCT`, 20–100 %, never above the zone's level),
  remembered per client (`DwStore.pausePct`). On / off is the tablet setting (Settings «Deep Wave · втори импулс»).
- 1.1.695 (owner): the run's bottom keys are one family — «Пауза» a glass key with an amber edge, «Продължи» the same
  in green (a shade fuller: the next step while paused), «Край» the one solid key in a deep wine red (`WINE`) that sits
  on the navy; the bright red / yellow fills are gone.
- 1.1.696 (owner, a colour review of the run screen): one cool family — navy ground, cyan the accent, violet the
  second hue. Лифтинг's colour (`C_LIFT`) is violet 9C6BFF (was the brand magenta) — the ring, the strip, the phase
  name; the woman's figure lavender → violet (`GAMUT_F` 9C8CFF → B07CFF; was lavender → hot pink); the background's
  corner glow and second ribbon violet (`VIOLET`). Warm colours only as meaning: amber = attention (Пауза, no device),
  green = go on, wine = stop; the brand magenta stays in the logo only. Edges: cards 1 dp, keys 1 dp, pills 1.5 dp.
- 1.1.697 (owner: "we want balance and good perception, not calm"): colour with a role. **+** is the action (solid
  cyan, white), **−** the glass key beside it. The woman's figure is a quiet violet at rest and turns a rich magenta
  only while the zone contracts (`GAMUT_F` 8A7BFF → E548C4, eased `lv^1.3`), so the pink means "now"; the steps'
  chosen-zone colour is the violet (`zoneColor(f, 0.35)`). Steps of importance: the phase and the working zone
  brightest, the on cards normal, an **off zone folds to one thin quiet line** («Корем · изключена», 60 %).

## Precise zone outlines, the relief at full work (1.1.699)

Owner's photo of the tablet: the zones were a flat pink sticker with torn edges. Two causes, both fixed:
- **The maps** (all screens — report, card, focus board, Deep Wave, WiEMS app, XBody panel): `scripts/gen-card-art.py`
  `tidy()` redraws every zone's outline from its core (open, close, fill holes, drop crumbs, sub-pixel edge), the
  painting's glow no longer spills past the muscle. Then `gen-body-figures.py`, `fix-body-holes.py`,
  `gen-deepwave-assets.py`, `gen-wiems-figures.py`, `xbody/gen-panel-body.py` were run. The band's figure (colour
  boxes, 212 px) is not regenerated yet.
- **The colouring** (`DwArt.Body`): the anthracite shade ramp is wider (0.10 + 1.25·l, was 2·l clipped) and the
  colour never covers fully (≤ 86 %), so the muscle's own light shows through at the peak.
- 1.1.700 (owner's zoom: the colour did not meet the muscle's edge, a black rim and a pink seam between heads):
  the black rim was the generator's own — the painted edge's darkest channel (~0) stood for the skin's grey;
  now the glow on the skin is never below 0.72 × the body's grey, and the light of every zone pixel comes from the
  painting itself (a crease between two heads stays a dark line, no left-over texture).
- 1.1.701 (owner: show every figure): the calves ended in a straight cut where the paint gets dark — the zone now
  grows from its core into the same hue's darker tail (lowest sixth of the muscle only), so it tapers as painted.
  Sim: `tools/app-sim/.../bodytech/SimDwFigures.java` (woman / man, both looks, peak / half / rest).
- 1.1.702 (owner: "Не!!! Преразгледай"): every figure checked up close, front and back, woman and man —
  the zone's light keeps the relief but lifts the broad dark (`tidy`: 0.5 + 0.4·broad + 1.15·detail), so a tail
  fading to the ankle stays coloured; each calf head ends in a point (`taper`, lowest 22 %); the dark crease under
  the man's glutes is body, not background (`silhouette`: only a dim, wide slit is closed — real gaps stay open);
  the painting's isolated near-black specks take their neighbours' grey; the tail growth only for the calves (it
  spilled onto the man's knee); Deep Wave's zone glow stays on the body (`DwArt.Body.load`: × the art's alpha).
- 1.1.703 (owner: "Стъклото отпада нацяло"): one material, anthracite. `FigureLook.get()` is always CLASSIC,
  `toggle()` does nothing, `onHead()` is false (a hold on the head switches nothing); `gen-deepwave-assets.py` no
  longer writes `deepwave/*-art.webp` / `body/*-glass.webp` (removed; `apply-exercise-assets.py` expects 8 + 8).
- 1.1.704 (owner: the zones went outside the muscles, asymmetric, the abs' midline merged; "the multicolour painting
  is ready-made — use it"): `gen-card-art.py build()` takes each zone straight from the painting, with no morphology
  (`tidy` / `taper` removed). Outline = the painted chroma (bright: C > 0.26 & v > 0.42; the shadow side: s > 0.82,
  5×5 majority), grown from the hue cores; the edge = the painted anti-aliasing (2 px). A pixel joins only in its
  muscle's own hue (±22° of the nearest core): the painting's orange-red neon rim and glow stay out. Holes: a bright
  highlight is filled, a dark painted gap between muscles stays open. Light = the painted lightness, unlifted, so
  every crease (the linea alba, the heads) is the painted dark line. The deltoid is not touched.
- 1.1.705: the band's figure (`band-app/scripts/gen-body.py`, band 5.9.49 / 75) from the same new zones — every
  screen now has them: Deep Wave, the focus board, Auto, the report, the client card, WiEMS, XBody, the band.
- 1.1.706 (owner: "the shoulders follow the same outlines as the other muscles, by the deltoid's three heads"):
  `body_deltoid.add_deltoid` cuts the painted deltoid — outer arc = a circle fitted to the shoulder's silhouette,
  held by the other zones, the background, the neck and the armpit; medial edge = the painting's own dark groove
  (the darkest smooth path from the chest's / back's corner to the cap's top); the point runs down the outer arm.
  Its light = the painted lightness over its own median, as every zone (it was a line fit: blotchy). The old cap
  was an ellipse cut straight over the arm and faded into the neck. `gen-card-art`: thin strands a zone caught
  from the rim light (< ~6 px, a blue line up the shoulder from the biceps) are cut back, calves excepted.
  Band 5.9.50 / 76 from the same maps.
- 1.1.707 (owner, photos: "you go out of the outlines, the curves and shapes are plainly off — the algorithm is
  wrong"): `gen-card-art.shapes()` — a pixel cut of the painting kept its every flaw (ragged edge where the glow
  fades, one-sided spills, notches). Now each zone (deltoid too) = the mean of its cut and its mirror image laid
  over it (best shift ±14 px), smoothed ~3 px, kept above half; the zones share the figure by the strongest field;
  a soft 1.5 px edge; the light stays the painting's. Smooth curves, both sides the same. Band 5.9.51 / 77.
- 1.1.708 (owner drew the outlines: `branding/report/figures/<sex>_mask.png`, flat colours on black, the
  same figure at 2100 px): the mask is the only source of the shapes and of the deltoid
  (`gen-card-art.mask_zones`: hue + value → zone; dark violet beside the arm = deltoid, inside the woman's chest
  = the breast, left out; bright violet = lower back; its 1–3 px fibre strokes filled, the painted gaps between
  muscles kept). Art, light, relief and colours are the painting's as before. `body_deltoid.py` and the
  computed cuts are gone. Band 5.9.52 / 78 (gen-body uses `gen-card-art.figures`).
- 1.1.709 (owner: "the man's inner thigh is a pale, see-through blue — the same solid colour, with relief; the
  same for the woman"): the light inside a zone has two medians — over its painted pixels and over the plain grey
  suit it covers (the man's adductors, the deltoid) — so both are the same solid colour with their own relief.
  `female_mask.png`: the inner thigh (adductors) added to the front-thigh zone, from the owner's painted figure,
  medial of the quadriceps down to ~70 % of the thigh, kept off the suit's dark band. Band 5.9.53 / 79.
- 1.1.710 (owner's corrected outlines, drawn over our renders): front thigh — the innermost strip by the groin
  is no muscle zone on either figure; man's back — the innermost hamstring piece and the strip under the glutes
  left out. Applied as cuts to `<sex>_mask.png` (the owner's pictures fitted to the views by their silhouette).
  The art is unchanged. Band 5.9.54 / 80.
- 1.1.711 (owner: "take my template directly — it shows which muscles and how"): the owner's redrawn thighs
  (both figures, front) and the man's back from the glutes down (hamstrings, calves) are pasted into
  `<sex>.png` — the drawing itself, its grooves and shapes, fitted to the views by the silhouette — and
  `<sex>_mask.png` there takes their coloured areas as the zones. Band 5.9.55 / 81.
- 1.1.712: the woman's hips — the light pink spots the pasted drawing left just outside the thigh zone (and
  the light rim at its outer edge) painted over with the suit's grey around them in `female.png`; outline
  unchanged. Band 5.9.56 / 82.
- 1.1.713 (owner's finished figures, 4000+ px PNG with alpha): `<sex>.png` IS now the owner's full figure,
  fitted to the canvas by its alpha silhouette (scale + shift per view, IoU 0.96–0.98) and blurred before the
  shrink (no aliasing); `<sex>_mask.png` = its coloured areas (hairline seams between muscles kept inside),
  each piece labelled by the zone it mostly lay on before. `scaled()` coverage = the zones together (the seam
  where two zones touch no longer drawn as a dotted grey line). Band 5.9.57 / 83.
- 1.1.714: `mask_zones` no longer closes each zone (that rule was for the old hand-drawn masks' fibre strokes; on
  the owner's solid areas it joined the two pectorals over the sternum's gap) and the seams are not filled when
  the mask is made. Band 5.9.58 / 84.
- 1.1.715 (owner's NEW figures, anatomically refined): `<sex>.png` = the owner's new full figure (woman: PNG
  with alpha 1792×2240; man: the chat turned it into a JPEG on black, its outline taken from the black ground),
  scaled to 1392 px tall on the 1536×1404 canvas, blurred before the shrink; `<sex>_mask.png` = its coloured
  areas, each piece named by the old zone it lands on (old view fitted onto the new one by their boxes).
  Band 5.9.59 / 85.
- 1.1.718 (owner's plain black models): the art is the owner's homogeneous black figure (woman 1792×2240, the same
  drawing as the coloured one, its alpha; man 3555×2000 with alpha), registered by the silhouette box; zones still
  from the coloured figure. `gen-card-art.py` takes the source's alpha when it has one, and a figure without colour
  is kept as drawn (no muscle re-grey): one even material, a zone shows only while it works. Band 5.9.61 / 87.
- 1.1.719 (owner, a designer's pass): one recolour everywhere — matte satin as the black model: colour ×(0.30 +
  1.40·min(l, 0.5)), then a broad faint sheen ≤ 26 % ((l − 0.5)/0.5)^1.4 (AutoViews, DwArt, report, card, WiEMS
  BodyFig, band gen-body). `gen-card-art.py`: the zone light stretched to its own 99.5th percentile, a soft inner
  shadow ≈ 2.5 px along the zone's edge; the plain model levelled (median 0.17, p99 0.40), its gloss over 0.30 held
  to 70 %, tinted blue-black. Deep Wave's woman a step toward magenta-violet (D64AD6). Band 5.9.62 / 88.
- 1.1.720 (owner — "I set the material myself"): the material comes from the owner's own values in the figure tuner
  (a web page first, now native). `scripts/figure_material.py` holds the steps and the factory values (DEFAULT): from
  the drawing's lightness L and its two blurs (b1 forms, b2 broad light) → fine detail, volume, rest-muscle smoothness,
  exposure / contrast around a pivot / gamma / shadows / highlights / black / white levels, cold↔warm, tint, tone,
  gloss, a coloured rim, body opacity with solid edges (a faint glass), dark glass; working zones: depth of the shade,
  relief, sheen, density. gen-card-art.py bakes the factory look into the art and writes the sources to
  `branding/figmat/<key>-mat.webp` (L, b1, b2, alpha) + `-edge.webp` (zone cover, rim, edge band), shipped to
  assets/xems/figmat/. Settings → "Вид на фигурите" (`bodytech/FigureTuner`): the two figures on the focus navy with
  the working zones lit, "Основни" sliders + folded finer groups, ready looks (factory, raw drawing, black glass,
  hologram); saved per tablet (`FigureMaterial`, prefs "xems_figure_mat") — a moved slider makes the focus board and
  Deep Wave render their own art (`FigureMaterial.art`, re-made when `version()` moves). Report, card, band, WiEMS and
  the XBody panel use the factory look. Zone colour on every tablet: `FigureMaterial.shade` (the zone values).
