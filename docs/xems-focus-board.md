# Training screen — focus layout (1.1.412)

Code: `ai/FocusBoard` (compile-wearable; installed with the other `ai/` smali). Hook: `XemsNav.onTrainingPanel`
→ `FocusBoard.sync`, `XemsNav.Tick` → `FocusBoard.tick` (1 s); while shown it refreshes every 300 ms.
Idea: the BodyTech mock-ups (landscape) — one client fills the place of the rows.

## Layout
- **Top bar:** client chips (photo from the row, name, dot: green = running, grey = stopped, red = no link) + `+`
  (presses the list's empty slot); modes Основен / Мускули / Кардио / Масаж (press the row's mode buttons);
  the tablet's clock (time of day, 1.1.521) and battery (read from the row); ⚙ (the row's `setting`); `☰ Редове` → classic rows.
- **Middle:** 5 front muscles left, 5 back muscles right (tap = the header's `buweiN` → PartPick green / yellow / off),
  a sideways slide on a chip = that channel's slider (1.1.414: relative to the finger, right = more, 1.2 × chip width
  = 100 %, sent on release via `PartStrength.bar` + `addAllPartValue(0, true)` — the row's channel-bar path; refused
  while music holds the strength or the muscle is off); a tap on a muscle of the figure marks it like its chip
  (`BodyHeat.zoneAt`, 16 dp tolerance; the deltoid has no channel); a marked muscle's point pulses a ring.
  body front | back (`AutoViews.BodyHeat`) lit by each channel's real output (part % × strength).
  Leader lines (`FocusBoard.Leaders`, 1.1.413): chip edge → short level run → the muscle's point on the figure
  (front chips → front figure, back chips → back figure, the half on the chips' side; points = centroid of the zone in
  the idx map, `BodyHeat.anchor`). Marked = lit green / yellow, off = faint.
- **Right:** rings Интензитет 1 (main strength; with muscles marked = their level, ± goes to them via PartStrength)
  and Интензитет 2 (2nd impulse strength); cards Импулс 1 (impulse time ±, Hz ±) and Импулс 2 / Пауза (pause time ±,
  2nd-impulse Hz ±); keys ∿ (plain on / off switch of the double impulse: `DoubleImpulse.toggle` on the client — not the row key, whose tap after the 5 s setup only re-opens the setup; 1.1.454), ▶ / ❚❚, ■ (row's own).

## Rules
- No training logic of its own: row controls are pressed, ± call the same `TrainItem` steps as the right panel's
  ± (`addStrenth` via `MusicSyncBridge`, `addPauseStrenth`, `addHz`, `addPauseHz`) for the client on the board only.
  Safety limits apply at send time (`SafeGuard`), as for every writer.
- The rows stay laid out under the board (wrapped in a FrameLayout tagged `xems_focus_frame`); the focused row is
  scrolled into the list so its views exist.
- Shown when: training page, ≥ 1 client, not in rows mode (`xems_focus` prefs `rows`), and no engine owns the rows
  (Auto board, AI, map — `OutputOwner`; music sync is fine). Otherwise classic rows; the `◎ Фокус` pill brings it back.
- The right panel (■ ▶ + − ⚙) stays global: picked clients (photo tap) or everyone.

## 1.1.636 — another client from the name; one tap with 1 and 2 locked (owner)
- **▾ by the client's name** (top bar, the chip on the board; one client: the whole chip) opens the client menu
  (`ai/FocusClients`, a layer in the activity's content, a tap outside or ✕ closes): search field on top (our
  keyboard, `SearchPad.attachUsers`), order chips А–Я · Последна · Най-редовни · Нови (the client list's own setting,
  `xems_client_view` `sort`; its filters apply too, shown as "филтри: N"), then the list (`ClientSort.board`):
  **Демо** always first · **ДНЕС ПО ЗАПИСВАНЕ** — today's calendar bookings in their order (⏰ 10:30; ✓ and muted
  when already trained) · **ВСИЧКИ КЛИЕНТИ** in the chosen order. Clients in another row are left out; the one on
  this suit is marked "✓ в костюма".
- A tap → `NextClient.swap`: this suit takes the client with its last settings (its own program when none), as the
  next client's "Зареди"; a booking of the client near now counts as loaded (no question later). Refused while the
  suit trains ("спри с ■ и после смени клиента").
