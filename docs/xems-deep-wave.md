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
| `DwStore` | prefs `xems_deepwave`, per client (uid ≤ 0 = guest, nothing kept): levels per kind × zone, sessions, contraindication answer (90 days), birth date / C-section, waveform |
| `DwArt` | drawn parts: Theme, Logo (vector from `logo.txt`), Backdrop, Body (report figures, glowing zones), Ring, Meter, Glyph, Strip |
| `DwScreen` | the page: header (logo, steps, client, suit, ⓘ, ✕), content, footer; steps CLIENT / GOAL / ZONES / RUN / DONE |

## The suit's limits (they shape the design)

- One **carrier, width, waveform and burst** (T2 / T4 ms) for **all channels**; strength and Hz per channel.
  ⇒ a phase has one impulse; the zones differ by **strength over time** (the tablet's envelope), never by impulse.
- Zones → bodytech channels via `BtSettings.slider(ch)`: abdomen = slider 1, glutes = slider 8, thighs = sliders
  0, 2, 9 (front / back thigh). A zone with no channel is locked ("няма канал").
- `BtTranslator.programOn` restores the waveform only when it really changed or the channel set changed
  (no waveform frames on every zone change of the wave).
- Burst T2 / T4 ≤ 1000 ms (`BURST_MAX_MS`); width ≤ `maxUsAt(carrier)`.

## One zone at a time (owner, 1.1.647)

The zones **never work at the same moment**; they take turns from the knee up (thighs → glutes → abdomen), with
`GAP_S` 0.5 s of nothing between two of them; a resting zone's channels are at 0 → **SEL off** on the suit
(program mode has no "keep on"). Thighs = C5 + C7 together (the two legs: far apart, no shared neighbour electrode).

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
| pelvic cue (HOLD, QUICK) | the kind's own ON+OFF cycle, one zone per cycle |
| wave | zone after zone (ON 3.5 s + gap), then `WAVE_REST` 4.5 s |
| steady (WAKE, PUMP, MICRO, CALM) | one zone: continuous; more: `BLOCK_S` 6 s per zone, soft edges 1 s |

`BtTranslator.programOn(…, owned, …)`: the channels of the program keep its waveform while they rest (no waveform
frames on every turn); a channel outside the program is put back as before.

## Phase kinds

Aussie = a kHz sine carrier in short bursts (Ward). All working kinds: 1 kHz, 500 µs; calm: 4 kHz, 125 µs.

| Kind | Bursts | Rhythm | Purpose |
|---|---|---|---|
| WAKE · Събуждане | 6 Hz × 4 ms | steady, ramp 4 s | twitches: warm-up, blood flow, skin impedance down |
| FIRM · Стягане | 50 Hz × 2 ms | 4 s per zone (alone: 4 s / 4 s) | tetanic but comfortable (2 ms = Ward's comfort optimum): tone, type IIa |
| LIFT · Лифт | 50 Hz × 4 ms | 6 s per zone, rest ≥ 12 s, ramp 1.5 s | max torque (4 ms = Ward's force optimum): type II, hypertrophy stimulus |
| WAVE · Вълна | 30 Hz × 4 ms | thighs → glutes → abdomen, 3.5 s each + 0.5 s gap, rest 4.5 s | muscle pump in the drainage direction |
| PUMP · Помпа | 2 Hz × 4 ms | steady | venous / lymph pump with least fatigue |
| MICRO · Микромасаж | 8 Hz × 4 ms | steady | biggest blood-flow rise from rhythmic stimulation; mechanical stimulus |
| HOLD · Тазово дъно задържане | 20 Hz × 4 ms | 8 s / 10 s + cue | slow fibres (~70 % of the pelvic floor) through co-activation |
| QUICK · Тазово дъно бързи | 50 Hz × 2 ms | 3 s / 6 s + cue | fast reflex fibres (cough, laugh, lift) |
| CALM · Отпускане | 80 Hz × 4 ms at 4 kHz | steady | sensory, below motor threshold: relax, keep the flow |

Cue kinds show **СТЕГНИ n / ОТПУСНИ n** on the ring: the client squeezes along (voluntary + ES beats ES alone).

## Programs

| id | Name | Phases (min) | Zones on / may add | Course · gap |
|---|---|---|---|---|
| lift | Лифт на седалището | WAKE 3 · FIRM 4 · LIFT 12 · WAVE 4 · CALM 2 = 25 | glutes, thighs / all | 10 · 48 h |
| shape | Оформяне и стягане | WAKE 3 · FIRM 8 · LIFT 8 · WAVE 4 · CALM 2 = 25 | all | 10 · 48 h |
| drain | Дренаж | WAKE 2 · PUMP 4 · WAVE 15 · PUMP 2 · CALM 2 = 25 | all | 8 · 24 h |
| smooth | Гладка кожа · антицелулит | WAKE 2 · MICRO 6 · WAVE 6 · FIRM 5 · LIFT 4 · CALM 2 = 25 | glutes, thighs / all | 10 · 48 h |
| renew | Антиейджинг 40+ | WAKE 3 · FIRM 4 · LIFT 10 · MICRO 3 · WAVE 3 · CALM 2 = 25 | all | 10 · 72 h |
| mama | След раждане (women only) | WAKE 3 · HOLD 5 · FIRM 6 · QUICK 3 · WAVE 5 · CALM 3 = 25 | all | 12 · 48 h |
| core | Тазово дъно | WAKE 2 · HOLD 6 · QUICK 4 · HOLD 4 · QUICK 2 · CALM 2 = 20 | abdomen, glutes / + thighs | 12 · 48 h |
| flat | Стегнат корем | WAKE 2 · FIRM 6 · LIFT 12 · MICRO 3 · CALM 2 = 25 | abdomen / + glutes | 10 · 48 h |

Every program starts with WAKE and ends with CALM (test). Collagen + drainage = **smooth** (micro + wave); a
stretched abdomen after pregnancy / weight loss = **flat** (or **mama** when postpartum). Each program carries
`how` (mechanism) and `evidence` (what is proven) — shown behind ⓘ on its card.

## Levels (strength)

- Per **zone**, raised by the trainer or the client (−/+, hold to repeat; "Всички зони"); step 1 / 2 / 3 %
  (below 15 / below 40 / above). Cap 99 %. Channel gain from `BtSettings` multiplies.
- Remembered per client × **kind** × zone the moment it changes. Next phase of the same kind starts at
  **85 %** of the remembered level (skin and day differ), never below the kind's own first level.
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
- **GOAL:** body preview (front + back, zones glow in the program's colour) + phase strip | 2 × 4 program cards
  (glyph, name, brand tag, result, zones, minutes, course progress). Hint: course step / rest.
- **ZONES:** body (tap a zone) | 3 zone toggles (channels, last level) · postpartum card · safety card ·
  waveform (sine Aussie / square stronger) · "Как минават N минути" strip. Start disabled with the reason in the hint.
- **RUN:** live body (only the zone whose turn it is lights, % pills) | ring (time left, phase arcs, breathing head, cue) +
  phase name / spec / feel | zone cards (level, meter, −/+; an off zone folds to one line, tap to add) + all zones;
  strip with progress; each zone card says "● работи сега" / "почива"; ⏭ next phase · ❚❚ / ▶ · ■.
- **DONE:** ✓ / ■, course dots, next date, top levels, aftercare tip; "Следващ клиент".
- Hide (e.g. "Към Тренировка") keeps the run going; menu → Deep Wave brings the page back.
- Dark and light themes (`XemsUi.dark`).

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
