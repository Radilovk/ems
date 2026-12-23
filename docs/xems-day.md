# The last 48 hours of a client ("Последните 48 часа")

Owner, 2026-12-23: an icon at the client that shows, in one glance, what the last 48 hours say — five dots, a colour and
one word per indicator — and a button that eases the impulse for the day, each parameter by choice. **The system never
sets the strength**: it is the trainer's / the client's, by what they feel now.
48 and not 24: the muscles still carry a training of the day before yesterday; the second day back counts less.

## Where
- Client list row: the phone icon after the scale (`ClientRow`; dimmed while the phone has sent nothing for 48 h).
- Training screen: in the client's chip (`FocusBoard.clientChip`), coloured by the day's level.
- Both open `wearable/DayScreen`: left the levels, right the impulse.

## What is shown (`wearable/DayCore`, pure Java, no AI)
Only what is clear. No value, an impossible value, or no usual level of this client to compare with → no line.

| Line | Shown when | 5 … 1 |
|---|---|---|
| Recovery (HRV) | the client's 14-day norm is known, 0.3–2 × it | ≥ 95 % · ≥ 88 % · > 80 % · ≥ 65 % · less |
| Resting pulse | norm known, within ± 25 | up to +1 · +3 · +5 · +9 · more |
| Sleep | 3–14 h (less = the tracking broke off), today's summary | ≥ 7 · 6¼ · 5½ · 4½ h · less; one lower when the night before was under 5½ h too |
| EMS training | recorded here (≥ 5 min) in the last 48 h | 3 from 24 h on, 2 from 12 h, 1 before |
| Other training | a workout in the last 48 h (none recorded ≠ did not train; one that ends with the EMS is the EMS on the watch) | the second day back × 0.5 (hard × 0.7); minutes × kind (light 0.4, usual 1, hard 1.4): < 15 · 30 · 60 · 100 · more |
| Steps | the 7-day average is known | ≤ 1.1 · 1.4 · 1.8 · 2.5 × usual; under 6 000 always 5, under 9 000 at least 4; yesterday's count one step milder (before a morning hour they are the ones that speak) |

Calories and weight are not shown: without a norm they say nothing about today. The thresholds are practical, not a
medical measure.

**The whole:** needs HRV, pulse or sleep and at least two lines; weights 3 · 2 · 2 · 2 · 2 · 1; HRV and pulse both low
count more; at most two above the worst line, never below it.

## The easing (`DayCore.adapt`, `wearable/DayAdapt`)
| Level | Pause | Soft rise | Frequency (from > 50 Hz, down to 50) | Impulse (from 4 s) |
|---|---|---|---|---|
| 4–5 | — | — | — | — |
| 3 (or good with one line ≤ 2) | +1 s | +0.2 s | — | — |
| 2 | +1 s | +0.3 s | −10 % | — |
| 1 | +2 s | +0.3 s | −15 % | −1 s |

- Never the strength, the second impulse or the depth (µs); never towards harder; under 20 Hz nothing.
- Only in manual training. The Smart Session and Auto get the phone's day as "Днес" (`XemsPhoneActivity`), and since
  1.1.688 sleep, a heavy day and stress there change only the pause and the onset, not the strength (`AiPersonal`).
- For the day: "Върни както беше" puts it back; another client on the suit, or 12 h later, it goes back by itself; ⚙ saved
  as the client's own program and the "last time" settings keep the values from before the easing.
- A value the trainer moves by hand after it is the trainer's: not offered again, not put back.

Tests: `bash scripts/day-sim/run.sh`, `sh tools/app-sim/run.sh -Dtest='SimDay*'` (screens, strength untouched).
