# XEMS — agent guide

XEMS Pro = EMS-suit training app for tablets, built by **patching a decompiled vendor APK**
(`com.isaigu.gymapp`, base v0.50 from commit `724be17`) + a **Xiaomi Band 10 quick app** (`band-app/`)
+ a **Cloudflare Worker license server** (`server/`). The user writes Bulgarian → answer in Bulgarian, briefly.
Agent-facing files are in English on purpose (≈2–3× fewer tokens than Cyrillic).

## Token protocol — always
1. **Locate before reading.** `grep -in '<concept>' .claude/MAP.md` — one line per script / Java class / page /
   doc heading, with line count, build-apk.sh position, compile script and purpose. Grep it, never Read it whole.
   Try 2–3 synonyms (EN + domain words: `hz`, `pause`, `band`, `ramp`, `timer`, `license`…) before searching sources.
2. **Big file (>300L)?** `python3 scripts/repo-map.py outline <file>` → methods/defs/sections with line numbers
   → Read with `offset`/`limit` on that range only. Never read a 1000+ line file to find one method.
3. **Docs:** MAP lists every `#`–`###` heading with its line → read just that section.
4. **Search is pre-filtered** by `.ignore`: generated smali (`branding/smali`), `branding/java-stubs`, lockfiles,
   APK/RPK/ZIP/PNG. `branding/java/src` is the source of truth; smali is compiler output. Need smali anyway →
   Bash `grep -rn X branding/smali/` or `rg -uu`.
5. **git is pre-filtered** by `.gitattributes` (`-diff` on smali/apk/rpk/lockfiles → "Binary files differ").
   Use `git log --oneline -15 -- <path>`, `git diff --stat`, `git show --stat <sha>`; `git diff -a` only when the
   smali text itself matters.
6. **Wide sweeps** (many files, only the conclusion matters) → Explore subagent; keep raw dumps out of main context.
7. Long command output → `| tail -40` / `grep -nE 'ERROR|FAIL|Traceback'`. Don't re-read files you just edited.
8. Don't open unless the task needs it: `*.apk`, `*.zip`, `*.rpk`, `Screenshot_*.png`, `docs/*.png`, `build/`,
   `diag-logs/` (crash triage only), `server/src/admin.js` (admin UI HTML).

## How it fits together
- `build-apk.sh`: apktool-decompile base APK → `build/decompiled/` (**wiped every build**) → copy
  `translations/`, `branding/layouts/` → ~70 `scripts/apply-*.py` / `remove-*.py` text-patch smali+XML **in order**
  → `scripts/compile-*-java.sh` (javac + d8 + baksmali: `branding/java/src` → `branding/smali/`) → install smali
  → `verify-*.py` → apktool b → sign → `xems27.apk` + `RELEASE_VERSION`.
  Env: `BETA_MUSIC=1` (default; music/timer/wearable/AI/local stack), `DESIGN_PIPELINE=0`, `SKIP_JAVA_RECOMPILE=0`.
- Compile needs `android-sdk/platforms/android-30/android.jar` + `build-tools/30.0.3/d8` in repo root (gitignored).
  **Missing SDK ⇒ compile scripts silently keep the prebuilt smali ⇒ Java edits are NOT shipped.** Check first.
  Cloud session (no dl.google.com): `bash scripts/setup-android-toolchain.sh` (android.jar from Maven Central, d8 → dx
  wrapper, baksmali). dx ≠ d8 output, so after `compile-*-java.sh` keep only the smali of classes you changed (with
  their `$Inner` classes — never mix dx outer + d8 inner) and `git checkout` the rest of `branding/smali/`.
  Then build the APK with `SKIP_JAVA_RECOMPILE=1 bash build-apk.sh` (else it recompiles everything with dx).
- Patch scripts find anchors in vendor smali (`*_MARKER`, `OLD`/`NEW` constants) — outline shows them as `const`.
- Tests without device: `bash scripts/ble-sim/run*.sh`, `bash scripts/ai-sim/run.sh`, `bash scripts/ai-sim/run-auto.sh`, `bash scripts/music-sim/run.sh`, `bash scripts/bluetens/run.sh`, `bash scripts/mastogo/run.sh`, `bash wiems/xems/run.sh`, `sh wiems/app/test/run.sh`, `bash scripts/fit-sim/run.sh`, `bash scripts/day-sim/run.sh`, `bash scripts/part-sim/run.sh`, `python3 scripts/voice-sim/run.py`, `sh scripts/voice-sim/run-gate.sh`, `sh scripts/voice-sim/run-dfu.sh`, `sh scripts/motion-sim/run.sh`, `sh scripts/motion-sim/run-dfu.sh`,
  `cd band-app && bash scripts/test-band.sh`, `cd server && npm test`, `python3 scripts/ui-map.py --check`,
  `sh scripts/xbody/test.sh`, `sh scripts/xbody/test-panel.sh`, `bash scripts/face-sim/run.sh`, `sh scripts/vr-coach/run.sh`, `sh scripts/vr-sound-sim/run.sh`, `sh scripts/vr-cheer-sim/run.sh`.
