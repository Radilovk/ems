# VR coach — the trainer leads a client in the headset (1.1.615-ai)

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

## Floating pult over the cast (`VrCoachOverlay`)
"📺 Картина от очите": asks once for "display over other apps", opens Meta Horizon (`com.oculus.twilight`, Play Store
if missing; `<queries>` added by `apply-vr-bridge.py`), floats a 272 dp card: compact twin + alert, ❚❚/▶ EMS,
❚❚/▶ game, ⌖, ◎, 👍, ↩ XEMS. Drag by the top bar, "–" folds to a bubble (green live / amber alert).

## Tests
- `sh scripts/vr-coach/run.sh` — the real game (headless, simulated player) vs a Python tablet: VIEWs, each CMD once.
- `sh tools/app-sim/run.sh -Dtest=SimVrCoach` — the real APK vs a fake game on loopback: the pult, ❚❚, SAY,
  ⌖, MARK reach the game; screenshots `vr-coach-*.png` (incl. the floating card).
- Game previews: `--say=<text>`, `--mark=<x>,<z>` (desktop args, `build.sh shot`).

## Limits / not yet
- The twin needs XEMS Studio as the Quest app (the APK with the layer); the WebXR browser version has no UDP.
- Cast quality, delay and tablet support are Meta's (Horizon may show black on some tablets).
- Mastogo strength is not on the pult yet (its VR hits come through "Удар във VR").
