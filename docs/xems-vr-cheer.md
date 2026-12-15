# VR cheer — encouraging notes in the headset during any game (spec, owner 2026-12)

Owner: the client in the Quest (EMS suit + the game's movement) gets short encouraging notes he understands at once —
**not kcal**. Only encouragement, never a warning or "less than last time". With or without the HR band.

## Channel
Tablet computes → sends the text to the bHaptics listener on the headset (UDP, same link as T_ZHIT / T_AUDIO) → the
listener posts a system notification (the only thing Horizon OS draws over a running immersive game: a short strip that
goes by itself). Not a live HUD. Optional: the same line spoken; a short suit wave only when the day's goal is reached.

## What is counted
Net energy (above rest) of the session: `AiEnergy` / `HrGuard.liveKcal()` minus rest — EMS impulses, muscles, weight,
the game's movement (punches from the listener's zone hits; pose where our layer runs) as the exercise term; the HR band
only refines it. Always "≈" and round numbers.

## The ladder (owner: few types, a count that climbs — sweets, because that is what people come to burn)
| Net kcal | Note |
|---|---|
| 45, 90 … 225 | "Вече изгори 1 / 2 / … 5 бисквити 🍪" (45 kcal each) |
| 270 | "Току-що изгори половин шоколад 🍫" (100 g bar ≈ 540) |
| 405, 540, 810, 1080 | "¾ шоколад", "Цял шоколад", "Шоколад и половина", "2 шоколада" |
No other foods (no fruit, meat, drinks — owner: nobody trains to burn an apple).

## Alongside (rotate with the ladder)
- Walking: "Колкото 1,5 км ходене" — personal: gross kcal per km for his weight; steps of 0.5 km.
- Body stores spent (owner: what part of HIS weight went, not "butter"): net energy split by fuel — fat share from the
  intensity (%VO2max; high-frequency EMS mostly glycolytic, `AiEnergy` glycolytic share), the rest glycogen.
  Fat tissue = fat kcal ÷ 7.7 kcal/g (adipose ≈ 85 % lipid, ≈ 10–15 % water — 7.7 already is per gram of tissue,
  pure fat would be 9). Glycogen = carb kcal ÷ 4 kcal/g, each gram binds ≈ 3 g water (released, then excreted).
  Note: "Тялото ти изразходва ≈ 200 г от запасите си — от тях 15 г мазнини" (example 300 net kcal, ~35 % fat).
  Sweat (≈ heat share lost by evaporation ÷ 0.58 kcal/g) is the scale's drop right after, not stores — only in the end
  summary: "На кантара ≈ −0,5 кг; водата се връща с пиенето, мазнините — не". With the XEMS scale before and after,
  the measured drop replaces the estimate.
- Muscles: "Всеки мускул вече се стегна 150 пъти" (impulse/pause cycles); "Краката свършиха работата си за днес ✓"
  (personal dose per channel).
- Steadiness: "Трета тренировка тази седмица 💪", "Половината е зад теб", "2 минути до края", "Повече от миналия път ✓"
  (only when true).
- End: one summary — "Днес: шоколад, 3 км ходене, ≈ 50 г мазнини 🔥".

## Rules
One note per ~3–4 min or at a new step of the ladder; kinds rotate (sweets → walking → muscles → sweets…); never the
same line twice; nothing negative; no false precision.

## To build
Listener 1.5: `T_NOTE` → notification (+ start / stop a game, see the VR coach plan). Tablet: `VrCheer` (ladder, rotation,
summary) fed by the live energy, punches and the session plan.