- **The whole app off-device: `sh tools/app-sim/run.sh`** (real APK on Robolectric, simulated suit, voice, app clock;
  screenshots + view trees + blink detector) — run it before shipping UI / AI / voice changes (`docs/xems-app-sim.md`).

## Invariants (breaking one = broken release)
- Never edit `build/decompiled/`; change `scripts/apply-*.py`, `branding/`, or Java.
- Java edited → run its compile script (MAP: `compile:X`) and commit the regenerated `branding/smali/`.
- New patch script → add to `build-apk.sh` at the right spot (MAP flags `NOT-IN-BUILD`).
- `branding/java-stubs` can claim `public` for a package-private vendor member → IllegalAccessError on the tablet,
  swallowed by try/catch. Check the real flag in the decompiled smali; `verify-vendor-access.py` guards the build.
- dx-safe Java: **no lambdas, no anonymous inner classes** (use named classes); `MusicPlayerHelper$1` is a build error.
- Never rename/remove `@id/*` (smali hooks bind to them). Login smali only via `apply-login-fix.py`.
- Touching `band-app/src|scripts`, `branding/java|smali`, `translations/`, `scripts/apply-*|compile-*` ⇒ bump
  `RELEASE_VERSION` (versionName `1.1.N-ai`, versionCode +1), rebuild, commit `xems27.apk` + `RELEASE_VERSION`
  (+ both `band-app/*.rpk` if band-app changed). Gate: `python3 scripts/verify-apk-shipped.py --base origin/main`.
- Band version triple must match: `band-app/src/manifest.json` versionCode = `app.ux` `APP_VERSION`
  = `BandAppInstall.VERSION`.
- Commits: `type(scope): summary (band 5.9.N / 1.1.N-ai)` for source, then `Build 1.1.N-ai` for the APK.

## UI standard (owner's requirement — every screen, every level: tablet, band, report, card, PWA)
**Golden rules: `docs/xems-ux-golden-rules.md` — read it before any UI work and run its checklist.**
- **Landscape only (owner, important):** the tablet app runs in landscape — design every screen for a wide, short
  viewport: content side by side (picture | text | controls), rows that slide sideways rather than tall stacks,
  nothing that needs portrait height. (Band 212×520 and phone PWA pages are the exceptions. Since 1.1.310-ai the
  session report and the scale page **no longer turn upright** (owner: rows broke after the turn) — upright exists
  only in the exports: the scale's image / web page (short or detailed) and the report's PDF / image.)
- **Attention priority:** the one thing the user needs now is biggest and first; secondary info smaller or folded;
  rare/edge content (e.g. contraindication lists) behind one question, never a central block.
- **Intuitive:** one-tap choices over typing and dropdowns; plain, warm, natural Bulgarian (no form-speak);
  the next step is obvious; state is visible (sent ✓, changed, loading).
- **Strong aesthetics + interactivity:** consistent kit (`XemsUi` / page tokens), press feedback, smooth
  enter/transition, clear selected state, light and dark themes. Check with a screenshot before shipping.

