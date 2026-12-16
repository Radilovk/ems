# VR cheer — encouraging notes in the headset during any game (spec, owner 2026-12)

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
"Изгори 180 kcal (4 бисквити 🍪)". The bracket picks the largest of three sweets that gives a round count
(½, 1, 1½, 2 … or whole biscuits ≤ 6): biscuit ≈ 45 kcal, slice of pizza ≈ 270, 100 g chocolate bar ≈ 540.
Climbs as the session goes: 1–5 biscuits → ½ chocolate / 1 slice of pizza → ¾ chocolate → 1 chocolate → 1½ … → 2.
No other foods (no fruit, meat, drinks — owner: nobody trains to burn an apple).

## Alongside (rotate with the ladder)
- Walking: "Колкото 1,5 км ходене" — personal: gross kcal per km for his weight; steps of 0.5 km.
- Muscles: "Всеки мускул вече се стегна 150 пъти" (impulse/pause cycles); "Краката свършиха работата си за днес ✓"
  (personal dose per channel).
- Steadiness: "Трета тренировка тази седмица 💪", "Половината е зад теб", "2 минути до края", "Повече от миналия път ✓"
  (only when true).
- End: one summary — "Днес: 520 kcal (цял шоколад 🍫), колкото 6 км ходене 🔥"; with the XEMS scale weighed before and after, also the measured drop.

## Rules
One note per ~3–4 min or at a new step of the ladder; kinds rotate (sweets → walking → muscles → sweets…); never the
same line twice; nothing negative; no false precision.

## To build
Listener 1.5: `T_NOTE` → notification (+ start / stop a game, see the VR coach plan). Tablet: `VrCheer` (ladder, rotation,
summary) fed by the live energy, punches and the session plan.
