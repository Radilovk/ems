# VR coach — the trainer leads a client in the headset (1.1.615-ai; boxing 1.1.616-ai)

Owner, 2026-12: "on the operator's tablet I want to see all the time what the client sees … over Wi-Fi … make it
simpler and give it better functionality: the trainer guides the client in settings, orientation, practical use —
e.g. front calibration, position". For a client with the Quest 3 + the XEMS suit (or Mastogo).

## Two pictures
| | What | Cost |
|---|---|---|
| **Twin (main)** | XEMS Studio sends a VIEW 15×/s (head, look, hands, next things flying, state); the tablet draws the client from above (`VrTwinView`) | ~2.5 KB/s, no delay, nothing to encode on the headset; only our game |
| **Cast (any game)** | Meta's own cast to the Meta Horizon app (headset: Camera → Cast); XEMS floats a small pult over it (`VrCoachOverlay`) | Android forbids showing another app's picture inside ours — so the pult goes over the picture |

## Wire (UDP 47800, same socket as the impulse dock; mirror `tablet.gd` / `coach.gd` ↔ `VrWire` / `VrView` / `VrCoach`)
- game → tablet `T_VIEW 0x07`, 168 B, only once the tablet answers its CTRL (i.e. the layer is paired); the tablet
  accepts it only from the paired headset's address. Layout in `VrView.java` (game frame: the centred spot, floor 0,
  −Z ahead, cm; yaw 0.1°, + right).
- tablet → game `T_CMD 0x84`, 100 B: op, arg, id, value, text ≤ 63 B UTF-8. The game does each id once and echoes the
  last id in every VIEW; the tablet resends (150 ms, ≤ 6×) until it sees it.
- Ops (`coach.gd Cmd`): RECENTER, PAUSE (arg 1/0), START, FINISH, LEVEL ±1, SAY (gold text in front of the eyes,
  6 s, a tick), SKIP (explanation), TRACK, MARK (x | z << 16 cm; arg 1 = the middle → gold ring + thin beam +
  "Отиди надясно → · 1,2 м"; "✓" and gone once reached), ROOM, TUTORIAL. A coach pause is `pause_reason "coach"`;
  the client's own menu button can still resume.

## Tablet: "Пулт VR" (`VrCoachScreen`, full screen, landscape)
- Opens by itself on the game's first VIEW (if nothing else is open on the training screen); again only after the
  game was gone > 60 s. The "VR" tile opens it while the game sends, else the haptics sheet (it has "🎮 Пулт VR").
- Left: the twin + state line (playing / paused / level, time left, points). Tap the floor = MARK there. The bottom
  pill = the one thing to fix now: hands not seen (red) › off the middle > 0.6 m › looking > 60° away while playing.
  Right edge: head height / standing height (squat).
- Right, by urgency: **Костюм** (❚❚ Спри ЕМС / ▶ Пусни ЕМС = the band's play/pause path: the AI session or the main
  panel's start; ceiling −/+ while the game drives — `VrControl` CTRL_STRENGTH); **Играта** (one smart ▶ Старт /
  ❚❚ Пауза / ▶ Продължи, Ниво −/+, ■ Край, chips: skip / show explanation, next song, next room); **Посока и място**
  (⌖ Центрирай, ◎ Върни в средата); **Кажи му** (8 one-tap messages). Footer: 📺 Картина от очите, ⚙ VR хаптика.
- Absolute limits (SafeGuard.enforce) stay on every send; nothing here goes around them.

## Boxing / any patched game — layer mode (1.1.616-ai)
Owner: "not only our game — the boxing too (the haptic sync is there), the screen and some hints / controller".
- The XEMS OpenXR layer (`vr-bridge/quest-layer`, already inside the patched game) takes the head + both controllers
  from the game's own `xrLocateViews` / `xrLocateSpace` (hooks; game space, metres) and sends `T_POSE 0x08` (80 B)
  15×/s while paired. Tablet → layer `T_BUZZ 0x85` (36 B: hand 1/2/3, count, pulse / gap ms, amplitude): the layer
  plays it with the game's own haptic action for that hand (remembered from the game's last vibration — so a cue works
  once the game has vibrated that hand, i.e. after the first punch); not mirrored back as a game haptic.
- `VrPoseTwin` turns a pose into a `VrView` (`layer = true`) around the tablet's own middle + ahead: the first pose,
  then the trainer's ⌖. Standing height = the highest head since then. A fresh VIEW of XEMS Studio always wins.
- `VrBox` (from the zone hits the bHaptics listener already sends): own punches L / R (hand dots) + average power,
  punches / min, hits taken: head · body · on the guard (forearms); "↺ Нов рунд". Guard down = both hands > 35 cm
  below the head for > 1.5 s while boxing (a punch / hit in the last 8 s).
- Pult in layer mode: the twin closer (2.2 m ahead), a white burst on the punching hand, a ring on the head for a hit
  taken (red head, amber body, blue guard); alerts: controllers not seen › guard down › > 0.9 m off the middle (no
  "looks away" — the opponent moves). Right: Костюм · **Рундът** (numbers, 📳 Лява / 📳📳 Двете / 📳 Дясна,
  👊 Удар във VR) · ⌖ (the picture only; the game itself centres with the Meta button held). No game commands, no
  text in the headset (needs a composition layer over a foreign game — not done). Floating card: ❚❚/▶ EMS, 📳 ×3, ⌖.
- Needs the game patched again with this layer (launcher / `xems_vr_patch.py` take `vr-bridge/prebuilt` from main).
- A Meta Store game (Thrill of the Fight) cannot be patched (re-signed → refused by Horizon OS): no pose, no 📳 —
  only the bHaptics listener's zone hits. The pult still shows "Рундът" from them (1.1.618-ai), no picture.

## Floating pult over the cast (`VrCoachOverlay`)
"📺 Картина от очите": asks once for "display over other apps", opens Meta Horizon (`com.oculus.twilight`, Play Store
if missing; `<queries>` added by `apply-vr-bridge.py`), floats a 272 dp card: compact twin + alert, ❚❚/▶ EMS,
❚❚/▶ game, ⌖, ◎, 👍, ↩ XEMS. Drag by the top bar, "–" folds to a bubble (green live / amber alert).

## Tests
- `sh scripts/vr-coach/run.sh` — the real game (headless, simulated player) vs a Python tablet: VIEWs, each CMD once.
- `sh tools/app-sim/run.sh -Dtest=SimVrCoach` — the real APK vs a fake game on loopback: the pult, ❚❚, SAY,
  ⌖, MARK reach the game; screenshots `vr-coach-*.png` (incl. the floating card).
- `sh tools/app-sim/run.sh -Dtest=SimVrBox` — a fake patched boxing game: poses + zone hits in, the round, guard
  down, 📳 reaches the layer; `vr-box-*.png`. `bash vr-bridge/test/run.sh` — the layer: T_POSE values, T_BUZZ = 2
  runtime pulses, not mirrored.
- Game previews: `--say=<text>`, `--mark=<x>,<z>` (desktop args, `build.sh shot`).

## Limits / not yet
- The twin needs XEMS Studio as the Quest app (the APK with the layer); the WebXR browser version has no UDP.
- Cast quality, delay and tablet support are Meta's (Horizon may show black on some tablets).
- Mastogo strength is not on the pult yet (its VR hits come through "Удар във VR").