## Deeper context (read only the section you need — headings/lines are in MAP)
| Topic | File |
|---|---|
| UX golden rules (hierarchy, derive-don't-ask, fewest steps, ⓘ, states) — before any UI | `docs/xems-ux-golden-rules.md` |
| UI bug patterns (seek, overlays, timers, swipe) — read before new UI | `branding/UI-PITFALLS.md` |
| Screens, train-row columns, `@id`s, controls, BLE path | `branding/ui-map.yaml`, `branding/train-controls-map.yaml` |
| Dev workflow, adding UI elements | `branding/DEVELOPMENT.md` (+ `branding/CLAUDE.md`) |
| Shared UI kit `XemsUi` | `docs/xems-ui-kit.md` |
| Band 10 app & link | `band-app/CLAUDE.md`, `docs/xiaomi-band10.md` |
| Smart Session (AI) | `docs/xems-smart-session-spec.md`, `docs/xems-ai-session-implementation.md` |
| AI coach: Smart Session intake + dialogue (Gemini) → plan, advice, live re-tune; client card advice | `docs/xems-ai-coach.md` |
| AI brief: guest taps + free text → Gemini → patch of the planner inputs (`/v1/ai/brief`) | `docs/xems-ai-brief.md` |
| Automatic mode (ready programs) | `docs/xems-auto-mode-spec.md` |
| Exercises: Auto = example only, AI = synced (modes defined there) | `docs/xems-exercise-templates.md` |
| Workouts = impulse maps (blocks = sets), library (302, admin picks), run by map / with AI | `docs/xems-workouts.md` |
| "План" tab, calendar, next client | `docs/xems-plan.md` |
| Saved program as base, personalisation, diskette | `docs/xems-program-fit.md` |
| Face procedures (XEMS arms outputs + Bluetens), physiology, the face studio | `docs/xems-face.md` |
| Deep Wave: passive Aussie-current procedures on the bodytech suit (abdomen / glutes / thighs), its own page, programs, evidence | `docs/xems-deep-wave.md` |
| Absolute limits of every mode (pause from Hz, 2nd impulse ≤ 10 Hz, 60+ ≤ 85 Hz) | `docs/xems-safety-limits.md` |
| Client list rows, search keyboard, quick start | `docs/xems-client-list.md` |
| Training screen focus layout (one client, body figure, rings) | `docs/xems-focus-board.md` |
| The last 48 hours of a client (phone data on five dots), the impulse eased for the day — never the strength | `docs/xems-day.md` |
| Client ↔ tablet ↔ server sync, CF costs | `docs/xems-client-sync.md` |
| A new tablet takes over a studio tablet's everything (server copy, one tap) | `docs/xems-tablet-transfer.md` |
| Suit BT drop → row waits and reconnects | `docs/xems-suit-reconnect.md` |
| Body-composition scale (Lescale P1, direct BLE, WLA25) | `docs/xems-scale.md` |
| Pulse / strength control | `docs/xems-pulse-control.md`, `docs/xems-part-strength.md` |
| EMS physiology (frequency, fatigue model, recovery, energy, rest between sessions) — before touching any of it | `docs/xems-ems-physiology.md` |
| WiEMS unit (WiemsPro): protocol from captures, XEMS driver + XBody panel, `.pklg` decoder | `docs/xems-wiems.md`, `wiems/PROTOCOL.md`, `wiems/README.md` |
| WiEMS light tablet app (8" Lenovo, XBody screen, own APK `wiems/dist/xems-wiems.apk`) | `docs/xems-wiems-app.md` |
| Bluetens TENS pads: BLE text shell (FFE0/FFE1), .lok programs, XEMS module plan | `docs/xems-bluetens.md` |
| MASTOGO H-024B TENS/EMS unit: AT protocol (FFF0), hardware (SYD8811, H-bridge), XEMS page (modulation, exploration) | `docs/xems-mastogo.md` |
| Voice commands module (XIAO nRF52840 Sense mic, Bulgarian, own recordings, DTW) | `docs/xems-voice.md` |
| Motion module: 5 XIAO IMUs (wrists, shanks, T1) → pose, angles, reps; own app `motion/dist/xems-motion.apk` (`sh scripts/build-motion-app.sh`, bump `motion/app/VERSION`), not in xems27.apk | `docs/xems-motion.md` |
| Quest 3 VR haptics → suit (OpenXR layer, UDP, manual mode, zones off) | `vr-bridge/README.md` |
| VR coach: trainer's pult — the client live from above (game VIEW / layer pose in boxing), commands into the game, 📳 cue, round stats, Meta cast + floating pult | `docs/xems-vr-coach.md` |
| The headset's sound → the suit (any game / music): listener capture → 8 bands → VrSound (beat prediction, accents, Hz by tone) | `docs/xems-vr-sound.md` |
| Encouraging notes in the headset (any game): kcal (biscuits · pizza · chocolate), walking km; the trainer starts games from the tablet; the game's movement in the energy | `docs/xems-vr-cheer.md` |
| Accounting: every procedure (Отчетен tablet, daily, append-only), VR headsets' own use report (vr-report/), XEMS admin Отчет, studio admin match with bookings | `docs/xems-usage-log.md` |
| License server | `server/CLAUDE.md`, `docs/xems-license-api.md`, `docs/xems-server-spec.md` |
| XBody EMS unit OS (i.MX53 Yocto, Qt app), our mod → USB stick / SD image; XEMS panel + XIAO BLE bridge | `xbody/CLAUDE.md`, `docs/xbody-os.md`, `docs/xbody-xems-panel.md`, `docs/xbody-protocol.md` |

## Keeping the map true
Added/renamed a script, Java class, page or doc heading → `python3 scripts/repo-map.py` and commit
`.claude/MAP.md` with the change. The SessionStart hook reports if it is stale.
