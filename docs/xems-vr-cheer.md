# VR cheer — encouraging notes in the headset during any game (spec, owner 2026-12)

**Status (1.1.669-ai, owner 2026-12-16): the notes are OFF (`VrCheer.NOTES_ON = false`).** Without the game's own data
(a Meta Store game such as a tennis sim, no HR band) the movement's kcal are a guess, so nothing is shown in front of
the client's eyes for now. Still on: starting games from the tablet, what plays, the measured movement in the energy.
Ways back on: a per-game MET table from published VR measurements, the HR band, the motion module (docs/xems-motion.md).

Owner: the client in the Quest (EMS suit + the game's movement) gets short encouraging notes he understands at once —
**kcal with a sweet in brackets** (owner 2026-12-16: grams of fat are too small to encourage). Only encouragement, never a warning or "less than last time". With or without the HR band.

## Channel
Tablet computes → sends the text to the bHaptics listener on the headset (UDP, same link as T_ZHIT / T_AUDIO) → the
listener posts a system notification (the only thing Horizon OS draws over a running immersive game: a short strip that
goes by itself). Not a live HUD. Optional: the same line spoken; a short suit wave only when the day's goal is reached.

## What is counted
Net energy (above rest) of the session: `AiEnergy` / `HrGuard.liveKcal()` minus rest — EMS impulses, muscles, weight,
the game's movement (punches from the listener's zone hits; pose where our layer runs) as the exercise term; the HR band
only refines it. Always "≈" and round numbers.

## The note: kcal (sweet)
"Изгори 180 kcal (4 бисквити 🍪)". Milestones (`VrCheer.milestone / sweet`): 45 … 225 by biscuits (45 kcal each), then
every 135 kcal (¼ of a 100 g chocolate bar ≈ 540, ½ slice of pizza ≈ 270): 270 = 1 slice of pizza 🍕, 405 = ¾ chocolate,
540 = a whole chocolate 🍫, 675 = 1¼, 810 = 3 slices of pizza, 945 = 1¾, 1080 = 2 chocolates …
No other foods (no fruit, meat, drinks — owner: nobody trains to burn an apple).

## Alongside (rotate with the ladder)
- Walking: "Колкото 1,5 км ходене" — personal: gross kcal per km for his weight; steps of 0.5 km.
- Muscles: "Всеки мускул вече се стегна 150 пъти" (impulse/pause cycles); "Краката свършиха работата си за днес ✓"
  (personal dose per channel).
- Steadiness: "Трета тренировка тази седмица 💪", "Половината е зад теб", "2 минути до края", "Повече от миналия път ✓"
  (only when true).
- End: one summary — "Днес: 520 kcal (цял шоколад 🍫), колкото 6 км ходене 🔥"; with the XEMS scale weighed before and after, also the measured drop.

## Rules
A note at each new step of the ladder (≥ 1 min apart), walking between them; never the
same line twice; nothing negative; no false precision.

## Scenario (built, 1.1.668-ai + listener 1.5)
- The listener is installed once from the Launcher's catalog; the install grants it (adb, `grant_listener`): display
  over other apps (start a game from the background), usage access (which app is in front), notifications, mic.
- Training screen open + listener open in the headset → the VR sheet ("VR" tile) shows **В очилата**: what plays, a
  chip per game (VR first; ⌂ = the start screen). One tap starts it in the headset (`VrHeadset.launch`). Works for
  any installed game, Meta Store included; the client may also start games himself — the listener reports what is in
  front either way.
- The notes need nothing: they run whenever the listener is linked and the session's kcal rise (any mode: Auto, AI,
  manual — `HrGuard.liveKcal()`, the dial's number), whatever the game. Summary when the training stops or the kcal
  stop rising for 90 s. The last note is shown on the VR sheet ("💬 … · преди 2 мин").
- Pace (`VrCheer.Core`): ≥ 1 min between notes; walking only after the first sweet, a whole km more, ~every 5 min;
  before the listener links nothing is spent (the largest milestone reached comes once it links).

## Movement in the energy (`VrMotion` → `AiEnergy.vrMet`)
MET of the game's movement, set every second, stale after 5 s; added while the impulses run as a continuous exercise
term (`max(exercise of the AI session, VR)`); with the HR band the heart branch already sees it (the larger counts).
- hands + head speed from the layer's pose or XEMS Studio's VIEW: `1.5 + 2.2 · (mean hand speed + 1.5 · head speed)`
  (m/s, 8 s average) — 1 m/s ≈ 3.7, 2.5 m/s ≈ 7;
- punches / min from the listener's zone hits (bHaptics games, Thrill of the Fight): `2.5 + perMin / 25` — 60 → 4.9,
  120 → 7.3;
- a game in front and neither: 2.5 (light play); capped at 9. All [D], Compendium anchors (punching bag 5.5,
  sparring 7.8). The session report (`session-report.html`) does not yet add the VR movement (it recomputes kcal).

## Wire (UDP 47800, `VrWire`, `TabletLink`)
- listener → tablet `T_APPS 0x0A` (≤ 1200 B, parts: "pkg\tlabel\tvr\n" lines) on each new link and on request;
  `T_NOW 0x0B` (160 B, every 2 s): flags (launch / usage / notes allowed) + "pkg\tlabel" in front.
- tablet → listener `T_NOTE 0x86` (160 B: id, kind, text ≤ 128 B UTF-8, cut on a character), `T_APPCMD 0x87`
  (op list / launch / home, id, package). Each sent 3× 250 ms apart; the listener does an id once.
- The listener beside a patched game: the receiver keeps the layer as the main peer and the listener as a second one
  (its HELLO is ACKed, zone hits / sound / apps / now are taken) — before, the two took the link from each other.

## Not yet
Voice of the notes, a suit wave at the goal, "every muscle contracted N times", "third training this week", the
remaining time — data or a channel still missing. Horizon OS showing a third-party notification over every immersive
game is reported by notification-bridge apps, not documented by Meta: to be confirmed on the headset.

## Tests
`sh scripts/vr-cheer-sim/run.sh`: A — the ladder, the walking, the summary, the pace, MET; B — the real listener link
(`TabletLink`) ↔ the real receiver + `VrHeadset` over loopback, beside a fake layer (games, in front, note, start, no
flap).