- **Admin tablet only (1.1.637):** under the search "Костюм [XEMS] [X-Body]" — this suit's standard, the current one
  preselected, one tap sets it at once (`SuitStandard.chooser`, as at the next client; a running suit gets its
  strengths on the new channels). A locked tablet shows nothing of it.
- **🔒 1 : 2 locked:** a tap on a muscle (chip or figure) marks it for **both** impulses, the next tap unmarks it —
  no yellow step (`PartPick.single`, set by `FocusBoard.chipClick`); closing the lock turns every yellow mark green
  (`PartPick.allGreen`). Unlocked: the 1st / 2nd / 3rd tap cycle as before.
- Check: `sh tools/app-sim/run.sh -Dtest=SimFocusPick` (needs Maven / dl.google.com the first time).

## 1.1.415 — phase, rings, lock, colours
- **Phase timeline** over the figures (`Timeline`): the cycle as one thin bar, impulse 1 (cyan) | impulse 2 (yellow) or
  pause (grey), widths = their seconds, a mark per second; the running phase fills with a glowing head, its name and
  the seconds left above it. Clock = `SoftRamp.clock(item)` (the ramp's own phase clock, read only).
- **Colours:** impulse 1 = cyan (`ACCENT`), impulse 2 = yellow (`AMBER`) — ring, card, ∿, "2=1".
- **One key size** (`KEY` = 46 dp) for every − / + of the panel (rings, times, Hz) — inside the original proportions
  (rings 1.25 : impulse cards 1, keys 78 dp; owner 1.1.416: no window grows for it).
- Visualisation from the code (1280×800, not a device shot): `docs/xems-focus-board-phase1.png` (impulse 1 runs),
  `docs/xems-focus-board-phase2.png` (impulse 2 runs).
- **Ring = slider:** slide around the arc, relative (no jump), clockwise = more, ≤ +20 per slide (master slider rule),
  live preview, sent on release as that many − / + steps (`setTo` → `step`).
- **Lock 🔒** between the rings (top): 1 and 2 move together at the ratio taken when it closed (per client,
  `RATIO`; prefs `lock`). **2=1** (bottom): `DoubleImpulse.syncSecond` (= the double-impulse key's hold).
- **Muscles show real strength** (`PartStrength.levels`: part % × the impulse's strength) of the impulse shown — the
  live phase while running, else the ring touched last — in its colour (number + bar); the chip slide works in that
  real value (converted to the channel's share; since 1.1.441 a slide = ± on that muscle alone).

## 1.1.417 — colours of a marked muscle
- 1st tap = **red**: frame, number and bar in red, the bar = the channel's **main** impulse level.
- 2nd tap = **yellow**: the same in yellow, the bar = the channel's **second** impulse level.
- Unmarked chips follow the impulse on the screen (cyan / yellow). Leader line and pulsing ring take the chip's colour;
  a slide on a marked chip changes the impulse it shows. (Green marks were the old row's; not in this skin.)

## 1.1.419 — upright (button)
- A turn key in the top bar (screen + arrow; lit while upright). The choice is kept (prefs `upright`); the board turns
  upright only while it shows — leaving the training page, rows mode, or an engine taking the rows (Auto / AI / map)
  puts the app across again (`orient(false)`, `onPage` hook in `XemsNav.onPage`).
- Upright layout: top bar on two lines (clients · time · battery · ⚙ · turn · ☰ / the four modes across), the
  cycle, the figures across the whole width (leader lines → points only), the ten muscles in two rows of five
  (compact chips: name, value, bar), then the controls (rings · impulse cards · ∿ ▶ ■).
- The global right panel (■ ▶ + − ⚙) is hidden while upright (the board's own ▶ ■ act on the client on it).
- **Sizes upright (1.1.420, phone screenshot: the board came out ~2× too small):** holding the system density did not
  stick (AutoSize recomputes it by the upright width). Now the kit itself is held: `XemsUi.forcedDensity / forcedScaled`
  = the landscape density while upright (`dp`, `text`, `sp`), so the board, the module bar and the modules' windows keep
  their landscape size; the module bar shows icons only (`XemsNav.compact`). Back across, the rows' list makes its
  rows afresh (+700 ms, `RowsAfresh`: pool cleared, same adapter set again) — no rows of mixed sizes. Vendor windows
  (e.g. the row's ⚙) opened upright come at the upright system size.

## 1.1.423 — board and rows in step, remove from the board
- **Rows stuck after a turn (bug):** `RowsAfresh` set `getAdapter()` again — on the `SwipeMenuRecyclerView` that is the
  swipe wrapper, so the list wrapped the wrapper and dropped its observer on `TrainAdapter`: after any upright → across
  turn the rows no longer followed a client added or removed, while the board (reads the manager) did. Now
  `FocusBoard.rowsAdapter` takes `getOriginAdapter()`; never re-set the wrapper.
- **✕ on the board's client chip** → "Да махна ли … от тренировката?" → the rows' swipe "delete" exactly
  (`NewTrainFragment$4`): `manager.removeTrainItem`, rows `notifyDataSetChanged`, `DataMgr.removeTrainingUser(mac)`.
- **+** retries while the list lays the empty slot out (8 × 160 ms), then says so instead of doing nothing.

## 1.1.440 — chip slide past Интензитет 1, massage from the left mode
- **Chip slide (1.1.441, replaces 1.1.440's):** the slide = that many + / − on the muscle picked alone
  (`PartStrength.channelBy` → `change` + `follow`, or `changeSecond` for a yellow muscle / the 2nd impulse's setup):
  edge to edge of the chip = +20 of strength (`SLIDE`), ≤ +20 per slide, from 0 up to 100; both impulses together
  unless the muscle is marked for the second alone; above Интензитет 1 the strength goes up and the other muscles
  keep their real strength.
- **Slide on an unmarked muscle (1.1.442):** it is marked first, as its 1st tap (red, both impulses), then the
  slide runs from its main impulse's level.
- **Into Масаж** (board tab or the row's key): the massage starts from the strength and channel percents of the
  mode it leaves — the preset Основен or the client's own (`PartStrength.modeCarry`, hooked at the start of
  `TrainItem.setUserType` by `scripts/apply-double-impulse.py`). Before, it started at the massage's own 100 %.
  The massage's times, Hz and 2nd impulse stay its own.
- **1.1.493 — stages, not new trainings (owner):** every mode change (Основен ↔ Мускули ↔ Кардио ↔ Масаж) carries
  the strength and channel percents of the mode it leaves (`modeCarry` for every mode, not only Масаж). In a
  training under way (running, or paused part-way) the mode change no longer stops it: the time left, the session
  record and the run go on, the pulse restarts at once with the new mode's times / Hz / 2nd impulse
  (`ProgramLive.stageLive`, `scripts/apply-mode-stages.py`). Only ■ or the end of the time ends the training.
- **1.1.508 — each mode its own time (owner):** the stages above stay (no stop, one session record), but in the
  manual mode the clock now starts the new mode's own full time (`ProgramLive.stageClock`): Основен with 2:00 left
  → Масаж runs the massage's whole time, not the 2:00 left. The report's plan drops the old mode's unused time and
  adds the new one (`ProgramLive.takeStage` → `SessionRecorder`). AI / Auto keep one clock across their modes.
- **1.1.530 — − / + at the two ends of the training bar (owner):** a round − on the left end and + on the right,
  on the bar's line: a minute less / more a tap, hold = repeat (`FocusBoard.AddTime` → `TrainItem.xemsAddTime` →
  `ProgramLive.addTime`): the length 1–90 min, the time done stays, a − never leaves under 30 s; a running countdown
  restarts from the new time left (the pulse goes on); the session record follows. Dimmed in AI / Auto (their plan
  keeps its own time). The bar is 80 dp now — at 62 the state pill and the big time were cut at the top.
- **1.1.525 — the length is fixed (owner):** no "от 20:00"; the bar's length is the procedure's set time
  (`ProgramDataBean.workLength`, only ⚙ or another mode changes it) and fills by its own clock (set − left). It was
  done + left, which wobbled 14:59 / 15:00 as the two clocks round apart. Only the big time so far moves.
- **1.1.523 — who the keys act on; pause colour; „АКТИВЕН“ (owner):** with more clients on the board ▶ / ❚❚ / ■ act
  on the picked ones — the master panel's rule (`XemsLocalAvatar` picks, shared with the rows' photos): a client's
  chip focuses it **and** picks it alone; „Всички“ (first in the client row, lit while active) = nobody picked = all
  of them; ▶ / ❚❚ then reads "за всички". One client: its own row's keys, as before. ■ with more clients presses the
  master ■ (picked ones reset; nobody picked = the end for everyone). The main panel's ■ and ▶ / ❚❚ hide whenever
  the board is up (Auto keeps them). ❚❚ is amber again everywhere (`XemsUi.PAUSE`, owner 1.1.524 — the violet went back). The training bar's state reads „АКТИВЕН“.
- **1.1.522 — on the real screen (owner's screenshots):** the training bar fits the narrow middle column: a state
  pill (● ТРЕНИРОВКА / ❚❚ ПАУЗА / ГОТОВ / КРАЙ) on the left — the mode is on its key up top — the time so far 28 sp
  on the right with "от 20:00" beside it, a 10 dp bar, minutes 0′ … 20′. ❚❚ (here and on the main panel) is in the
  theme colour: amber means impulse 2. With one client on the board the main panel's ■ and ▶ / ❚❚ hide
  (`FocusBoard.soloShowing` → `XemsPanel.refresh`; Auto keeps them) — + / − take the height. Muscle chips: the
  number first (22 sp, the name muted above it, 5 dp bar). Impulse cards: title centred, values 28 / 21 sp. Light
  theme: a marked chip, the mode key and its chosen row are solid accent, so their text is on-accent (white).
- **1.1.521 — mode menu, clock, training timeline (owner):** the four mode tabs became one key (`modeKey`: dot,
  the mode's name, ▾) that opens a non-focusable menu of the four modes (name, what it is for, its minutes, ✓ on the
  one on; `ModePick` presses the row's own mode button). The top bar shows the time of day. Over the figures the
  **training timeline** (`SessionBar`): the whole time of the training / procedure as one bar, filled in the theme
  colour as far as it got (done = `ProgramLive.shownTime`, whole = done + the row's time left), a mark per minute,
  numbered every 5; the time so far big on the right, the state and mode on the left. The impulse cycle
  (`Timeline`) moved under the feet, inside the pane with 18 dp side margins.
- **1.1.520 — a picked muscle in the theme colour (owner):** the 1st tap on a muscle chip (the main impulse under
  control) was red, while the main impulse running shows its percents in the theme colour — two colours for one
  impulse. Now the pick, its slide and its point on the figure use `XemsUi.ACCENT` (pink theme → pink, blue →
  blue); the 2nd tap stays yellow (the second impulse).
- **1.1.519 — the report only at the end; the clock counts up (owner):** a mode chosen while ❚❚ put the new mode's
  full time on the row, which the recorder read as ■ and opened the report. Now (`ProgramLive.heldStage`) that is
  still a pause; the report opens only at ■, the end of the time or the end of the massage. The row's clock
  (`@id/time`, and this board's) shows the training's time so far — over every mode, without the pauses — not the
  time left (`ProgramLive.shownTime`, counted on the countdown ticks; 0:00 again at `TrainItem.reset`).
- **1.1.508 — the board no longer vanishes:** it hid (and its ◎ pill with it) whenever Auto / AI were in any stage,
  so an Auto / AI card left in its setup or report — or an Auto board left in a training screen that was rebuilt —
  took it away for good. Now only an Auto board on screen, Auto / AI calibrating or running, or a map run hide it.
- **1.1.493 — exact training clock:** the vendor countdown cut the milliseconds left to whole seconds, so each
  ❚❚ / ▶ lost up to 1.1 s and 20:00 showed 19:59 at once. The shown second is rounded up and a restart resumes
  from the exact milliseconds (`ProgramLive.tickWork` / `workMs`).

## 1.1.444 — chip slide: both impulses in proportion, back down, yellow to 100
- **Green / unmarked:** both impulses of the channel, its ratio fixed when its slides began (`PartStrength.RATIO`, no
  rounding creep). Above Интензитет 1 both rings go up, 2 in proportion to 1; going down they come back to where they
  were (`settle`, the lift kept in `LIFT` while nothing else moves the strengths). Every other muscle's output (both
  impulses) stays exactly; at the unit's top (100) the slid muscle stops a step short rather than move another.
- **Yellow (2nd tap / the setup):** its second impulse alone, up to 100: above the 1.5 × limit Интензитет 1 goes up
  first with every channel's main output kept exactly (the limit holds for the strengths), and comes back down.
- **Ring 2** with muscles marked shows their second impulse and its ± / slide moves it (`PartStrength.addSecondSelected`),
  as ring 1 shows / moves their main.
- Checked offline: 20 000 random rows × up to 5 slides up and back (other muscles never move, rings come back).

## 1.1.445 — ring ± with muscles marked: same as the chip slide
- Ring 1 ± / slide with muscles marked = their chips' slide (`PartStrength.boardSelected` → `move`): green both
  impulses (each channel's ratio fixed), yellow the second alone; ring 2 ± = their second impulse alone. Интензитет 1 / 2
  go up as needed and come back down to where they were (`settle`). Nothing marked: the rings as before (2 follows 1
  only with 🔒).
- Checked offline (`scripts/part-sim/ChanFuzz.java`): 20 000 rows × 1–3 marked muscles, up to 30 steps up and back.

## 1.1.449 — every muscle marked from a 0 start, the suit's link on the board
- **Bug (owner):** all muscles marked, Интензитет 1 + from the training's 0 → Интензитет 2 showed 0 and every
  channel's second impulse stayed 0 even when Интензитет 2 went up later. The fresh `RATIO` slot (zeros) matched the
  0 / 0 start and read as "ratio 0". Now a fresh slot is empty (−1); a channel starting from 0 takes the strengths'
  ratio, and while Интензитет 2 is not set (0) the second impulse starts with the main, 1 : 1.
  Offline: `scripts/part-sim/AllMarked.java` (in `run.sh`) — start 0 / 15 × Интензитет 2 0 / 10 / 30.
- **Link key** in the top bar (Bluetooth rune): green = connected; amber "Свързвам… m:ss" while `SuitReconnect`
  waits for the suit (tap = an attempt now, the 5-minute wait starts again); "✓ Пак е свързан · ▶" when back;
  red "Няма връзка". The rows' banner was invisible under the board.

## 1.1.651 — the figures' material (owner)
- Hold a finger on a figure's head **3 s** → the figures switch between **glass** (fine slate-blue glass, the relief
  and muscle lines kept; default) and the report's **anthracite**; a cyan ring fills around the head while held, a
  toast names the material. One setting for the tablet (`bodytech/FigureLook`), shared with Deep Wave.
- `AutoViews.BodyHeat`: art `xems/body/<key>-glass.webp` (made by `gen-deepwave-assets.py`) or `-art.webp`; on glass
  a zone is the colour × the glass's own light + its sheen (`glassOf`), on anthracite the report's recolour
  (`shadeOf`). `FocusBoard.BodyTap` asks `body.headTouch(e)` first.
- 1.1.652: on glass a soft near-black pool is drawn behind the figures (`BodyHeat.pool`, fading out inside the view):
  a light figure wants a dark, neutral ground; the anthracite stays on the theme's ground.

### The ground under the figures, as on Deep Wave (owner, 1.1.661)
`AutoViews.BodyHeat` lays the same ground as Deep Wave under both materials (the 3 s head hold switches them):
anthracite stands in a soft wide light (`0x384D86C8` pool over the panel + a `0x2C4D86C8` halo per figure, dark
theme only), glass in its mirror — a soft wide dark pool (`0xC8000000` + a `0x70000000` halo per figure). Every
halo is clamped inside the view (no hard edge). `SimFocusPick` shoots both: `focus-lock-picked` (glass) and
`focus-lock-classic` (anthracite).

### The ground follows the figures' rectangle (owner, 1.1.662)
Not a round pool: `BodyHeat.softRect` — a 96×96 field (colour × an edge fade along x × along y, smoothstep over
the outer 24 %), drawn stretched over the whole view (the figures' rectangle). Full in the middle, fading to nothing
at the edges. Glass: `0xF0000000` (deep dark); anthracite: `0x604D86C8` (soft light, dark theme only). No per-figure
halos any more.

### The ground: one soft spot on the whole panel (owner, 1.1.663)
1.1.662's field was a failure (owner): drawn inside `BodyHeat`, so it was cut by that view's box (under the session
row, above the cycle bar, beside the card columns) — straight hard edges; its shape was a product of two 1-D fades
(rectangular iso-lines, corners); the fall took only the outer 24 % (an abrupt rim); the glass peak 0xF0 read as a
black box. Now `AutoViews.Ground` is a layer of the panel's own background (`LayerDrawable(glass, Ground)` in both
layouts), so it lies under the cards, the session row and the cycle bar and is never clipped. Shape: a superellipse
(p = 2.6 — between an oval and the figures' rectangle, no corners), radii 47 % × 50 % of the panel; profile: full only
in the core (d < 0.15), then a squared smoothstep fall to zero at d = 1, before the panel's edges; rendered at ¼ size
and drawn with bitmap filtering + dither. Glass `0xB8000000`, anthracite `0x584D86C8` (dark theme). `BodyHeat.ground`
→ the panel is invalidated when the material changes.
1.1.664 (owner: spread it further sideways, gentler): radii 50 % × 52 % of the panel and one smoothstep fall from
the centre (d = 0) to the panel's sides (d = 1), not squared — the widest, gentlest spread that still ends at zero.

### Full-size figures and a deeper glass relief (owner, 1.1.665)
`BodyHeat.load` takes the figure from Deep Wave's full-size art (`xems/deepwave/<key>-art.webp` glass,
`-classic.webp` anthracite; the 640 px `xems/body/` art is the fallback) — sharp on the tablet in both materials.
Zones, the map, anchors and taps stay on the 640 px map (`f.mw` is the geometry, not the art's size; the zone layers
are drawn with a null source rect; the glass light under a zone pixel is sampled from the scaled art position).
The glass itself (`gen-deepwave-assets.py glass()`) got its relief back (owner: homogeneous inside): shade =
1.3·(0.65·the art's own shading at σ 0.8 + 0.35·the broad light) + 0.9·local contrast (σ 0.8 − σ 4), γ 0.9 —
was 0.18 + 0.95·broad light (σ 7) + 0.9·muscle forms, where the broad light flattened everything.
1.1.666: the spot lives in `FigureLook.spot` / `spotColor` and Deep Wave draws the same one (one ground on both screens).

### 1.1.668 — smooth figure
The art is pre-scaled to the view's size once (`FigureLook.fit`, cached by key + size) and drawn 1:1; it no
longer looks oversharp or pixelated on the tablet.

## The keys ∿ · ▶ · ■ in the Deep Wave family (owner, 1.1.698)

▶ Старт / ❚❚ Пауза are glass keys in the colour of their meaning (green / amber: a faint fill, a 1.5 dp edge, the icon
and the word in the colour; ▶ a shade fuller — the next step); ∿ on = the same amber glass (was a solid amber glow);
■ is the one solid key, a deep wine red (8E2A38 dark / B3343F light). The bright gradients are gone. Sim:
`tools/app-sim/.../sim/SimFocusKeys.java`.

## Key priority and the resting figure (owner, 1.1.716)
"Everything one wash — the main keys don't stand out." Three tiers by how often a key is used: **solid** = the
overall strength + (accent; − its tinted partner, 2 dp edge) and ▶ Старт / ❚❚ Пауза (green / amber, dark icon and
word); ■ stays the deep wine solid; **tinted** = the strength −/+ of Интензитет 1/2 in the channel's colour (+ fuller);
**plain, quieter** = impulse time / Hz and the timer. Deep Wave the same: ▶ Продължи / ❚❚ Пауза solid, «Всички зони»
larger keys. A resting zone takes no colour (the 12 % film read as a hollow); `gen-card-art.py` lifts the resting
muscle a touch over the suit and stretches the light both sides of the muscle's mid tone.
- 1.1.717: the keys' own family `XemsUi.KEY_*` — the earlier glass tones made solid (green 2FBF7E, amber E9A93A,
  wine A63A4C, accent 34C3E0) with dark ink 0E1622 on every solid key; flat, the panels' 16 dp corner, no shadow;
  СТАРТ / ПАУЗА in the skin's voice (bold capitals, spaced, as ОСНОВЕН / АКТИВЕН). Deep Wave's keys take the same.
