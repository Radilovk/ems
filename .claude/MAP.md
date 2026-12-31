# REPO MAP (generated — `python3 scripts/repo-map.py`; do not edit by hand)

Grep this file, don't read it whole: `grep -in <concept> .claude/MAP.md`.
Format: `path` (lines, build/compile info) — purpose. `NL` = line count.
Big file? `python3 scripts/repo-map.py outline <file>` → symbols with line numbers → Read offset/limit.

## scripts/
build:Ln = called at line n of build-apk.sh (sort by n = pipeline order); [VAR] = inside `if` on that env var
(BETA_MUSIC default 1, DESIGN_PIPELINE default 0, SKIP_JAVA_RECOMPILE default 0). NOT-IN-BUILD = dead/manual patch.
- `scripts/add-builtin-exercise.py` (64L) — Make library exercises built-in: their figures ship in the APK (branding/exercises/exercises.json), so the ready progra…
- `scripts/ai-sim/AiExSim.java` (332L) — Offline test of the Smart Session's exercises (AiExercises over AiEngine): whole sessions, synthetic pulse.
- `scripts/ai-sim/AiSim.java` (461L) — Offline scenarios for the Smart Session engine.
- `scripts/ai-sim/AutoSim.java` (2244L) — Offline checks of the automatic mode (docs/xems-auto-mode-spec.md): every program × goal × client profile is planned an…
- `scripts/ai-sim/BriefSim.java` (142L) — The AI brief (ai/AiBrief, docs/xems-ai-brief.md) on the JVM: the local reader, the server answer's parsing, and 20 000 …
- `scripts/ai-sim/CoachSim.java` (118L) — The AI coach (ai/AiCoach, docs/xems-ai-coach.md) on the JVM: the answer's parsing, the input patch, and random replies …
- `scripts/ai-sim/ContinuousSim.java` (144L) — The AI training never stops by itself (owner, 1.1.548): every program, random people, the heart sometimes at its ceilin…
- `scripts/ai-sim/EnduranceSim.java` (79L) — How long a mode holds (ai/Endurance, physiology §3.6 — owner, 1.1.562: "minutes at 80 Hz with a 4 s pause are no proble…
- `scripts/ai-sim/MapSim.java` (364L) — MapClock (the "By the map" runner's clock) over every ready map and a drawn one: exact cycles per block, rest seconds, …
- `scripts/ai-sim/PathNormSim.java` (68L) — PathNorm (Java, on the tablet) must give exactly what scripts/exercise-paths.py gives: dir/*.svg vs dir/*.norm.
- `scripts/ai-sim/TemplateSim.java` (250L) — Offline test of the exercise templates (AutoTemplates) over every active program × profile × history.
- `scripts/ai-sim/WorkoutSim.java` (222L) — The AI's own workout (ai/AiWorkout): parsing and 5 000 random workouts → maps inside every limit.
- `scripts/ai-sim/run-auto.sh` (25L) — Offline test of the automatic mode (AutoCatalog / AutoPlanner / AutoLimits / AutoEngine / AutoTemplates) on the JVM.
- `scripts/ai-sim/run.sh` (10L) — Offline test of the Smart Session engine (branding/java/src/com/isaigu/gymapp/ai) on the JVM.
- `scripts/apply-accent.py` (153L, build:L133[BETA_MUSIC]) — Magenta accent as a second palette, switched in Settings (XemsUi.accentAttach / accentBind).
- `scripts/apply-active-pause-avatar-button.py` (2419L, build:L77) — Active pause avatar button: Hz-style control around the user icon (default mode only).
- `scripts/apply-active-pause-control-fixes.py` (1464L, build:L165) — Fix active-pause control routing, main-mode button styling, and mode-exit behavior.
- `scripts/apply-active-pause-fixes.py` (1368L, build:L75) — Fix active-pause Hz input and persistence (does not change training +/- or slider).
- `scripts/apply-active-pause-pulse-labels.py` (358L, build:L89) — Switch impulse/pause time labels when active pause mode is enabled.
- `scripts/apply-active-pause.py` (929L, build:L74) — Active pause (impulse change during pause) settings and training logic.
- `scripts/apply-ai-session.py` (75L, build:L124[BETA_MUSIC]) — XEMS Smart Session ("AI" button): install ai smali, check the device-cycle hook, Settings → Band.
- `scripts/apply-arms-channel-scale.py` (160L, build:L167) — Apply encode-time arms channel strength reduction (÷5 at 150 µs … ÷10 at 400 µs pulse width) (buwei5 / index 4).
- `scripts/apply-avatar-card.py` (214L, build:L144[BETA_MUSIC]) — Training slot: the client's photo is a button, not part of the slider.
- `scripts/apply-avatar-proportional-lock.py` (85L, build:L88) — Replace avatar column RelativeLayout with proportional AvatarClusterLayout.
- `scripts/apply-avatar-timer.py` (348L, build:L62) — Remove avatar wave fill; show interval seconds only while training is running.
- `scripts/apply-band-app.py` (77L, build:L145[BETA_MUSIC]) — Ship the XEMS band app inside the APK, both languages: band-app/xems-band.rpk (Bulgarian) → assets/xems-band.rpk, band-…
- `scripts/apply-beta-features.py` (95L, build:L105[BETA_MUSIC]) — BETA music sync core: install MusicSync smali + shared strings (player only, no mic).
- `scripts/apply-ble-scan-lifecycle.py` (151L, build:L100) — Stop background BleDeviceManager scan outside the device-connect flow.
- `scripts/apply-bodytech.py` (247L, build:L181) — Bodytech suit (EMSFIT 5.1 hardware, service FE50) driven from the stock XEMS training row.
- `scripts/apply-branding-train-layouts.py` (97L, build:L70[DESIGN_PIPELINE]) — Apply canonical train-screen layouts from branding/design/ at end of build.
- `scripts/apply-branding.py` (235L, build:L50) — Apply branding images to decompiled APK resources.
- `scripts/apply-bt-latency.py` (99L, build:L99) — Minimize Bluetooth command queue latency — write immediately after each ACK.
- `scripts/apply-client-search-fix.py` (91L, build:L56) — Make client-name search case-insensitive.
- `scripts/apply-client-sort.py` (96L, build:L140[BETA_MUSIC]) — Client lists: order + filters ("⇅" next to the search), and the picker hides clients already in a row.
- `scripts/apply-dark-polish.py` (720L, build:L54) — Dark-theme-only UI polish: muscle bar, user list icons, device serial hide.
- `scripts/apply-defaults.py` (80L, build:L94) — Default Bulgarian + dark theme.
- `scripts/apply-design-config.py` (423L, build:L68[DESIGN_PIPELINE]) — Apply branding/design-config.yaml to train row layouts in branding/design/.
- `scripts/apply-device-alias.py` (63L, build:L186) — Own names for the suits in the device list (both connect dialogs), kept on the tablet only.
- `scripts/apply-diag-logging.py` (83L, build:L149[BETA_MUSIC]) — Install MusicDiagLog smali and hook crash handler + application init.
- `scripts/apply-double-impulse.py` (208L, build:L175) — The double impulse (2nd impulse / active pause) per mode: Основен, Кардио, Масаж — not Мускули.
- `scripts/apply-edit-parameter-scroll.py` (68L, build:L93) — Make the impulse/parameter settings dialog scrollable on smaller tablet viewports.
- `scripts/apply-exercise-assets.py` (131L, build:L125[BETA_MUSIC]) — Ship the exercise figures: branding/exercises/exercises.json → assets/xems/exercises.json, and the program pictures: br…
- `scripts/apply-form-theme.py` (96L, build:L59) — Fix dark-theme form fields: LineEditText underline + add-user layout text colors.
- `scripts/apply-guide-tab.py` (283L, build:L98) — Replace the Video tab with a comprehensive styled EMS training and app guide.
- `scripts/apply-hz-controls.py` (1119L, build:L63) — Hz indicator + shared slider/master controls for frequency during training.
- `scripts/apply-impulse-display.py` (42L, build:L60) — Show impulse strength as percent instead of milliamps on the training screen.
- `scripts/apply-interval-timer.py` (701L, build:L115[BETA_MUSIC]) — Interval timer: master button, draggable dial overlay, training sync hooks (settings sheet is Java/XemsUi).
- `scripts/apply-kws-pack.py` (38L, build:L126[BETA_MUSIC]) — Ship the personal wake word's pack: branding/voice/kws-pack.bin → assets/xems/kws-pack.bin (ai/WakeSetup trains the tra…
- `scripts/apply-lang-keep.py` (72L, build:L142[BETA_MUSIC]) — Keep the app's language (bg / en) after Android puts the system locale back.
- `scripts/apply-languages.py` (187L, build:L52) — Limit app languages to Bulgarian and English.
- `scripts/apply-list-theme.py` (46L, build:L55) — Fix connect-dialog list row colors set programmatically in adapters.
- `scripts/apply-live-settings.py` (132L, build:L106[BETA_MUSIC]) — Settings saved from ⚙ Master (right panel) or a row's gear do not interrupt the training.
- `scripts/apply-local-mode.py` (578L, build:L131[BETA_MUSIC]) — Local-only mode: users, programs, history and suits without xemsplus cloud sync.
- `scripts/apply-login-fix.py` (150L, build:L76) — Fix stuck loading spinner on login and post-login navigation.
- `scripts/apply-main-mode-button.py` (613L, build:L78) — Add 'Main' (Основен) as the 4th program mode button (useType=0) with muscle/cardio/massage.
- `scripts/apply-mode-stages.py` (266L, build:L177) — A mode change is a new stage of the same training; the training clock keeps real time (owner, 1.1.493).
- `scripts/apply-muscle-icons.py` (81L, build:L51) — Standardize and apply muscle group icons to decompiled APK resources.
- `scripts/apply-music-player.py` (596L, build:L110[BETA_MUSIC]) — BETA in-app music player: master button + floating overlay player with playlist.
- `scripts/apply-music-seek-fix.py` (177L, build:L111[BETA_MUSIC]) — Allow full 360deg touch on CircleSeekBar when wheel_scroll_only_one_circle=false.
- `scripts/apply-music-sync-controls.py` (176L, build:L109[BETA_MUSIC]) — Music sync: +/- ceiling, block manual slider, lock index/muscle controls.
- `scripts/apply-music-sync-pulse.py` (108L, build:L107[BETA_MUSIC]) — Remove PDU hooks — music-sync drives bean.strenth / slider directly.
- `scripts/apply-music-sync-slider.py` (76L, build:L108[BETA_MUSIC]) — Register circle slider + MA label with MusicSync when TrainViewHolder binds.
- `scripts/apply-music-training-sync.py` (207L, build:L116[BETA_MUSIC]) — Music-sync BLE hooks.
- `scripts/apply-no-vendor-network.py` (111L, build:L135[BETA_MUSIC]) — No request ever leaves the tablet for the vendor's server (xemsplus.com) or any other host through the vendor's code.
- `scripts/apply-part-strength.py` (147L, build:L170) — Selected muscle groups: + / − and the avatar slider change only their impulse strength.
- `scripts/apply-pause-parts.py` (282L, build:L172) — Second impulse per channel: the muscle icon cycles green → yellow → off, yellow changes the second impulse alone.
- `scripts/apply-picker-colors.py` (40L, build:L57) — Client / program / device picker in the app's colours.
- `scripts/apply-plan-tab.py` (68L, build:L147[BETA_MUSIC]) — The "План" tab shows wearable/PlanScreen (appointments from the tablet's calendar, next client) instead of the vendor's…
- `scripts/apply-program-fit.py` (169L, build:L137[BETA_MUSIC]) — Saved program = the base of the manual mode; the row's gear saves it and works while training.
- `scripts/apply-pulse-cycle-hook.py` (97L, build:L123[BETA_MUSIC]) — The pulse-cycle hook of TrainItem$2.onFinish (an ON phase begins) → AiSession.onPulseCycle, which drives the AI session…
- `scripts/apply-quick-start.py` (111L, build:L138[BETA_MUSIC]) — Client list: ▶ quick start in every row, ↻ refresh next to the search (wearable/QuickStart).
- `scripts/apply-ramp-setting.py` (77L, build:L136[BETA_MUSIC]) — Soft rise / fall (ramp) back in the program parameters dialog, in seconds (0.0–2.0 s).
- `scripts/apply-session-report.py` (51L, build:L146[BETA_MUSIC]) — Ship the client report page: branding/report/session-report.html → assets/report/session-report.html, and the shareable…
- `scripts/apply-settings-ui.py` (230L, build:L95) — Settings screen: language + dark/light theme only.
- `scripts/apply-settings-username-theme.py` (64L, build:L92) — Dark-theme username label above avatar in operational settings dialog.
- `scripts/apply-slider-theme.py` (374L, build:L61) — Improve vertical slider track depth and thumb contrast via smali patches.
- `scripts/apply-soft-ramp.py` (91L, build:L143[BETA_MUSIC]) — Tablet-side impulse ramp (train.model.SoftRamp): the suit ignores the PDU ramp bytes.
- `scripts/apply-suit-reconnect.py` (171L, build:L178) — The suit's Bluetooth link drops during a training → the row waits for it and binds it again.
- `scripts/apply-suit-standard.py` (76L, build:L184) — Suit standard XEMS / X-Body per suit, the fourth step of the start picker — only on an unlocked (admin) tablet.
- `scripts/apply-tab-theme.py` (152L, build:L58) — Improve bottom-tab icon contrast in dark mode only.
- `scripts/apply-theme-toggle.py` (112L, build:L96) — Install theme toggle via ThemeUtils (safe resource lookup, no hardcoded ids).
- `scripts/apply-train-index.py` (82L, build:L174) — The 2nd impulse (active pause) turns on from either of its buttons and starts at the main strength.
- `scripts/apply-train-info-column.py` (243L, build:L188) — Training row, column right of the avatar: name on its own line, time + status icons on one row, battery number readable…
- `scripts/apply-train-swipe-delete-fix.py` (81L, build:L148[BETA_MUSIC]) — Disable swipe-delete on empty train slots; guard delete handler against empty items.
- `scripts/apply-train-ui-refinements.py` (271L, build:L64) — Factory-style status icons and compact impulse/pause button labels.
- `scripts/apply-ui-theme.py` (615L, build:L53) — Apply comprehensive UI theme across all app screens.
- `scripts/apply-version.py` (56L, build:L48) — Stamp RELEASE_VERSION (versionName / versionCode) into build/decompiled/apktool.yml — its own step since 1.1.333 (it us…
- `scripts/apply-voice-firmware.py` (32L, NOT-IN-BUILD) — Ship the voice module's firmware inside the APK: voice/xems-voice-sense-plus-ota.zip (sh scripts/voice/build-voice.sh) …
- `scripts/apply-vr-bridge.py` (116L, build:L122[BETA_MUSIC]) — Quest 3 haptic bridge (wearable/vr, vr-bridge/): manifest permissions for the UDP receiver's Wi-Fi locks (WAKE_LOCK → l…
- `scripts/apply-wearable-bridge.py` (503L, build:L120[BETA_MUSIC]) — Notify wearable sync: config modal + floating HR dial (interval-timer style).
- `scripts/apply-wearable-permissions.py` (90L, build:L121[BETA_MUSIC]) — At MainActivity startup ask only for what the suit needs, in one request (wearable/XemsAccess) — the vendor's own stora…
- `scripts/apply-xems-nav.py` (91L, build:L130[BETA_MUSIC]) — XEMS navigation (v1.1.64): page tabs → ☰ menu top-left, bottom bar → module tiles.
- `scripts/arms-sim/ArmsSim.java` (47L) — The arms / calf step as the owner specified it (2026-11-26): ÷D at 400 µs, ÷D/2 at 150 µs, linear; ÷1 = 1:1.
- `scripts/arms-sim/run.sh` (8L) — The arms / calf divider as the owner specified it, on the REAL ChannelStrengthScale (stubbed settings).
- `scripts/ble-sim/band.py` (163L) — Xiaomi Band 8 (FE95 / protobuf V1) simulator — independent of the XEMS Java code. Protocol mirrored from Gadgetbridge X…
- `scripts/ble-sim/run-dual.sh` (25L) — Two bands (Settings → Band → second band): the same simulated Band 9/10 as the client's band (ROLE=hr) and as
- `scripts/ble-sim/run-hr-policy.sh` (33L, build:L158[BETA_MUSIC]) — Offline HR demand policy test (settings/dial/AI vs idle link). No device, no Android SDK.
- `scripts/ble-sim/run-spp.sh` (17L) — Offline protocol test: real XiaomiBandSppClient (JVM, stubbed android.*) vs spp_band.py (Band 9/10 over SPP).
- `scripts/ble-sim/run.sh` (15L) — Offline protocol test: real XiaomiBandBleClient (JVM, stubbed android.*) vs Python Band 8 simulator.
- `scripts/ble-sim/snoop_decode.py` (306L) — Decode a Xiaomi Band 9/10 session (Bluetooth Classic / SPP) from an Android btsnoop_hci.log.
- `scripts/ble-sim/spp_band.py` (391L) — Xiaomi Band 9/10 simulator over Bluetooth Classic (SPP) — written for the XEMS test, independent of the Java client. By…
- `scripts/ble-sim/test_snoop_decode.py` (77L) — Offline test for snoop_decode.py: builds a btsnoop log (v2 auth + encrypted workout-like command, ACL split in two frag…
- `scripts/bluetens/BluetensSim.java` (853L) — Offline test of the Bluetens module (no Android, no pad): the real BluetensShell talks to a simulated pad that answers …
- `scripts/bluetens/import-vendor.py` (137L) — Bluetens programs → branding/bluetens/programs.json (shipped as assets/xems/bluetens.json by apply-exercise-assets.py).
- `scripts/bluetens/lok.py` (243L) — Bluetens .lok program format — parse, build, time estimate (reference for a future Java port).
- `scripts/bluetens/run.sh` (17L) — Offline test of the Bluetens module: the real BluetensShell / BluetensLok / BluetensPrograms / BluetensProgram
- `scripts/build-motion-app.sh` (84L) — "XEMS Движение" — the XEMS Motion app for Android phones / tablets (motion/app, docs/xems-motion.md "The app"): the
- `scripts/build-wiems-app.sh` (86L) — "XEMS WiEMS" — the light tablet app for one WiEMS unit (wiems/app, docs/xems-wiems-app.md): XBody's training
- `scripts/compile-avatar-cluster-java.sh` (49L, build:L81[SKIP_JAVA_RECOMPILE]) — Compile AvatarClusterLayout.java to smali (prebuilt fallback when SDK missing).
- `scripts/compile-bodytech-java.sh` (47L, build:L84[SKIP_JAVA_RECOMPILE]) — Compile the bodytech suit driver (com.isaigu.gymapp.bodytech: BtProto, BtSettings, BtTranslator, BtBridge)
- `scripts/compile-channel-scale-java.sh` (57L, build:L82[SKIP_JAVA_RECOMPILE]) — Compile ChannelStrengthScale.java to smali (prebuilt fallback when SDK missing).
- `scripts/compile-interval-timer-java.sh` (103L, build:L113[BETA_MUSIC,SKIP_JAVA_RECOMPILE]) — Compile interval timer + block program classes from Java to smali.
- `scripts/compile-music-sync-java.sh` (223L, build:L103[BETA_MUSIC,SKIP_JAVA_RECOMPILE]) — Compile BETA music-sync classes from Java to smali (avoids hand-written branch bugs).
- `scripts/compile-softramp-java.sh` (44L, build:L83[SKIP_JAVA_RECOMPILE]) — Compile train/model/SoftRamp.java (the tablet-side ramp + the safety guard hook) to branding/smali/softramp/
- `scripts/compile-wearable-java.sh` (347L, build:L118[BETA_MUSIC,SKIP_JAVA_RECOMPILE]) — Compile the wearable bridge + band UI, the Smart Session and the automatic mode (ai package) from Java to smali.
- `scripts/compile-xems-license-java.sh` (63L, build:L80[SKIP_JAVA_RECOMPILE]) — Compile XemsLicense*.java to branding/smali/widget/
- `scripts/compile-xems-local-java.sh` (88L, build:L128[BETA_MUSIC,SKIP_JAVA_RECOMPILE]) — Compile XemsLocal*.java to branding/smali/widget/
- `scripts/day-sim/DaySim.java` (102L) — wearable/DayCore: what is shown, the levels, and the easing (never harder, never a strength).
- `scripts/day-sim/run.sh` (8L) — Offline test of wearable/DayCore ("Последните 48 часа": levels and the day's easing) on the JVM.
- `scripts/design-apply.sh` (96L) — Sync studio → validate → apply train design → optional APK build
- `scripts/design_config_schema.py` (116L) — Safe bounds and validation for branding/design-config.yaml.
- `scripts/exercise-line-width.py` (208L) — Even line weight for the exercise figures. Some frames of the source drawings (mostly the middle one) are traced with m…
- `scripts/exercise-paths.py` (166L) — SVG path data → absolute M / L / C / Z only, so the app draws it with android.graphics.Path and no SVG library.
- `scripts/face-sim/FaceExport.java` (315L) — The face procedures as one data file (docs/xems-face.md §10) — the single source the XBody panel (C++) and any other de…
- `scripts/face-sim/FaceSim.java` (308L) — Offline test of the face studio's pure parts (docs/xems-face.md): the drawing (FaceArt → SVG, so the picture is looked …
- `scripts/face-sim/check_procedures.py` (98L) — Independent check of branding/face/procedures.json (docs/xems-face.md §10) — read the way the XBody panel will read it,…
- `scripts/face-sim/export.sh` (18L) — The face procedures as one data file (docs/xems-face.md §10): FaceProgram + the automatic mode's plans + FaceArt's
- `scripts/face-sim/run.sh` (19L) — Offline test of the face studio's pure parts (FaceArt / FaceProgram / FaceCourse / FaceTimeline), SVGs into $1.
- `scripts/figure_looks.py` (85L) — The XEMS body figures in two looks, made from the report's full-size art (branding/report/session-report.html, 566×1394…
- `scripts/figure_material.py` (107L) — The figures' material: the owner's settings from the figure tuner (owner, 1.1.720 — "I set the material myself").
- `scripts/fit-sim/SafeSim.java` (90L) — Offline checks of SafeLimits: the absolute limits of every mode (docs/xems-safety-limits.md).
- `scripts/fit-sim/SearchSim.java` (30L) — Offline check of the client search: Cyrillic ↔ Latin phonetic matches (XemsSearch.matches).
- `scripts/fit-sim/run.sh` (15L) — Offline test of ai/SafeLimits (the absolute limits of every mode) and the
- `scripts/fix-body-holes.py` (39L) — Close a gap in the body figures' art (branding/body/*-art.webp) that is not a real gap of the body: male_back had a tra…
- `scripts/gen-body-figures.py` (54L) — The body figures of the Auto live board (ai/BodyHeatView): the report's anatomical art and channel maps (branding/repor…
- `scripts/gen-card-art.py` (311L) — Client card figures from the illustrated art in branding/report/figures/.
- `scripts/gen-deepwave-assets.py` (213L) — Deep Wave's assets (docs/xems-deep-wave.md) → branding/deepwave/, shipped by apply-exercise-assets.py to assets/xems/de…
- `scripts/gen-exercise-library.py` (117L) — branding/exercises/library-src.json (all 302 exercises: names, steps, muscles, pattern) → library.json, the library the…
- `scripts/gen-exercises.py` (97L) — branding/exercises/{programs,exercises}.json → ai/AutoTemplateData.java (the template data as plain Java, so the logic …
- `scripts/gen-program-art.py` (152L) — Program pictures for the tablet (ai/ProgramArt): branding/programs/src/*.webp (full resolution, transparent) → branding…
- `scripts/gen-scale-figures.py` (209L) — The scale page's body figures, from the owner's colour-coded anatomical art (branding/body/scale/src/<sex>.png: front a…
- `scripts/gen-wiems-figures.py` (22L) — The WiEMS app's body figures: the XEMS figures in both looks (scripts/figure_looks.py) at 500 px — the app draws them 3…
- `scripts/install_interval_timer_smali.py` (65L) — Install interval timer stack smali (helper, presets) into decompiled APK (the block program is gone, 1.1.331).
- `scripts/mastogo/MastogoSim.java` (600L) — Offline test of the MASTOGO module: the real MastogoShell talks to a simulated H-024B that answers the way the vendor a…
- `scripts/mastogo/run.sh` (12L) — Offline test of the MASTOGO H-024B module: the real MastogoShell against a simulated unit (no unit, no tablet).
- `scripts/motion/build-motion.sh` (39L) — XEMS Motion sensor firmware → motion/xems-motion-sense.uf2 and motion/xems-motion-sense-plus.uf2 (XIAO nRF52840
- `scripts/motion/cmu2json.py` (169L) — CMU Graphics Lab Motion Capture (mocap.cs.cmu.edu, free for any use) ASF/AMC → motion/mocap/cmu.js, the real human move…
- `scripts/motion/video-compare.py` (33L) — Compare the app's recorded angles (xems-motion-*.csv) with the clip's (video-pose.py): finds the time offset, prints
- `scripts/motion/video-pose.py` (43L) — Video as the truth for XEMS Motion (docs/xems-motion.md 1.15): MediaPipe Pose (heavy) on every 10th of a second
- `scripts/motion-sim/MotionDfuSim.java` (98L) — Offline test of the USB update (wearable/voice/Dfu): a simulated Adafruit nRF52 bootloader decodes every frame — SLIP, …
- `scripts/motion-sim/run-dfu.sh` (37L) — Offline test of the XEMS Motion app's USB loader (motion/app/src/bg/xems/motion/Dfu.java) against a simulated
- `scripts/motion-sim/run.sh` (35L) — Offline end-to-end test of the XEMS Motion module (docs/xems-motion.md): a person → raw IMU (bias, drift, noise) →
- `scripts/motion-sim/tremor-test.sh` (14L) — A living body is never still (owner's log 2026-11-07: the wrists "still" 0 % of the session → the gyro offset never
- `scripts/music-sim/MusicAutoTuneSim.java` (163L) — JVM checks for music → impulse auto-tune.
- `scripts/music-sim/run.sh` (12L) — Auto-tune checks on the JVM. No Android.
- `scripts/part-sim/AllMarked.java` (36L) — Owner's scenario (1.1.449): a training starts, every muscle is marked (1st tap), Интензитет 1 goes up with the double i…
- `scripts/part-sim/ChanFuzz.java` (70L) — Offline test of the focus board's chip slide (PartStrength.channelBy, 1.1.444): random rows, a channel slid up by 20 up…
- `scripts/part-sim/PartSim.java` (500L) — Offline test of the double-impulse button (wearable/DoubleImpulse: tap = setup / off, 5 s → normal, hold = sync) and of…
- `scripts/part-sim/run.sh` (18L) — Offline test of the double-impulse button (setup / off / 5 s / sync) and the second impulse per channel
- `scripts/part-sim/shim/android/os/Handler.java` (10L) — Test shim: the android.jar stub throws in the constructor.
- `scripts/part-sim/shim/android/os/Looper.java` (7L) — Test shim.
- `scripts/prune-languages.py` (73L) — Remove unused locale resource folders, keep only English and Bulgarian.
- `scripts/pull-diag-logs.sh` (69L) — Pull music/crash diagnostic logs from a connected device into diag-logs/ (repo root).
- `scripts/rebrand.py` (99L) — Rename the product in one go: the name lives in branding/brand.json ("name" = the short brand shown in texts, "app_name…
- `scripts/remove-active-pause-settings.py` (106L, build:L91) — Remove active pause controls from program settings; operational screen only.
- `scripts/remove-demo-mode.py` (262L, build:L97) — Remove all demo-mode smali patches and UI hooks from the decompiled APK.
- `scripts/remove-ramp.py` (458L, build:L90) — Remove ramp UI and always send zero ramp bytes to the device.
- `scripts/reorder-muscles.py` (84L, build:L49) — Reorder muscle group columns in train UI layouts (visual only, IDs unchanged).
- `scripts/repo-map.py` (329L) — Token-cheap navigation for agents: generated repo map + per-file outline.
- `scripts/scale-sim/ScaleSim.java` (1853L) — Offline test of the scale protocol and body composition against real captures published by the two MIT projects (sacoma…
- `scripts/scale-sim/run.sh` (14L) — Offline test of the body-composition scale (wearable/scale: protocol A + B, WLA25 body composition) on the JVM,
- `scripts/serve-branding.sh` (15L) — Local web server for branding YAML maps and DEVELOPMENT.md reference.
- `scripts/setup-android-toolchain.sh` (57L) — Java → smali toolchain without the Google Android SDK (cloud sessions: dl.google.com is blocked).
- `scripts/sync-xems-advice.py` (67L) — The advice after a training has ONE source: aidiet `xems-advice.js` (the XB-Studio app's live page, the XBody PWA). The…
- `scripts/test-apk-safety.sh` (118L) — Automated safety test: BETA build must not change login-critical code vs baseline.
- `scripts/toolchain/BakMain.java` (21L) — baksmali "d <dex> -o <dir>" on top of the baksmali library bundled in apktool.jar.
- `scripts/ui-map.py` (126L, build:L67[DESIGN_PIPELINE]) — UI map utilities — validate layouts, explain structure, guide safe edits.
- `scripts/verify-active-pause-routing.py` (284L, build:L166) — Verify master slider and +/- routing stay aligned for active pause.
- `scripts/verify-apk-shipped.py` (227L) — Fail when APK-shipping source changed but xems27.apk was not rebuilt and committed.
- `scripts/verify-arms-channel-scale.py` (67L, build:L168) — Verify arms channel strength scale hook is present in decompiled smali.
- `scripts/verify-beta-safety.py` (79L, build:L151[BETA_MUSIC]) — Fail the build if BETA music hooks touch login-critical classes.
- `scripts/verify-bodytech.py` (59L, build:L182) — Verify the bodytech suit hooks and classes are in the decompiled app (apply-bodytech.py ran, once each).
- `scripts/verify-interval-timer-smali.py` (56L, build:L157[BETA_MUSIC]) — Fail the build if interval timer dialog smali is incomplete (NoClassDefFoundError at open).
- `scripts/verify-login-path.py` (89L) — Fail the build if login -> MainFragment -> NewTrainFragment path looks broken.
- `scripts/verify-music-sync-smali.py` (183L, build:L150[BETA_MUSIC]) — Music player → MasterStrengthControl.setMasterStrength (no PDU hook).
- `scripts/verify-no-missing-classes.py` (42L, build:L190) — Fail the build when app smali references a com.isaigu.gymapp class that no smali file defines.
- `scripts/verify-no-vendor-network.py` (53L, build:L194[BETA_MUSIC]) — Fail the build if a request path to the vendor's server is still open (apply-no-vendor-network.py).
- `scripts/verify-vendor-access.py` (62L, build:L192) — Fail the build when app smali reads a field or calls a method it may not reach from its own package.
- `scripts/verify-wearable-smali.py` (107L, build:L159[BETA_MUSIC]) — Verify wearable bridge smali, xiaomi BLE classes, and train hooks.
- `scripts/voice/build-voice.sh` (35L) — XEMS voice firmware → voice/xems-voice-sense.uf2 (XIAO nRF52840 Sense) and voice/xems-voice-sense-plus.uf2
- `scripts/voice-kws/KwsOwner.java` (45L) — A ready model of one trainer's voice, trained here exactly as the tablet would (KwsTrain.train with the app's pack), sh…
- `scripts/voice-kws/KwsSim.java` (277L) — The personal "тренер" (ai/Kws + ai/KwsTrain) measured with the tablet's own code, the streaming Detector included.
- `scripts/voice-kws/SetupSim.java` (118L) — Two checks that only a tablet would show otherwise: 1.
- `scripts/voice-kws/feat.py` (58L) — Log-mel / MFCC features — the same math as WakeWord.Front (16 kHz, 25 ms window, 10 ms hop, 512 FFT, 26 mel 100–7600 Hz…
- `scripts/voice-kws/proto.py` (331L) — Personal wake word "тренер" — the recipe the tablet will run on its own (prototype + measurement).
- `scripts/voice-kws/run-kws.sh` (9L) — The personal "тренер" (ai/Kws, ai/KwsTrain) measured on the JVM with the tablet's own code.
- `scripts/voice-kws/run-owner.sh` (10L) — A ready voice model (the tablet's own recipe) → branding/voice/kws-owner.bin, shipped as the default.
- `scripts/voice-kws/run-setup.sh` (9L) — The setup's cut and the live detector checked on the JVM. Usage: sh scripts/voice-kws/run-setup.sh <enroll dir with cut…
- `scripts/voice-sim/DfuSim.java` (92L) — Offline test of the USB update (wearable/voice/VoiceDfu): a simulated Adafruit nRF52 bootloader decodes every frame — S…
- `scripts/voice-sim/EarEndSim.java` (98L) — The cloud ear's end of speech (ai/EarEnd) on real speech (16 kHz raw PCM files: any Bulgarian phrases, e.g.
- `scripts/voice-sim/GateSim.java` (49L) — What heard speech may go to the AI (ai/AiVoiceGate) — the phrases a hall really produces.
- `scripts/voice-sim/VoskSim.java` (150L) — "Тренер" by Vosk (the small Russian model — Bulgarian "тренер" sounds the same) with a grammar: the wake word, its look…
- `scripts/voice-sim/WakeSim.java` (220L) — The tablet's wake word "тренер" (ai/WakeWord) on the JVM: espeak-ng says it 3 times (the examples, one speaker at a sli…
- `scripts/voice-sim/run-dfu.sh` (29L) — Offline test of the module's USB update from XEMS (VoiceDfu) — needs the voice firmware built
- `scripts/voice-sim/run-earend.sh` (9L) — The cloud ear's end of speech (ai/EarEnd) on real speech over noise.
- `scripts/voice-sim/run-gate.sh` (11L) — What heard speech may cost an AI call (ai/AiVoiceGate) — noise, filler, stray words, repeats, the rate limit.
- `scripts/voice-sim/run-vosk.sh` (13L) — "Тренер" by Vosk (offline, speaker-independent) — the same phrases as run-wake.sh. Needs espeak-ng, ffmpeg.
- `scripts/voice-sim/run-wake.sh` (9L) — The tablet's wake word "тренер" (ai/WakeWord) on the JVM with espeak-ng speech. Needs espeak-ng, ffmpeg.
- `scripts/voice-sim/run.py` (119L) — Offline test of the XEMS voice recogniser: Bulgarian commands spoken by espeak-ng, recorded as examples, then said agai…
- `scripts/vr-cheer-sim/CheerSim.java` (101L) — The notes of a session, off-device: the ladder, the walking, the summary, the pace; the movement's MET.
- `scripts/vr-cheer-sim/LinkSim.java` (131L) — The listener 1.5 ↔ the tablet over real UDP (loopback): a patched game's layer is paired first, the listener runs besid…
- `scripts/vr-cheer-sim/hook/com/xems/bhspy/TestHook.java` (33L) — The sim's door into the package-private TabletLink.
- `scripts/vr-cheer-sim/run.sh` (21L) — Encouraging notes in the headset + the trainer's hands on it, off-device (docs/xems-vr-cheer.md):
- `scripts/vr-coach/fake_tablet.py` (108L) — Test only (scripts/vr-coach/run.sh): the XEMS tablet's side of the trainer's line, in Python — answers the game's CTRL …
- `scripts/vr-coach/run.sh` (15L) — The trainer's line (docs/xems-vr-coach.md): the real game (vr-workout, headless, simulated player) against a fake
- `scripts/vr-legs/VrLinkHarness.java` (20L) — Test only (scripts/vr-legs/run.sh): the phone side's real VrLink, sending a numbered pose every 20 ms for 4 s.
- `scripts/vr-legs/cmu_legs.py` (122L) — CMU motion capture (mocap.cs.cmu.edu, free for any use) → what the VR legs see and what is true, per clip: the eyes (th…
- `scripts/vr-legs/fake_game.py` (22L) — Test only: the VR game's side of the link, in Python — asks "XEMS-LEGS? <port>" like motion_link.gd and counts what
- `scripts/vr-legs/fake_phone.py` (20L) — Test only: the phone's side for the Godot test — answers the game's "XEMS-LEGS? <port>" like VrLink.java and streams
- `scripts/vr-legs/gen_prior_test.py` (64L) — Parity data for vr-workout/test/prior_test.gd: a held-out CMU clip's inputs (2 s at 60 fps) and what the Python network…
- `scripts/vr-legs/legs_eval.py` (359L) — The game's PadLegs (vr-workout/scripts/game/pad_legs.gd) in Python, run on REAL human movement (CMU, via cmu_legs.py): …
- `scripts/vr-legs/legs_prior.py` (397L) — The learned leg prior for the VR game (owner 2026-11-08: "improve it — real improvements, no needless complications"). …
- `scripts/vr-legs/legs_proto.py` (296L) — VR legs from two shin sensors (vr-workout/scripts/game/pad_legs.gd): the old model (hips under the head, thigh guessed)…
- `scripts/vr-legs/pad_replay.py` (59L) — The VR game's leg recording (vr-workout/scripts/game/legs_log.gd) by its code: fetch, unpack, and look at what the game…
- `scripts/vr-legs/run.sh` (27L) — The VR legs link, both ends for real where they can run (docs/xems-motion.md "VR legs"):
- `scripts/vr-sound-sim/SoundSim.java` (144L) — The headset's sound -> the body, off-device (docs/xems-vr-sound.md): a synthetic track (kick on every beat, snare on 2 …
- `scripts/vr-sound-sim/run.sh` (10L) — The headset's sound → the body, off-device: the listener's band analysis + the tablet's engine on a synthetic track.
- `scripts/xbody/android/src/bg/xems/fleshka/BlockDev.java` (14L) — A disk as bytes: the SD card behind a USB reader (UsbDisk), an image file (FileDev), or either under an undo log.
- `scripts/xbody/android/src/bg/xems/fleshka/CardUpdate.java` (163L) — The XBody unit's own SD card, updated from the phone: find its root partition (the ext one with /opt/xbody), put the mo…
- `scripts/xbody/android/src/bg/xems/fleshka/Ext3.java` (812L) — Just enough ext2/3/4 to put the XEMS mod onto the XBody unit's own SD card from a phone — what build.py --img does with…
- `scripts/xbody/android/src/bg/xems/fleshka/FileDev.java` (32L) — An image file as a disk (host tests; the card's image kept on the phone).
- `scripts/xbody/android/src/bg/xems/fleshka/MainActivity.java` (662L) — XEMS за XBody — prepares the USB stick for the XBody unit from an Android phone or tablet (OTG), the same job PODGOTVI-…
- `scripts/xbody/android/src/bg/xems/fleshka/PhoneServer.java` (115L) — The phone's side of the direct USB link: with USB tethering on, the XBody unit (opt/xems/bin/xems-link) asks http://<ph…
- `scripts/xbody/android/src/bg/xems/fleshka/UndoDev.java` (115L) — Writes through to a disk, but first keeps every 512-byte sector it is about to change, as it was, in a file on the phon…
- `scripts/xbody/android/src/bg/xems/fleshka/UsbDisk.java` (227L) — An SD card in a USB card reader on the phone's OTG port, as raw sectors — no root: the app talks USB Mass Storage (Bulk…
- `scripts/xbody/android/test/CardUpdateMain.java` (38L) — Host test of the app's SD-card update (scripts/xbody/test.sh 13) on image files: apply IMG STICKDIR UNDOLOG the stick's…
- `scripts/xbody/android/test/PhoneServerMain.java` (29L) — Host test of the phone's link server (scripts/xbody/test.sh 7): serves a stick folder like the app's assets.
- `scripts/xbody/build-android.sh` (56L) — "XEMS за XBody" Android app: prepares the USB stick from a phone / tablet (OTG) — the PC tools' job
- `scripts/xbody/build-bridge.sh` (43L) — XIAO nRF52840 BLE bridge firmware → xbody/bridge/xems-bridge.uf2 (double-tap RESET on the XIAO, drop the file on
- `scripts/xbody/build-panel.sh` (23L) — xems-panel for the XBody unit → xbody/overlay/opt/xems/bin/xems-panel (committed, like the APK).
- `scripts/xbody/build.py` (448L) — Build the XBody mod (xbody/overlay + xbody/remove.list) into files for the unit.
- `scripts/xbody/emu-panel.sh` (43L) — Run the ARM xems-panel in qemu on the card's own Qt (fake /dev/fb0 → PNG), fake bridge, scripted taps.
- `scripts/xbody/fetch-base.py` (93L) — Download the XBody base from Google Drive into build/xbody-base/ (gitignored).
- `scripts/xbody/gen-panel-art.py` (25L) — The XBody panel's program icons: Health Icons outline SVGs (CC0, xbody/panel/art/*.svg) painted XBody red (#E21A22), 96…
- `scripts/xbody/gen-panel-body.py` (24L) — The XBody panel's body figures: the XEMS figures in both looks (scripts/figure_looks.py — made from the report's full-s…
- `scripts/xbody/manifest.py` (55L) — Write xbody/base-manifest.tsv from build/xbody-base/rootfs (see fetch-base.py).
- `scripts/xbody/qt-headers.sh` (33L) — Qt 4.8.6 headers matching the card's Qt Embedded (build key "arm linux g++-4 full-config", ARMv7 NEON softfp,
- `scripts/xbody/relink.py` (54L) — Restore the shared-library symlinks the 7z dump flattened to 0-byte files.
- `scripts/xbody/runroot.sh` (15L) — Runtime root for qemu-arm (-L): the card's /lib, /usr/lib (Qt, fonts, plugins) with the flattened symlinks
- `scripts/xbody/sysroot.sh` (48L) — Build the cross sysroot for the XBody unit (armel soft-float, glibc 2.20 on the card):
- `scripts/xbody/test-cable.py` (96L) — xems-xbproxy end to end on the host: a fake serial daemon (upstream), the proxy, a fake xbody_control. python3 scripts/…
- `scripts/xbody/test-net-server.py` (42L) — Stand-in for the license server's /v1/unit/* (scripts/xbody/test.sh 10): HTTPS on 127.0.0.1:<port>. test-net-server.py …
- `scripts/xbody/test-panel.sh` (16L) — XEMS panel core on the host (protocol bytes, safety table, impulse / pause clock, bridge lines, cable shaper)
- `scripts/xbody/test.sh` (465L) — XBody mod pipeline tests, no device needed:
- `scripts/xbody/updater.sh` (106L) — XEMS mod installer for the XBody unit (i.MX53, Yocto 1.7, busybox 1.22 ash).
- `scripts/xbody/xcc.sh` (25L) — Cross g++ for the XBody unit: ARMv7 NEON softfp like the vendor binaries, glibc ≤ 2.19 symbols (card has 2.20),
- `scripts/ble-sim/rt/**` — stubbed android.* + sim harnesses (SppHarness, HrPolicyHarness) for the JVM BLE tests

## Java sources → smali (compile:X = scripts/compile-X-java.sh; X* = catch-all find)

**ai/** (`branding/java/src/com/isaigu/gymapp/ai/`)
- `AiAnnounce.java` (124L, compile:music-sync*,wearable) — The AI training says its steps aloud (owner, 1.1.548): the warm-up, the main part, each new exercise, the recovery, the…
- `AiBrief.java` (760L, compile:music-sync*,wearable) — The AI layer over the automatic mode's planner (owner, 1.1.534 — docs/xems-ai-brief.md).
- `AiChatDrawer.java` (419L, compile:music-sync*,wearable) — The AI's chat during the session (owner, 1.1.543 — docs/xems-ai-coach.md): a panel on the right side, like a messenger …
- `AiCoach.java` (756L, compile:music-sync*,wearable) — The AI coach of the Smart Session (owner, 1.1.535 — docs/xems-ai-coach.md).
- `AiCoachBar.java` (142L, compile:music-sync*,wearable) — The AI during the session (owner, 1.1.543 — docs/xems-ai-coach.md): one thin line above the dock, the training screen s…
- `AiCoachUi.java` (645L, compile:music-sync*,wearable) — The AI coach on screen (owner, 1.1.535 — docs/xems-ai-coach.md).
- `AiEnergy.java` (448L, compile:music-sync*,wearable) — Energy expenditure (kcal) — oxygen uptake, personalised with the user's data and the stimulation actually delivered to …
- `AiEngine.java` (1409L, compile:music-sync*,wearable) — XEMS Smart Session runtime (spec §5–§10).
- `AiExercises.java` (335L, compile:music-sync*,wearable) — The exercises of a Smart Session (pure Java; the stations come from {@link AutoTemplates}).
- `AiGuestScale.java` (101L, compile:music-sync*,wearable) — The scale for a guest (owner, 1.1.624: "Guest mode with the scale"): a person with no card and no row.
- `AiHrFilter.java` (129L, compile:music-sync*,wearable) — §7 — realtime HR validation, EMA smoothing, stimulation-artifact rejection, c_valid.
- `AiLive.java` (477L, compile:music-sync*,wearable) — The AI coach knows what runs now and says what the engine decided (owner, 1.1.564: "like a real trainer: the full data,…
- `AiMapBoard.java` (295L, compile:music-sync*,wearable) — The AI's own workout on the training screen (owner, 1.1.547: "it came out as a small window with no buttons — no chat, …
- `AiModel.java` (219L, compile:music-sync*,wearable) — XEMS Smart Session data model (docs/xems-smart-session-spec.md §1, §3, §4).
- `AiPersonal.java` (301L, compile:music-sync*,wearable) — The client's own profile beyond sex / age / weight / fitness / goal: focus zones and state (the client form's "Зони за …
- `AiPlanner.java` (544L, compile:music-sync*,wearable) — §2.1, §3 (DERIVE) and §4, §6 (PLAN): deterministic plan from the session input.
- `AiProfile.java` (315L, compile:music-sync*,wearable) — The client of a training slot as the AI session and the pulse module see them: sex, age and weight from the client reco…
- `AiRamp.java` (70L, compile:music-sync*,wearable) — The soft rise / fall of the impulse (ms) for the tablet's own ramp (train.model.SoftRamp) — the only ramp: the suit ign…
- `AiRestHr.java` (292L, compile:music-sync*,wearable) — §2 CALIB_REST_HR — resting HR, measured as long as its reliability needs: 10–45 s (median of the last stretch).
- `AiScreening.java` (86L, compile:music-sync*,wearable) — §1.1, §1.2, G11 — input validation and pre-session questionnaire.
- `AiSession.java` (1345L, compile:music-sync*,wearable) — Android side of the Smart Session: owns the engine, feeds it band HR and device cycles, and writes its commands to ever…
- `AiSetupSheet.java` (80L, compile:music-sync*,wearable) — The AI training's preparation (owner, 1.1.543 — docs/xems-ai-coach.md): a temporary window over the training screen tha…
- `AiSpeak.java` (152L, compile:music-sync*,wearable) — What the tablet says aloud — natural Bulgarian sentences, never symbols (owner, 1.1.551: "no colons, no needless signs …
- `AiText.java` (181L, compile:music-sync*,wearable) — Bulgarian-first UI text for the Smart Session (English when the system language is not bg).
- `AiTrain.java` (1689L, compile:music-sync*,wearable) — The AI training (owner, 1.1.537 — docs/xems-ai-coach.md): the automatic mode's ready programs, engine and limits, with …
- `AiUi.java` (2125L, compile:music-sync*,wearable) — Smart Session UI: sidebar "AI" button → full-screen card with a 3-step setup (goal and client · plan · calibration; the…
- `AiViews.java` (318L, compile:music-sync*,wearable) — Canvas-drawn widgets for the Smart Session UI (no resources needed).
- `AiVoiceCmd.java` (640L, compile:music-sync*,wearable) — Spoken commands during an AI training (owner, 1.1.539): "намали краката", "увеличи малко ръцете", "по-дълга пауза", "па…
- `AiVoiceGate.java` (146L, compile:music-sync*,wearable) — What heard speech may cost an AI call (owner, 1.1.554: "extremely economical in requests and AI").
- `AiWizard.java` (1009L, compile:music-sync*,wearable) — The AI training's preparation — ONE screen (owner, 1.1.544: "real use"; docs/xems-ai-coach.md).
- `AiWorkout.java` (252L, compile:music-sync*,wearable) — The AI's own workout (owner, 1.1.538 — docs/xems-ai-coach.md): not a template — the model writes the exercises (dumbbel…
- `AutoBeep.java` (149L, compile:music-sync*,wearable) — The start signal of an automatic session (owner, 1.1.270): every start waits 3 s — three short beeps, one per second, a…
- `AutoBoard.java` (253L, compile:music-sync*,wearable) — The Auto live board built into the training screen (owner, 1.1.278): while an automatic session runs, the training list…
- `AutoCatalog.java` (1393L, compile:music-sync*,wearable) — The ready programs of the automatic mode (spec §5, §6): menu per goal × kind, what each program is, its zones, its phas…
- `AutoCues.java` (369L, compile:music-sync*,wearable) — What the hint card on the training screen says during an automatic session (pure Java): the cue for the pulse / the pau…
- `AutoDynamics.java` (432L, compile:music-sync*,wearable) — The impulse of the automatic mode changes while it runs (owner, 1.1.322 — docs/xems-auto-mode-spec.md §13, docs/xems-em…
- `AutoEngine.java` (2813L, compile:music-sync*,wearable) — Automatic mode runtime (spec §4, §7, §8): walks the plan cycle by cycle and gives each cycle's parameters, planned stre…
- `AutoHints.java` (349L, compile:music-sync*,wearable) — Hint card on the training screen during an automatic session: a small floating card at the top (not modal — the screen …
- `AutoHistory.java` (197L, compile:music-sync*,wearable) — How many sessions a client has had and when the last active one was — for the adaptation and recovery limits of the aut…
- `AutoLimits.java` (188L, compile:music-sync*,wearable) — Hard limits of the automatic mode (spec §4.1 L1–L10, §4.2 windows).
- `AutoLook.java` (445L, compile:music-sync*,wearable) — The training screen while automatic mode owns the suits (calibration and the run): every train row loses the controls t…
- `AutoModel.java` (326L, compile:music-sync*,wearable) — Automatic mode data model (docs/xems-auto-mode-spec.md): the wizard's answers, one device cycle (step), a phase with it…
- `AutoPlanner.java` (324L, compile:music-sync*,wearable) — Program + client → plan with its hard limits (spec §3 modifiers, §3.3 strength envelope, §3.4 dose, §5 zones).
- `AutoSession.java` (2651L, compile:music-sync*,wearable) — Android side of the automatic mode: owns the {@link AutoEngine}, writes each cycle to every participant row with that r…
- `AutoTemplateData.java` (115L, compile:music-sync*,wearable) — GENERATED by scripts/gen-exercises.py from branding/exercises/*.json — do not edit.
- `AutoTemplates.java` (529L, compile:music-sync*,wearable) — The exercises of an automatic session (pure Java; data in {@link AutoTemplateData}, from branding/exercises/).
- `AutoUi.java` (2325L, compile:music-sync*,wearable) — Automatic mode UI (docs/xems-auto-mode-spec.md §2): the "Авто" tile opens a sheet with three short steps — program · cl…
- `AutoViews.java` (1383L, compile:music-sync*,wearable) — The drawn parts of the Auto live board (docs/xems-auto-mode-spec.md §12): the set ring around the exercise, the body he…
- `CloudEar.java` (157L, compile:music-sync*,wearable) — The cloud ear (owner, 1.1.592: "the wake phrase must work the first time; on Huawei nothing listens"): the second stage…
- `CloudVoice.java` (446L, compile:music-sync*,wearable) — The coach's voice (owner, 1.1.559: "least delay, a good voice, free"): Microsoft's neural Bulgarian voice through our s…
- `EarEnd.java` (79L, compile:music-sync*,wearable) — When a listening of the cloud ear is over (1.1.596): the end of speech, seen in the listening's own audio, every 100 ms.
- `Earcon.java` (124L, compile:music-sync*,wearable) — The listening sounds (owner, 1.1.563: "a clear sound when it listens and I can talk — now a beep that sometimes passes …
- `Endurance.java` (162L, compile:music-sync*,wearable) — How long a mode can be held, and the AI training's only automatic safety step (owner, 1.1.562 — docs/xems-ems- physiolo…
- `ExerciseFigure.java` (308L, compile:music-sync*,wearable) — An exercise figure that moves with the impulse: the frames of the exercise (assets/xems/exercises.json, from branding/e…
- `ExerciseLibrary.java` (388L, compile:music-sync*,wearable) — The exercise library on the tablet: all 302 exercises (assets/xems/library.json — names, steps, muscles, position, cost…
- `FloatCard.java` (255L, compile:music-sync*,wearable) — A floating card (the exercise card of Auto and of a map run) the trainer moves and sizes with the fingers: one finger d…
- `FocusBoard.java` (3410L, compile:music-sync*,wearable) — Training screen, focus layout (owner, 1.1.412 — the BodyTech mock-ups): one client fills the place of the rows.
- `FocusClients.java` (383L, compile:music-sync*,wearable) — The focus board's client menu (owner, 1.1.636): ▾ beside the client's name opens it under the chip — another client on …
- `ImpulseGlyph.java` (132L, compile:music-sync*,wearable) — The impulse symbols, drawn as vector paths (no font glyphs, crisp at any size): frequency = a sharp wave, time = a cloc…
- `ImpulseMapView.java` (579L, compile:music-sync*,wearable) — The impulse map as a line: blocks side by side, width = time, colour = frequency (blue low → cyan → green → amber → mag…
- `Kws.java` (455L, compile:music-sync*,wearable) — The trainer's own "тренер" (owner, 1.1.598: "train the model on my voice, on the tablet, no servers"): a small neural k…
- `KwsTrain.java` (355L, compile:music-sync*,wearable) — How the tablet learns the trainer's "тренер" (Kws) from one reading — the same recipe measured on the JVM (scripts/voic…
- `LiveParamSheet.java` (204L, compile:music-sync*,wearable) — The impulse settings during an automatic / AI training (owner, 1.1.601): "Главен" or a tap on the impulse values beside…
- `MapClock.java` (128L, compile:music-sync*,wearable) — Where a map run is (pure Java, for MapRunner and scripts/ai-sim/MapSim.java): impulse blocks advance by counted impulse…
- `MapDynamics.java` (268L, compile:music-sync*,wearable) — The smart impulse of a drawn workout (Програми → ▶ Авто, owner 1.1.324 — docs/xems-workouts.md "Impulse in motion"): th…
- `MapRunner.java` (1181L, compile:music-sync*,wearable) — Runs an impulse map exactly as drawn (Тренировки → "По картата"): every block's Hz, µs, impulse / pause go to all rows;…
- `OutputOwner.java` (85L, compile:music-sync*,wearable) — Who drives the impulse of the rows right now (1.1.331): one answer for every mode, so two writers never fight over the …
- `PathNorm.java` (355L, compile:music-sync*,wearable) — SVG path data → absolute M / L / C / Z only (what {@link ExerciseFigure} draws).
- `ProgramArt.java` (196L, compile:music-sync*,wearable) — The picture of a program by its kind and the client's sex: neon line art, so it always sits on a dark tile — in the lig…
- `ProgramGuide.java` (294L, compile:music-sync*,wearable) — What the ⓘ of a ready program says (owner, 1.1.516 — docs/xems-program-info.md): how this training or procedure works f…
- `ProgramInfo.java` (238L, compile:music-sync*,wearable) — The ⓘ of a ready program card in Auto (owner, 1.1.516 — docs/xems-program-info.md): what this training or procedure is …
- `PulseAdvice.java` (552L, compile:music-sync*,wearable) — Recommended impulses for the manual mode's four modes (Основен · Мускули · Кардио · Масаж) from the client's profile an…
- `SafeLimits.java` (202L, compile:music-sync*,wearable) — Absolute limits of the impulse — every mode, every path to the suit (owner, 1.1.323; docs/xems-safety-limits.md).
- `TalkButton.java` (93L, compile:music-sync*,wearable) — The round button beside the chat's line (owner, 2026-11-25: "the symbol is ugly and I do not understand it").
- `VoiceInput.java` (183L, compile:music-sync*,wearable) — The 🎤 of the AI training (owner, 1.1.537): Android's own speech input — the same Google voice typing the keyboard's mic…
- `VoiceSettings.java` (272L, compile:music-sync*,wearable) — Settings → "Гласово управление" (owner, 1.1.543): teaching the tablet "тренер" is done once per tablet, so it lives her…
- `WakeListener.java` (1726L, compile:music-sync*,wearable) — Hands-free "Тренер, …" for the AI training (owner, 1.1.541 — docs/xems-ai-coach.md), built the way voice assistants are…
- `WakeSetup.java` (395L, compile:music-sync*,wearable) — Teaching the tablet "тренер" (owner, 1.1.541): 3 recordings of the wake word, then "тренировка" once — the look-alike i…
- `WakeWord.java` (753L, compile:music-sync*,wearable) — The wake word "тренер" on the tablet (owner, 1.1.541 — docs/xems-ai-coach.md): a small always-on keyword spotter that u…
- `Workout.java` (603L, compile:music-sync*,wearable) — A workout is an impulse map: a line of blocks.
- `WorkoutStore.java` (270L, compile:music-sync*,wearable) — The studio's own workouts on this tablet (files/xems_workouts.json) plus the ready programs ({@link Workout#presets}).
- `WorkoutsUi.java` (1728L, compile:music-sync*,wearable) — "Тренировки" (main menu): ready maps and the studio's own.

**bodytech/** (`branding/java/src/com/isaigu/gymapp/bodytech/`)
- `BtAus.java` (353L, compile:music-sync*) — "Модулация" (owner, 1.1.372 / 1.1.375): the passive procedures of a bodytech suit — the templates, their phases and the…
- `BtAusRun.java` (278L, compile:music-sync*) — Runs one "Модулация" procedure ({@link BtAus}) on a bodytech suit, phase after phase: every {@link #TICK_MS} it works o…
- `BtAusScreen.java` (635L, compile:music-sync*) — "Модулация" (owner, 1.1.372; was "Австралийски ток"): one passive procedure of the 1–2 kHz current (atrophy, passive li…
- `BtAusTest.java` (510L, compile:music-sync*) — Aussie test on a bodytech suit for the face (owner, 2026-12-06 — docs/xems-bodytech.md, "Aussie face test"): the simple…
- `BtBeep.java` (106L, compile:music-sync*) — Sound signals of a bodytech suit, from the tablet (owner; 1.1.360 scheme): start = one long HIGH tone, pause = one long…
- `BtBridge.java` (1072L, compile:music-sync*) — A bodytech suit (EMSFIT 5.1 hardware, service FE50) driven from the stock XEMS training row.
- `BtFull.java` (271L, compile:music-sync*) — The row's gear on a bodytech suit → "Пълни параметри": every channel's own strength, Hz, width and waveform, separately…
- `BtGear.java` (133L, compile:music-sync*) — Hook: TrainViewHolder$1.onNoDoubleClick (the row's gear, scripts/apply-bodytech.py).
- `BtLoad.java` (276L, compile:music-sync*) — ▶ on a bodytech row while its suit is being programmed (~3 s after connect / stop, BtBridge): the start waits — the row…
- `BtProto.java` (167L, compile:music-sync*) — Bodytech (EMSFIT 5.1, com.emsfit.way8) suit protocol (copy of bodytech/probe Proto without logging) — every encoding mi…
- `BtSettings.java` (653L, compile:music-sync*) — The owner's bodytech setup, one per tablet (SharedPreferences "xems_bodytech").
- `BtSettingsSection.java` (508L, compile:music-sync*) — Settings → "Костюм bodytech": the eight channels of a bodytech suit, each with the XEMS channel (one of ten) that drive…
- `BtTest.java` (193L, compile:music-sync*) — Feel a channel in Settings → Костюм bodytech: hold ▶ on a channel and the plain EMS impulse (85 Hz, 360 µs) runs on it …
- `BtTranslator.java` (897L, compile:music-sync*) — XEMS suit commands → bodytech frames (bodytech/PROTOCOL.md) for ONE suit.
- `DeviceAlias.java` (140L, compile:music-sync*) — Own names for the suits in the device list (owner, 1.1.353): long-press a row (or tap its "i") → a name of one's own.
- `DwArt.java` (1754L, compile:music-sync*) — Deep Wave's drawn parts (docs/xems-deep-wave.md §UI), all native, no bitmaps of text: <ul> <li>{@link Theme} — the bran…
- `DwDevices.java` (320L, compile:music-sync*) — «Свържи устройство» on the Deep Wave page (owner, 1.1.687): the devices near, found here, one tap connects — never the …
- `DwModel.java` (934L, compile:music-sync*) — Deep Wave (owner, 2026-12-15 — docs/xems-deep-wave.md): passive body procedures of the Australian current (Aussie, Ward…
- `DwRun.java` (384L, compile:music-sync*) — Runs one Deep Wave program ({@link DwModel}) on a bodytech suit: every {@link #TICK_MS} it works out the phase, each zo…
- `DwScreen.java` (2477L, compile:music-sync*) — Deep Wave (owner, 2026-12-15 — docs/xems-deep-wave.md): its own full-screen page, menu ☰ → "Deep Wave", for the passive…
- `DwStore.java` (225L, compile:music-sync*) — Deep Wave's memory on this tablet (prefs "xems_deepwave"), per client (TrainUser.id; 0 = a guest, nothing kept): the se…
- `FigureLook.java` (229L, compile:music-sync*) — The material of the body figures (owner, 1.1.651): the report's anthracite or Deep Wave's fine glass, one choice for th…
- `FigureMaterial.java` (309L, compile:music-sync*) — The figures' material as the owner sets it (owner, 1.1.720 — "I set the material myself, with sliders, in the settings"…
- `FigureTuner.java` (473L, compile:music-sync*) — Settings → "Вид на фигурите" (owner, 1.1.720 — "the tool we made, in the app's settings, with the figures shown as they…
- `SuitStandard.java` (425L, compile:music-sync*) — The suit's channel standard, per suit (owner, 1.1.421 / 1.1.422): XEMS (the stock wiring) or X-Body.
- `WiBridge.java` (485L, compile:music-sync*) — A WiEMS unit ("WIEMS - EMS Device", WiemsPro) driven from the stock XEMS training row — docs/xems-wiems.md.
- `WiProto.java` (187L, compile:music-sync*) — WiEMS unit (WiemsPro "WIEMS - EMS Device", app com.medcab.wiems 1.8.45) — frames as wiems/PROTOCOL.md decoded them from…
- `WiTranslator.java` (278L, compile:music-sync*) — XEMS suit commands → WiEMS unit operations ({@link WiProto}) for ONE unit.

**dialog/** (`branding/java/src/com/isaigu/gymapp/dialog/`)
- `IntervalTimerHelper.java` (1927L, compile:interval-timer,music-sync*) — Master-panel interval timer: floating dial (AlertDialog overlay, never addView on decor) and a settings sheet built wit…
- `ModalInfoHelper.java` (107L, compile:music-sync*) — Themed info modal shared by music player and interval timer.
- `MusicDial.java` (331L, compile:music-sync*) — Compact music player — the same floating dial as the interval timer and the HR dial: 192 dp ring (track progress; drag …
- `MusicPlayerHelper.java` (2459L, compile:music-sync*) — 
- `MusicPlaylistEntry.java` (22L, compile:music-sync*) — 
- `MusicPlaylistStorage.java` (74L, compile:music-sync*) — Persists playlist URIs between sessions.
- `MusicTrackLabel.java` (114L, compile:music-sync*) — Resolve a human-readable track title from metadata tags or file name.
- `ParamAdvice.java` (264L, compile:music-sync*) — "Препоръка" in the row's ⚙, on top of every mode tab (Основен · Мускули · Кардио · Масаж): the impulse the client's pro…
- `ParamDialogUi.java` (390L, compile:music-sync*) — The program parameters dialog (row ⚙ and ⚙ Master) in the look of the other XEMS menus: a rounded card, the four mode h…
- `PauseSetting.java` (161L, compile:music-sync*) — "Двоен импулс" in the program parameters dialog, per mode: Основен (under the pulse width), Кардио and Масаж (under the…
- `RampSetting.java` (262L, compile:music-sync*) — Soft rise / fall of the impulses in the program parameters dialog (per user and from the master settings — both use Edi…
- `TimerPreset.java` (130L, compile:interval-timer,music-sync*) — Named interval timer configuration stored on device.
- `TimerPresetStorage.java` (89L, compile:interval-timer,music-sync*) — Local named timer presets (interval + block program).

**train/model/** (`branding/java/src/com/isaigu/gymapp/train/model/`)
- `SoftRamp.java` (561L, compile:music-sync*,softramp) — Soft rise / fall of the impulse, done by the tablet: the suit ignores the ramp bytes of the work-params PDU, so the str…

**train/utils/** (`branding/java/src/com/isaigu/gymapp/train/utils/`)
- `ChannelStrengthScale.java` (201L, compile:channel-scale,music-sync*) — Encode-time correction for per-channel impulse strength sent over BLE.
- `MasterStrengthControl.java` (346L, compile:music-sync*) — External control channel for master impulse strength (MA / circle slider).
- `MusicAutoTune.java` (348L, compile:music-sync*) — Picks music-sync settings from a track's own envelope so the impulse follows how the body reads it: separate hits versu…
- `MusicDiagLog.java` (151L, compile:music-sync*) — Persistent diagnostic log for music player and uncaught crashes.
- `MusicPlayerEngine.java` (765L, compile:music-sync*) — Decode audio file to loudness + rhythm envelopes, play via MediaPlayer, drive sync from playback position.
- `MusicSync.java` (1435L, compile:music-sync*) — Music player → {@link MasterStrengthControl#setMasterStrength(int)}.
- `MusicSyncBridge.java` (39L, compile:music-sync*) — Hooks from patched training UI into music sync.
- `MusicUriSource.java` (64L, compile:music-sync*) — Open SAF/content URIs reliably for decode and playback.
- `PartLook.java` (665L, compile:music-sync*) — What the row shows, main impulse (green) or second impulse (yellow), per control.
- `PartStrength.java` (847L, compile:music-sync*) — Selected muscle groups (channels) on the training screen: + / − and the avatar slider change the impulse strength of th…
- `ProgramLive.java` (505L, compile:music-sync*) — Hook: TrainItem.setTrainProgram (scripts/apply-live-settings.py) — the parameters saved from ⚙ Master (the right panel)…
- `SoundEnvelopeMapper.java` (71L, compile:music-sync*) — Perceptual (log/dB) loudness mapping for music → impulse strength.

**wearable/** (`branding/java/src/com/isaigu/gymapp/wearable/`)
- `BandAppInstall.java` (303L, compile:music-sync*,wearable) — The XEMS app on the band (Band 9 / 10) installs and updates itself: once the band is connected over the classic link an…
- `BandLaunch.java` (107L, compile:music-sync*,wearable) — Open the XEMS app on the band from XEMS: the Settings button (and {@link BandRemote} at the start of a workout).
- `BandMacFinder.java` (191L, compile:music-sync*,wearable) — Finds the band's MAC when the Mi Fitness log gave only the key: the tablet's paired and connected Xiaomi bands first, t…
- `BandPairing.java` (717L, compile:music-sync*,wearable) — The one place a band is paired: read the key + MAC from the newest Mi Fitness log (a key without a MAC → the band is fo…
- `BandRemote.java` (1095L, compile:music-sync*,wearable) — XEMS on the wrist without installing anything: the band's own music screen becomes the training remote.
- `BandWorkout.java` (114L, compile:music-sync*,wearable) — The band owner's training also runs as a native workout on the band: XEMS starts, pauses, resumes and finishes it, the …
- `CardPublisher.java` (137L, compile:music-sync*,wearable) — The client's card goes up the moment a training is saved — no timer, no opened report needed.
- `ClientPrograms.java` (162L, compile:music-sync*,wearable) — The client's own settings per program ("Иван · Test"): written by the row's diskette and by the row's ⚙ save, loaded wh…
- `ClientRow.java` (563L, compile:music-sync*,wearable) — One row of the client list (Потребители), made for the trainer's glance: photo, the two names, the goal, then compact i…
- `ClientSort.java` (830L, compile:music-sync*,wearable) — Order and filters of the client lists — the Потребители tab and the client / program / device picker.
- `DayAdapt.java` (239L, compile:music-sync*,wearable) — The day's easing of one client's impulse (DayScreen): pause, frequency, soft rise, impulse length — for this visit only.
- `DayCore.java` (216L, compile:music-sync*,wearable) — "Последните 48 часа" (owner, 2026-12-23): what the client's phone and the last EMS training say, each on a scale of 1–5…
- `DayScreen.java` (558L, compile:music-sync*,wearable) — "Последните 48 часа" (owner, 2026-12-23): one tap at the client — every known indicator on five dots with one word, and…
- `DoubleImpulse.java` (1437L, compile:music-sync*,wearable) — The row's yellow double-impulse button (owner, 1.1.383 — in the place of the diskette; the row's settings are saved fro…
- `EmsBleCoexist.java` (39L, compile:music-sync*,wearable) — Pause EMS suit BLE scan while the band HR session is active (same radio).
- `HrChartView.java` (298L, compile:music-sync*,wearable) — Live HR chart: faint zone bands, the HR line in zone colours with a soft fill, the rest / limit / ceiling lines, a puls…
- `HrDemandPolicy.java` (65L, compile:music-sync*,wearable) — When the band should measure heart rate (realtime 8/45).
- `HrGuard.java` (343L, compile:music-sync*,wearable) — Pulse module driver: feeds {@link HrGuardCore} with band HR and the running program, and writes its factors to the runn…
- `HrGuardCore.java` (823L, compile:music-sync*,wearable) — Pulse module: heart-rate driven control of the impulse output, without any extra input.
- `HrHistory.java` (126L, compile:music-sync*,wearable) — Heart-rate samples of the last hour (ring buffer) for the HR panel: chart, averages and time in zones.
- `ManualDefaults.java` (71L, compile:music-sync*,wearable) — The manual mode's starting values: a client who comes into a training slot gets their own saved settings for that progr…
- `MasterKeys.java` (146L, compile:music-sync*,wearable) — The master + / − keys of the training screen (@id/allAdd, @id/allminus — owner, 1.1.385): a pale red + and a pale green…
- `NextClient.java` (744L, compile:music-sync*,wearable) — The next client from the calendar: shortly before the appointment, when nothing runs on the tablet, asks the trainer an…
- `NextPlan.java` (446L, compile:music-sync*,wearable) — A client's settings for the next training: what was used last time (kept when a training ends) and a recommendation fro…
- `NotifyHaForegroundService.java` (123L, compile:music-sync*,wearable) — Keeps direct BLE HR alive while the dial is connected (Huawei battery saver).
- `NotifyWearableBridge.java` (738L, compile:music-sync*,wearable) — Wearable HR bridge — direct BLE only (auth key + MAC).
- `PartPick.java` (290L, compile:music-sync*,wearable) — The muscle-group icons on the training screen (owner, 1.1.386 — the cycle of 1.1.366 back): <ul> <li>1st tap — green: +…
- `PlanScreen.java` (1013L, compile:music-sync*,wearable) — The "План" tab: today's (or the week's) appointments from the tablet's calendar, each with its client, held ✓ / missed …
- `ProgramFit.java` (180L, compile:music-sync*,wearable) — The manual mode's programs, exactly as the trainer sets them (owner, 1.1.323: no automatic adaptation in the manual mod…
- `QuickStart.java` (259L, compile:music-sync*,wearable) — Client list (Потребители): <ul> <li>▶ at the end of every row: the client's last program (their saved one, else the las…
- `ReportBridge.java` (619L, compile:music-sync*,wearable) — window.XemsReport in the report page.
- `ReportScreen.java` (83L, compile:music-sync*,wearable) — Client history and training reports: a full-screen page (assets/report/session-report.html) drawn from the recorded ses…
- `SafeGuard.java` (194L, compile:music-sync*,wearable) — The absolute limits (ai/SafeLimits) on a training row, right before the suit gets it: called by train.model.SoftRamp at…
- `Schedule.java` (516L, compile:music-sync*,wearable) — The studio's appointments from the tablet's own calendar (Acuity → Google Calendar sync, or any calendar the tablet sho…
- `SearchPad.java` (600L, compile:music-sync*,wearable) — Our own search keyboard for the client searches (Потребители, the client / program / device picker), made for a tablet …
- `SecondParts.java` (182L, compile:music-sync*,wearable) — The second impulse's own strength per channel, kept per client.
- `SessionInts.java` (41L, compile:music-sync*,wearable) — Growable int array for the per-second session columns.
- `SessionRec.java` (427L, compile:music-sync*,wearable) — One training of one client, one sample per second: what the suit got (main strength, the ten channel shares, Hz, µs, im…
- `SessionRecorder.java` (500L, compile:music-sync*,wearable) — Records every training on the tablet, one sample per second per slot, for the client report.
- `SessionStore.java` (151L, compile:music-sync*,wearable) — Recorded trainings on the tablet: files/xems_sessions/index.json (one summary per training, all clients) and s_&lt;id&g…
- `SessionUploader.java` (162L, compile:music-sync*,wearable) — Sends what the client's training analysis needs (the summary + the per-second record from files/xems_sessions, gzip-com…
- `SignalProbe.java` (198L, compile:music-sync*,wearable) — Three quick taps on a row's Bluetooth signal icon show how close the suit is — 0..100 %, no metres or dBm (owner, 1.1.4…
- `SuitReconnect.java` (465L, compile:music-sync*,wearable) — The suit's Bluetooth link dropped during a training: the row stays (client, program, time left, all settings), paused a…
- `TrainIndex.java` (158L, compile:music-sync*,wearable) — The index buttons around the avatar (MA, Hz, 2nd-impulse MA, 2nd-impulse Hz): <ul> <li>a selection clears itself 5 s af…
- `WearableBandPicker.java` (207L, compile:music-sync*,wearable) — Pick the band from the phone's paired (bonded) Bluetooth devices — no scan, no location permission.
- `WearableBleDiagLog.java` (191L, compile:music-sync*,wearable) — Ring-buffer + file log for direct BLE HR (pull via adb: externalFilesDir/diag-logs/wearable-ble.log).
- `WearableBlePermissions.java` (176L, compile:music-sync*,wearable) — Runtime BLUETOOTH_CONNECT + BLUETOOTH_SCAN (Android 12+) — required for GATT connect/discover.
- `WearableConfig.java` (440L, compile:music-sync*,wearable) — Persisted settings for direct BLE wearable sync.
- `WearableHrPanel.java` (324L, compile:music-sync*,wearable) — The "i" of the HR dial: what matters during a session, drawn — the HR now with its zone, the HR chart (5 / 15 min / all…
- `WearableLivePanel.java` (340L, compile:music-sync*,wearable) — "Band data" panel: every live field from 8/47, event rate, share the raw recording.
- `WearableSettingsSection.java` (648L, compile:music-sync*,wearable) — Settings → Band: the only place where the band MAC and auth key are entered.
- `WearableSyncHelper.java` (1351L, compile:music-sync*,wearable) — Wearable sync UI: config modal + floating HR dial (same pattern as interval timer).
- `WearableUi.java` (238L, compile:music-sync*,wearable) — Shared text, colors and small view builders for the band UI (no new resource IDs).
- `XemsAccess.java` (96L, compile:music-sync*,wearable) — At the first start only what the suit needs right away, in one system request: location (Android scans Bluetooth only w…
- `XemsAutoStart.java` (72L, compile:music-sync*,wearable) — After an update the app opens by itself (owner's requirement): Android tells the updated app (MY_PACKAGE_REPLACED) and …

**wearable/bluetens/** (`branding/java/src/com/isaigu/gymapp/wearable/bluetens/`)
- `BluetensAdvert.java` (90L, compile:music-sync*,wearable) — Tells a Bluetens pad by its advert the way the vendor app does (docs/xems-bluetens.md) — pure Java: manufacturer data t…
- `BluetensDocStart.java` (62L, compile:music-sync*,wearable) — A script into every page of one origin <b>before the page's own code</b> — what androidx.webkit's {@code WebViewCompat.…
- `BluetensEditor.java` (427L, compile:music-sync*,wearable) — The manual module of the Bluetens page: the trainer sets every parameter and keeps the result as a program of their own…
- `BluetensFace.java` (325L, compile:music-sync*,wearable) — The Bluetens pads as a face device (docs/xems-face.md §9): up to three devices, each on its own site of the procedure (…
- `BluetensLibrary.java` (231L, compile:music-sync*,wearable) — The Bluetens app's programs inside XEMS (owner, 2026-10-14: "every program of the native Bluetens app, by body part — n…
- `BluetensLink.java` (396L, compile:music-sync*,wearable) — One Bluetens pad over BLE for as long as the Bluetens screen is open: connect, notify on FFE1, then hand the bytes to {…
- `BluetensLok.java` (302L, compile:music-sync*,wearable) — The Bluetens program file (.lok) — pure Java, the same grammar and serialisation as the vendor app (see docs/xems-bluet…
- `BluetensMini.java` (282L, compile:music-sync*,wearable) — The Bluetens window folded to a pill that floats over XEMS (owner, 2026-10-14: "minimised, Bluetens keeps working; XEMS…
- `BluetensProgram.java` (272L, compile:music-sync*,wearable) — A Bluetens program the trainer makes (owner, 2026-10-13: "I want control over the parameters, with programs I create — …
- `BluetensPrograms.java` (385L, compile:music-sync*,wearable) — XEMS's own programs for the Bluetens pads — built here, never copied from the vendor (docs/xems-bluetens.md).
- `BluetensScan.java` (99L, compile:music-sync*,wearable) — Finds Bluetens pads while the screen is open ({@link BluetensAdvert} tells a pad); results on the main thread.
- `BluetensScreen.java` (2203L, compile:music-sync*,wearable) — The Bluetens page (dock → "Bluetens"): a tool of its own, apart from the suit and its training — owner, 2026-10-13.
- `BluetensShell.java` (975L, compile:music-sync*,wearable) — The conversation with one Bluetens pad — pure Java, no Android (the BLE link only moves bytes; the offline test drives …
- `BluetensStore.java` (78L, compile:music-sync*,wearable) — The trainer's own Bluetens programs on this tablet (prefs "xems_bluetens", key "progs": one line each).

**wearable/face/** (`branding/java/src/com/isaigu/gymapp/wearable/face/`)
- `FaceArt.java` (560L, compile:music-sync*,wearable) — The anatomy layer of the face studio (docs/xems-face.md §9) — pure Java, no Android.
- `FaceAuto.java` (311L, compile:music-sync*,wearable) — The XEMS suit as a face device: the automatic mode runs the face programs ({@code AutoCatalog.FACE*}: the arms channel …
- `FaceCourse.java` (103L, compile:music-sync*,wearable) — A client's course of one face procedure — pure Java (the studio keeps the dates in prefs "xems_face", one line per clie…
- `FaceDevice.java` (108L, compile:music-sync*,wearable) — What the face studio needs from a device (docs/xems-face.md): the XEMS suit through the automatic mode ({@link FaceAuto…
- `FaceProgram.java` (360L, compile:music-sync*,wearable) — The face procedures as the studio sells them (docs/xems-face.md) — pure Java.
- `FaceRing.java` (150L, compile:music-sync*,wearable) — The run's dial: the three phases as arcs (wake-up · work · let-go) with the time done filled, the time left big in the …
- `FaceStudio.java` (1444L, compile:music-sync*,wearable) — The face studio (owner, 2026-11-06 — docs/xems-face.md): one full-screen page for the face procedures, the same for the…
- `FaceTimeline.java` (185L, compile:music-sync*,wearable) — Where a face procedure is at a moment — pure Java.
- `FaceView.java` (279L, compile:music-sync*,wearable) — The face studio's picture: the owner's face image (assets/xems/face/face.webp) with the anatomy layer of {@link FaceArt…

**wearable/mastogo/** (`branding/java/src/com/isaigu/gymapp/wearable/mastogo/`)
- `MastogoLink.java` (371L, compile:music-sync*,wearable) — One MASTOGO H-024B over BLE for as long as its page is open: service FFF0, notify on FFF4, write on FFF5 (the vendor ap…
- `MastogoModes.java` (189L, compile:music-sync*,wearable) — The 26 firmware programs of the MASTOGO H- unit as the vendor's own DOMAS app (com.roblink.domas 3.1.1, device "Hawk TE…
- `MastogoScan.java` (124L, compile:music-sync*,wearable) — Finds MASTOGO H- units (the vendor app's name prefix) while the page is open; results on the main thread.
- `MastogoScreen.java` (2492L, compile:music-sync*,wearable) — The MASTOGO page (menu → "Mastogo"): the H-024B TENS / EMS unit, apart from the suit — owner, 2026-10-27 ("I want the m…
- `MastogoShell.java` (1630L, compile:music-sync*,wearable) — The conversation with one MASTOGO H-024B (DOMAS "Candy TENS 3S", board ZX-571C, SYD8811) — pure Java, no Android: the B…
- `MastogoStore.java` (141L, compile:music-sync*) — The trainer's own MASTOGO combinations and program notes (owner, 2026-10-27: "combinations and notes") — pure Java, the…

**wearable/scale/** (`branding/java/src/com/isaigu/gymapp/wearable/scale/`)
- `GuestWeigh.java` (531L, compile:music-sync*,wearable) — A guest on the scale (Потребители → "⚖ Гост"): sex, age, height and the goal — one tap each — then the scale page as fo…
- `QrCode.java` (348L, compile:music-sync*,wearable) — A QR code (ISO/IEC 18004) of a short text in byte mode, error correction M, versions 1–10 (up to 213 bytes — a link).
- `RestHrStore.java` (84L, compile:music-sync*,wearable) — The client's resting heart rate as it was measured on this tablet (prefs "xems_heart", key r&lt;userId&gt; = JSON array…
- `ScaleAnalysis.java` (639L, compile:music-sync*,wearable) — "Анализ" — every value of a weigh-in, explorable (Fitdays' list of values is the checklist, not the design): <ul> <li><…
- `ScaleBody.java` (249L, compile:music-sync*,wearable) — Body composition from one scale measurement — iCOMON's WLA25, the algorithm Fitdays uses for these scales, so the numbe…
- `ScaleDetail.java` (1055L, compile:music-sync*,wearable) — The full report of one weigh-in, as the fitness apps list it — every value with its status word — plus the five zones a…
- `ScaleExplain.java` (712L, compile:music-sync*,wearable) — What one value of a weigh-in means for THIS person — said for a wide audience, from the number itself, the other values…
- `ScaleInsight.java` (1129L, compile:music-sync*,wearable) — What the scale's measurements mean for EMS — pure Java (docs/xems-scale.md "EMS use", docs/xems-ems-physiology.md §6): …
- `ScaleLefu.java` (744L, compile:music-sync*,wearable) — The Lefu 8-electrode scales ("Torre" protocol of Lefu's PPBluetoothKit; Unique Health app, package {@code com.lefu.xin}…
- `ScaleLink.java` (1759L, compile:music-sync*,wearable) — The body-composition scale, straight over BLE (no Fitdays, no cloud), for as long as the page is open: find the scale w…
- `ScaleLogSend.java` (89L, compile:music-sync*,wearable) — The scale's connection log to our server (POST /v1/devlog, kind "scale") when a scale page closes after a link that gav…
- `ScaleModel.java` (524L, compile:music-sync*,wearable) — XEMS body model over the scale's impedances: sex-aware, and steady from one weigh-in to the next.
- `ScaleProtocol.java` (408L, compile:music-sync*,wearable) — The ICOMON body-composition scale (Lepulse Lescale P1, Fitdays app) over BLE service FFB0, plaintext — pure Java, no ra…
- `ScaleScreen.java` (2988L, compile:music-sync*,wearable) — The scale page of one client (client row → scale icon) — a full-screen work surface, landscape, two views behind one sw…
- `ScaleSenssun.java` (672L, compile:music-sync*,wearable) — The Senssun / MovingLife scale family (Senssun "Fat", IF_xx; Klausberg KB-7853 and the other scales sold for the Moving…
- `ScaleSession.java` (207L, compile:music-sync*,wearable) — One measuring session = one time on the scale.
- `ScaleShare.java` (520L, compile:music-sync*,wearable) — Sharing the scale's result from the summary: as an image (the sheet as it is on the screen, PNG) or as one HTML file th…
- `ScaleSources.java` (563L, compile:music-sync*,wearable) — "Научна основа" — where every number of the scale module comes from, said plainly: each source with what we take from i…
- `ScaleStage.java` (768L, compile:music-sync*,wearable) — The measuring stage — what the client sees from "step on" to "done", one standing, no step-off: <ul> <li><b>Left</b> — …
- `ScaleStore.java` (377L, compile:music-sync*,wearable) — The client's scale measurements on this tablet (prefs "xems_scale", key m&lt;userId&gt; = JSON array, oldest first, at …
- `ScaleTest.java` (657L, compile:music-sync*,wearable) — The hidden test mode of the scale page (1.1.634-ai, owner: "a hidden test mode where I mark the situation — before / af…
- `ScaleUploader.java` (293L, compile:music-sync*,wearable) — The client's scale measurements → the server, filed under the client's dossier id (XemsDossier.cidFor) like the trainin…
- `ScaleViews.java` (2037L, compile:music-sync*,wearable) — The drawn parts of the scale's result page: the body figure painted by segment, the radar of the five segments against …

**wearable/vr/** (`branding/java/src/com/isaigu/gymapp/wearable/vr/`)
- `VrBox.java` (137L, compile:music-sync*,wearable) — The boxing round for the trainer (owner, 2026-12: "the boxing game too — we made a very good haptic sync there").
- `VrBridge.java` (98L, compile:music-sync*,wearable) — Lifecycle of the Quest 3 haptic bridge (vr-bridge/): listening while the training screen is open (wearable/NotifyWearab…
- `VrCheer.java` (231L, compile:music-sync*,wearable) — Encouraging notes in the headset during any game (docs/xems-vr-cheer.md, owner 2026-12): the kcal of the session (the s…
- `VrClockSync.java` (61L, compile:music-sync*,wearable) — Quest ↔ tablet monotonic clock offset from PING/PONG.
- `VrCoach.java` (329L, compile:music-sync*,wearable) — The trainer's line to the client in VR (owner, 2026-12: "the trainer sees all the time what the client does and guides …
- `VrCoachInfo.java` (80L, compile:music-sync*,wearable) — The ⓘ of "Пулт VR": what each part does, in a few lines (kept off the pult itself).
- `VrCoachOverlay.java` (381L, compile:music-sync*,wearable) — "Картина от очите" (owner, 2026-12: "the simplest way, over Wi-Fi, no cable"): Meta's own cast to the Meta Horizon app …
- `VrCoachScreen.java` (610L, compile:music-sync*,wearable) — "Пулт VR" — the trainer leads a client who wears the headset and the suit (owner, 2026-12).
- `VrControl.java` (125L, compile:music-sync*,wearable) — The impulse dock of XEMS Studio (owner, 2026-10: "a dock for the impulses, channels, strength"): the game's "Костюм" pa…
- `VrControlSink.java` (16L, compile:music-sync*,wearable) — Where a game's own impulse controls leave the network layer (XEMS Studio's "Костюм" page and wrist dock, vr-workout/scr…
- `VrDrive.java` (303L, compile:music-sync*,wearable) — The game's haptic level ({@link VrPulses}) → the XEMS controller, the way MusicSync drives it: the trainer's strength o…
- `VrHapticEvent.java` (56L, compile:music-sync*,wearable) — One xrApplyHapticFeedback call from the game, already time-mapped to this tablet's clock.
- `VrHapticRouter.java` (42L, compile:music-sync*,wearable) — The one {@link VrHapticSink}: VrTelemetryReceiver → {@link VrNoiseGate} → {@link VrPulses} → {@link VrDrive} (MusicSync…
- `VrHapticSink.java` (17L, compile:music-sync*,wearable) — Where VR telemetry leaves the network layer (implementation: {@link VrHapticRouter}).
- `VrHeadset.java` (227L, compile:music-sync*,wearable) — The trainer's hands on the headset (docs/xems-vr-cheer.md) through the bHaptics listener 1.5: the games installed there…
- `VrHeadsetSink.java` (11L, compile:music-sync*,wearable) — The bHaptics listener's agent on the headset (1.5): its games and what is in front.
- `VrHitPanel.java` (204L, compile:music-sync*,wearable) — "Удар във VR" (owner, 2026-11-26): how a hit taken in the game is felt — on the XEMS suit (strength, frequency, depth) …
- `VrHitParams.java` (26L, compile:music-sync*,wearable) — The impulse a hit taken in VR is felt with, handed to train.model.SoftRamp (no dependencies, so the ramp's compile does…
- `VrHitSettings.java` (100L, compile:music-sync*,wearable) — How a hit taken in VR is felt (owner, 2026-11-26): on the XEMS suit its strength (% of the trainer's), frequency and de…
- `VrMainCall.java` (30L, compile:music-sync*,wearable) — Main-thread hops for {@link VrDrive} (named, dx-safe: no anonymous Runnables).
- `VrMotion.java` (102L, compile:music-sync*,wearable) — How hard the client moves in the VR game, as MET (docs/xems-vr-cheer.md) — goes into the energy of the session (AiEnerg…
- `VrNoiseGate.java` (60L, compile:music-sync*,wearable) — Which game haptics become an impulse (owner, 1.1.397): UI clicks, hovers and background rumble are dropped, hits pass.
- `VrPanel.java` (662L, compile:music-sync*,wearable) — VR haptics sheet (owner, 1.1.402), opened from the "VR" tile of the module bar.
- `VrPose.java` (73L, compile:music-sync*,wearable) — One T_POSE from the XEMS OpenXR layer (vr-bridge/quest-layer, any patched game — the boxing game too): the head and the…
- `VrPoseSink.java` (9L, compile:music-sync*,wearable) — Where a T_POSE from the layer leaves the network layer (receiver thread): {@link VrCoach}.
- `VrPoseTwin.java` (72L, compile:music-sync*,wearable) — A game without our own VIEW (the boxing game, any patched game): the layer's T_POSE → a {@link VrView} the twin can dra…
- `VrPulses.java` (73L, compile:music-sync*,wearable) — The game's haptics as one level 0..1 (share of the trainer's strength): per hand, the pulse's amplitude until it ends.
- `VrSettings.java` (184L, compile:music-sync*,wearable) — The trainer's VR settings (owner, 1.1.402): one set for the tablet, the same for every client (prefs "xems_vr").
- `VrSound.java` (394L, compile:music-sync*,wearable) — The headset's sound → what the body feels (owner, 2026-12: "the sound in the ears and the feeling on the body as one, t…
- `VrSoundSink.java` (7L, compile:music-sync*,wearable) — The headset's sound, one 10 ms frame (receiver thread).
- `VrTelemetryReceiver.java` (554L, compile:music-sync*,wearable) — UDP gateway for the Quest 3 OpenXR haptic layer (vr-bridge/quest-layer).
- `VrTwinView.java` (401L, compile:music-sync*,wearable) — The client in VR from above, live (owner, 2026-12: "I want to see all the time what the client does"): drawn from the g…
- `VrView.java` (110L, compile:music-sync*,wearable) — One VIEW from XEMS Studio (vr-workout/scripts/game/coach.gd view_body): what the client does now, for the trainer's pic…
- `VrViewSink.java` (9L, compile:music-sync*,wearable) — Where a VIEW leaves the network layer (receiver thread): {@link VrCoach}.
- `VrWire.java` (100L, compile:music-sync*,wearable) — Wire constants — mirror of vr-bridge/quest-layer/src/xems_wire.h (little-endian, packed).
- `VrZoneFocus.java` (46L, compile:music-sync*,wearable) — Which suit channels a zone hit still holds at a moment: per channel the time its last hit ends.
- `VrZoneHit.java` (37L, compile:music-sync*,wearable) — One hit on a body region as a zone-aware game sent it: region ({@link VrWire#ZR_VEST_FRONT}…), levels per motor.
- `VrZoneMap.java` (54L, compile:music-sync*,wearable) — Which suit channels a zone hit contracts (owner, 2026-11-25: "hits in the arms tighten the arms channel, hits in the be…
- `VrZoneRouter.java` (124L, compile:music-sync*,wearable) — Zone hits (the bHaptics listener on the headset → VrTelemetryReceiver) → what the player's body should feel: (1) the su…
- `VrZoneSink.java` (7L, compile:music-sync*,wearable) — Where a zone hit leaves the network layer (implementation: {@link VrZoneRouter}); receiver thread, keep it short.
- `VrZones.java` (96L, compile:music-sync*,wearable) — Less fatigue in VR (owner, 1.1.396): while VR drives a row, the resting channels ({@link VrSettings#rests}; by default …

**wearable/xiaomi/** (`branding/java/src/com/isaigu/gymapp/wearable/xiaomi/`)
- `MiFitnessLogImport.java` (697L, compile:music-sync*,wearable) — Reads the band's auth key (and BLE MAC when present) out of the log files the Mi Fitness app writes (Profile → About → …
- `XiaomiBand.java` (183L, compile:music-sync*,wearable) — Picks the link for the configured band.
- `XiaomiBandAckTimeoutTask.java` (16L, compile:music-sync*,wearable) — Band never ACKed a command (separate file for d8 compatibility).
- `XiaomiBandAppLink.java` (258L, compile:music-sync*,wearable) — Messages between the XEMS app on the band (quick app, system.interconnect) and XEMS here.
- `XiaomiBandAuthStartRunnable.java` (17L, compile:music-sync*,wearable) — Deferred auth start after CCCD writes complete.
- `XiaomiBandAuthTimeoutTask.java` (15L, compile:music-sync*,wearable) — 
- `XiaomiBandBleClient.java` (1167L, compile:music-sync*,wearable) — Direct BLE client for Xiaomi Band 8 (encrypted V1 protocol on service 0xFE95).
- `XiaomiBandCrypto.java` (199L, compile:music-sync*,wearable) — Crypto of the Xiaomi encrypted BLE V1 link, written from the protocol description in docs/xiaomi-band8-direct-ble.md §4…
- `XiaomiBandFraming.java` (110L, compile:music-sync*,wearable) — Xiaomi V1 BLE framing layer (service 0xFE95).
- `XiaomiBandGattCallback.java` (154L, compile:music-sync*,wearable) — Top-level GATT callback (separate file for d8 compatibility).
- `XiaomiBandInstaller.java` (209L, compile:music-sync*,wearable) — Installs a quick app (.rpk) on the band over the link XEMS already holds (Band 9 / 10, SPP).
- `XiaomiBandKeepaliveTask.java` (16L, compile:music-sync*,wearable) — Periodic stall check — never resends START (that kills the measurement window).
- `XiaomiBandLink.java` (59L, compile:music-sync*,wearable) — One live link to a Xiaomi band, whatever the radio: BLE (FE95, Band 8 and older) or Bluetooth Classic SPP (Band 8 Pro /…
- `XiaomiBandMessages.java` (210L, compile:music-sync*,wearable) — Protobuf commands shared by the BLE and SPP links (Command{type=1, subtype=2, …}).
- `XiaomiBandMtuFallbackTask.java` (16L, compile:music-sync*,wearable) — onMtuChanged never arrived — discover services anyway (separate file for d8).
- `XiaomiBandPostAuthInit.java` (55L, compile:music-sync*,wearable) — Post-auth init: clock → device info → user profile → worn/battery → realtime HR.
- `XiaomiBandProto.java` (149L, compile:music-sync*,wearable) — Minimal protobuf helpers for Xiaomi encrypted BLE V1.
- `XiaomiBandRealtimeStartRunnable.java` (16L, compile:music-sync*,wearable) — Deferred realtime START after HR config (separate file for d8 compatibility).
- `XiaomiBandReconnectTask.java` (16L, compile:music-sync*,wearable) — Reconnect after unexpected GATT drop while realtime is armed.
- `XiaomiBandRemote.java` (58L, compile:music-sync*,wearable) — The band's own screens talking back to XEMS: the music screen asks for the current "track" and sends its buttons.
- `XiaomiBandRfcommPort.java` (183L, compile:music-sync*,wearable) — RFCOMM (Serial Port Profile) socket to the band.
- `XiaomiBandSppClient.java` (964L, compile:music-sync*,wearable) — Xiaomi band over Bluetooth Classic (RFCOMM / SPP): Band 8 Pro, 9, 9 Pro, 10, 10 Pro.
- `XiaomiBandSppFrames.java` (247L, compile:music-sync*,wearable) — Byte framing of the Xiaomi link over Bluetooth Classic (RFCOMM / SPP).
- `XiaomiBandSppPort.java` (9L, compile:music-sync*,wearable) — Byte pipe to the band.
- `XiaomiBandSppTask.java` (73L, compile:music-sync*,wearable) — Main-thread steps of the SPP link (named class: no lambdas / anonymous classes for dx).
- `XiaomiBandStatus.java` (157L, compile:music-sync*,wearable) — What the band says about itself besides heart rate: battery, charging, worn / not worn, asleep, firmware and model.
- `XiaomiBandWorkout.java` (79L, compile:music-sync*,wearable) — A workout the band records itself (HR, calories, time), started from the phone — the band keeps it in its own history a…
- `XiaomiBandWriteQueue.java` (237L, compile:music-sync*,wearable) — Serialized GATT writes with band-ACK gating for encrypted commands.

**widget/** (`branding/java/src/com/isaigu/gymapp/widget/`)
- `AvatarClusterLayout.java` (163L, compile:avatar-cluster,music-sync*) — Proportional avatar cluster lock.
- `MusicImpulseMeterView.java` (237L, compile:music-sync*) — Two live bars for the music player: music level (after rhythm mix) and the impulse strength actually sent to the suit, …
- `MusicVisualizerView.java` (217L, compile:music-sync*) — Radial music visualizer: rays from the play-button ring toward the seek ring (never past it).
- `TimerRingView.java` (348L, compile:interval-timer,music-sync*) — XEMS dial ring (interval timer, HR dial): a 60-segment LED ring on a soft face.
- `XemsClientMatch.java` (55L, compile:music-sync*,xems-license) — Finding a client on the tablet list by e-mail, else by the phone's last 9 digits (profiles and dossiers).
- `XemsClientSync.java` (435L, compile:music-sync,xems-local) — The clients' own profiles (filled in the studio's booking PWA) → the tablet's client list.
- `XemsDossier.java` (491L, compile:music-sync*,xems-license) — The client dossier on the server (stage 1): the studio's client list is kept on the licence server, one record per pers…
- `XemsDwMode.java` (119L, compile:music-sync,xems-license) — Deep Wave on this tablet (owner, 1.1.681 — docs/xems-deep-wave.md §Deep Wave per tablet): set per tablet in the admin's…
- `XemsExercisePage.java` (134L, compile:music-sync*) — Settings → "Каталог с упражнения": the server's exercise selector (/admin/exercises) full screen inside the app, withou…
- `XemsFullscreen.java` (109L, compile:music-sync*) — Full screen: status and navigation bars hidden; a swipe from the edge shows them for a moment ("sticky immersive"), the…
- `XemsGuard.java` (117L, compile:music-sync*) — Safety net for XEMS add-on code called from the app (hooks, handlers, drawing).
- `XemsIcon.java` (392L, compile:music-sync*) — Line icons drawn in code (one stroke weight, rounded caps) so the menu and the control panel look like one family and s…
- `XemsLang.java` (114L, compile:music-sync*,xems-license,xems-local) — The app's own language (Settings → language: "bg" / "en", prefs setting_share/language), not the tablet's system langua…
- `XemsLicense.java` (449L, compile:music-sync,xems-license) — Which XEMS modules this installation may use.
- `XemsLicenseClient.java` (987L, compile:music-sync,xems-license) — Talks to the XEMS license / update server (HTTPS, JSON).
- `XemsLicenseSection.java` (391L, compile:music-sync*) — Settings → "Access & license": what is unlocked, the user key, this device's id (for support / the server) and the upda…
- `XemsLicenseToken.java` (319L, compile:music-sync,xems-license) — License token issued by the XEMS license server (no Android classes: unit-testable).
- `XemsLocalApi.java` (223L, compile:xems-local) — The tablet as the app's backend: ApiMgr's calls for customers, programs and training history land here; nothing goes to…
- `XemsLocalAvatar.java` (1084L, compile:xems-local) — Client photo: picked from the gallery, cropped square, 320 px JPEG in the app's files (files/avatars).
- `XemsLocalConsent.java` (499L, compile:xems-local) — The client's informed consent and declaration, signed with a finger on the tablet (owner, 1.1.530 — docs/xems-consent.m…
- `XemsLocalGate.java` (220L, compile:xems-local) — Hidden doors of the tablet build.
- `XemsLocalSection.java` (506L, compile:xems-local) — Settings card "Tablet and data": the mode (admin setup / user), the profile key, the suits, the arms channel (the arms …
- `XemsLocalStore.java` (1234L, compile:xems-local) — Local-only data layer: users, programs, training history and suits stay on the tablet.
- `XemsLocalUserForm.java` (1046L, compile:xems-local) — New / edit client form — one screen, mostly taps: name, sex, age / height / weight wheels, phone; goal, fitness and con…
- `XemsModuleInfo.java` (599L, compile:music-sync*) — The "i" of every XEMS module: what it is, what it gives (value first), how to work with it.
- `XemsNav.java` (1701L, compile:music-sync*) — Main navigation (v1.1.64).
- `XemsPanel.java` (418L, compile:music-sync*) — The right control panel, redrawn: ■ Stop — square, top ▶ Start / ❚❚ — tall + — tall − — tall ⚙ Master — square, bottom …
- `XemsPhoneActivity.java` (260L, compile:music-sync*,xems-license) — The client's own phone before the training: steps so far, last night's sleep, resting pulse and HRV against the client'…
- `XemsSearch.java` (225L, compile:music-sync*,xems-local) — Client-list search (Потребители tab, the training picker).
- `XemsSnapshot.java` (569L, compile:music-sync,xems-local) — The whole tablet on the server (owner, 1.1.685 — docs/xems-tablet-transfer.md): clients, their history, programs, Deep …
- `XemsUi.java` (898L, compile:music-sync*) — XEMS UI kit — one look for every module (interval timer, player, HR, AI).
- `XemsUsageLog.java` (236L, compile:music-sync,xems-license) — The machine's use for the studio's accounting (docs/xems-usage-log.md): every procedure this tablet ran — when, how lon…

## band-app (Xiaomi Vela quick app, Band 10)
- `band-app/src/app.ux` (465L) — 
- `band-app/src/manifest.json` (56L) — band app id, versionName/versionCode (must match app.ux APP_VERSION + BandAppInstall.VERSION), page list
- `band-app/src/common/auto-route.js` (45L) — Jump from the home dial into the live session — once per session.
- `band-app/src/common/body-map.js` (3L) — Generated by scripts/gen-body.py — colour boxes under the muscle stencils (x, y, w, h, zone).
- `band-app/src/common/train-touch.js` (147L) — Train screen touch helpers — shared by pages/train and band-app/test.
- `band-app/src/common/ui.js` (195L) — Shared look and helpers for the XEMS band pages.
- `band-app/src/pages/ai/index.ux` (653L) — band screen: Smart Session (AI) — live HR, strength, double impulse, hold-to-stop
- `band-app/src/pages/index/index.ux` (564L) — home: one vertical scroll — heart rate, then a big card per module (Start first).
- `band-app/src/pages/music/index.ux` (451L) — band screen: music remote — play/pause, prev/next, impulse ceiling
- `band-app/src/pages/pulse/index.ux` (430L) — band screen: heart rate, auto control on/off, last 3 minutes chart
- `band-app/src/pages/summary/index.ux` (544L) — band screen: session summary after training
- `band-app/src/pages/timer/index.ux` (398L) — band screen: interval timer remote
- `band-app/src/pages/train/index.ux` (1213L) — Start: scroll list + hold-to-slide overlay for per-channel strength.
- `band-app/test/app-screen.test.mjs` (29L) — Verifies screen wake policy: no setKeepScreenOn during training.
- `band-app/test/auto-route.test.mjs` (41L) — 
- `band-app/test/home-layout.test.mjs` (32L) — 
- `band-app/test/stability.test.mjs` (68L) — Start of a workout without a burst on the band: states arriving together redraw the pages once (latest state), and a su…
- `band-app/test/train-layout.test.mjs` (60L) — 
- `band-app/test/train-touch.test.mjs` (136L) — Unit tests for train screen touch/layout logic (Node, no emulator).
- `band-app/test/visibility.test.mjs` (73L) — Screen off → XEMS sends only the pulse; screen on → full state at once.
- `band-app/scripts/check-art.py` (66L) — Image budget for the band app — keeps the look rich without making the band slow.
- `band-app/scripts/gen-all-btn.py` (58L) — Green/red bar for Start screen (main − / +). Vela clips images, not stacked CSS fills.
- `band-app/scripts/gen-art.py` (198L) — Baked artwork for the band app: light layers for CSS circles (badges, buttons), glows behind rings.
- `band-app/scripts/gen-bg.py` (71L) — Screen backgrounds for the band app (212 × 520): near-black with a soft glow of the module's colour at the top (a secon…
- `band-app/scripts/gen-body.py` (154L) — The muscle figure for the band (summary page, screen 2), from the same art as the client card.
- `band-app/scripts/gen-home-preview.py` (80L) — Render the card-menu home (212×520) from layout constants — no emulator.
- `band-app/scripts/gen-icons.py` (161L) — Generate v4 band icons — white glyphs on transparent PNG.
- `band-app/scripts/gen-lang.py` (47L) — Make the English band app from the Bulgarian source: copy the project, replace every Bulgarian phrase from scripts/en.j…
- `band-app/scripts/gen-pages.py` (37L) — Stamp scripts/common.css into each page under src/pages/*/index.ux.
- `band-app/scripts/gen-train-preview.py` (329L) — Render train screen preview PNG (212×520) from layout constants — no emulator.
- `band-app/scripts/natural.py` (81L) — Natural colours for the band app (5.9.45): undoes the parts of the neon palette (scripts/neon.py, 5.9.39) that read as …
- `band-app/scripts/neon.py` (98L) — Neon palette for the band app (5.9.39): one table old → new, applied to every page, the shared CSS/JS and the art gener…
- `band-app/scripts/run-emulator-test.sh` (18L) — Quick train screen previews (212×520 PNG) — no emulator required.
- `band-app/scripts/test-band.sh` (40L) — Closest-to-device automated checks without Band 10 hardware.
- `band-app/scripts/setup-emulator.mjs` (36L) — Create a Vela VVD sized like Band 10 (212×520 logical).

## server (Cloudflare Worker license server)
- `server/src/activity.js` (62L) — The phone's activity before a training (the studio's booking app, XB-Studio: Health Connect, only after the client says…
- `server/src/admin.js` (858L) — admin panel HTML/JS (licenses, suits/MAC, APK releases)
- `server/src/aibrief.js` (425L) — The AI layer over the training algorithm (docs/xems-ai-brief.md): the trainer's free text (or speech) about a client
- `server/src/aicoach.js` (549L) — The AI coach of the Smart Session (owner, 1.1.535 — docs/xems-ai-coach.md): a short dialogue with the trainer /
- `server/src/airoute.js` (100L) — Which model and how much thinking each AI call gets (owner, 1.1.556: "maximum adequacy — a cheap model only for the
- `server/src/bodyreport.js` (53L) — The page from the tablet: an HTML document of a sane size, with no script.
- `server/src/card.js` (99L) — Shareable client card: validation of what the tablet sends, the link id, and the page itself.
- `server/src/catalog.js` (39L) — Каталог на модули и функции — източник на истина за абонаменти.
- `server/src/cert.js` (37L) — Trainer certificates (branding/certificate/index.html, served at /cert): the trainer types the name and downloads a
- `server/src/clients.js` (106L) — One pushed record: {key (tablet id), cid?, ek?, pk?, t, deleted?, data?}; null when unusable.
- `server/src/crypto.js` (146L) — ECDSA P-256 token signing compatible with Android XemsLicenseToken (DER signatures).
- `server/src/devlog.js` (24L) — The row to store, or null when the body is not a log we keep.
- `server/src/ems.js` (136L) — MAC адреси, които влизат в жетона (активни + чакащи дистанционно сдвояване).
- `server/src/exercises.js` (89L) — The picker groups the admin may give an exercise ('' = the library's own).
- `server/src/guest.js` (88L) — A guest on the studio's scale (the tablet's Потребители → "⚖ Гост"): no client, no card. After the weigh-in the
- `server/src/history.js` (77L) — A training id is its start time in ms: digits only, else null.
- `server/src/index.js` (2058L) — Worker entry: routes /v1/license/activate|refresh, /v1/app/update, releases, admin API, rate limits
- `server/src/limits.js` (43L) — Caps and rate-limit settings — stay safe on Workers free tier.
- `server/src/measures.js` (110L) — The client's scale measurements: the tablet sends each weigh-in's compact result (no impedances, no name);
- `server/src/plans.js` (28L) — Plan presets → mods / feat arrays (applied at license creation).
- `server/src/profile.js` (118L) — Client profiles from the booking PWA → the studio's tablets (validation, studio code, cheap limiter).
- `server/src/report.js` (145L) — The client's copy of the tablet's training report (branding/report/session-report.html): the same page,
- `server/src/snapshot.js` (64L) — One part of an upload; the last one swaps the finished snapshot in.
- `server/src/stt.js` (113L) — At most 8 s of 16-bit mono 16 kHz audio in one request (the phrase + a command).
- `server/src/studiojoin.js` (69L) — Достъп и лиценз → „Потребителски ключ“ = the studio's id on XB-Studio (e.g.
- `server/src/sweep.js` (21L) — Nightly sweep (wrangler.toml crons): the tables that only grow.
- `server/src/tts.js` (170L) — 24 kHz, 16-bit, mono: what the tablet's AudioTrack plays as it arrives.
- `server/src/units.js` (165L) — Units without a license — the XBody unit's XEMS mod (xbody/overlay/opt/xems/bin/xems-net). The unit calls only
- `server/src/usage.js` (139L) — The machine's use, for the studio's accounting (docs/xems-usage-log.md): every procedure a tablet ran, sent once a
- `server/src/utils.js` (130L) — Shared helpers for license server (testable, no Worker bindings).
- `server/src/vrlog.js` (69L) — The VR game's leg recordings (owner 2026-11-10: "the legs in the game are bad — record, find the cause"): the game
- `server/src/vrusage.js` (138L) — VR headsets' use (docs/xems-usage-log.md §VR): the XEMS VR report agent on the headset (vr-report/) reads the
- `server/src/wiemsapp.js` (80L) — "1.21 22" → {name, code}; null when it is not that.
- `server/test/activity.test.js` (56L) — 
- `server/test/aibrief.test.js` (129L) — 
- `server/test/aicoach.test.js` (346L) — 
- `server/test/bodyreport.test.js` (48L) — 
- `server/test/card.test.js` (109L) — 
- `server/test/catalog.test.js` (29L) — 
- `server/test/cert.test.js` (45L) — 
- `server/test/clients.test.js` (68L) — 
- `server/test/crypto-verify.test.js` (24L) — 
- `server/test/crypto.test.js` (68L) — Generate a test P-256 key pair in PEM format compatible with importPrivateKey
- `server/test/devlog.test.js` (18L) — 
- `server/test/ems.test.js` (15L) — 
- `server/test/exercises.test.js` (78L) — 
- `server/test/guest.test.js` (48L) — 
- `server/test/history.test.js` (97L) — D1-shaped wrapper over node:sqlite with the real migration.
- `server/test/measures.test.js` (116L) — 
- `server/test/plans.test.js` (30L) — 
- `server/test/profile.test.js` (74L) — 
- `server/test/report.test.js` (23L) — 
- `server/test/snapshot.test.js` (61L) — 
- `server/test/stt.test.js` (69L) — 
- `server/test/studiojoin.test.js` (78L) — the real schema (every migration in order), the owner licence (Burgas, "xbody") and its tablet in Ergoline
- `server/test/sweep.test.js` (54L) — D1-shaped wrapper over node:sqlite with the real migrations.
- `server/test/tts.test.js` (100L) — 
- `server/test/units.test.js` (125L) — 
- `server/test/usage.test.js` (119L) — 
- `server/test/utils.test.js` (115L) — 
- `server/test/vrlog.test.js` (71L) — 
- `server/test/wiemsapp.test.js` (67L) — 
- `server/migrations/0001_init.sql` (63L) — 
- `server/migrations/0002_ems_devices.sql` (7L) — 
- `server/migrations/0003_ems_devices_catalog.sql` (16L) — 
- `server/migrations/0004_client_cards.sql` (14L) — 
- `server/migrations/0005_client_card_lookup.sql` (7L) — 
- `server/migrations/0006_client_inbox.sql` (13L) — 
- `server/migrations/0007_studio_code_xbody.sql` (3L) — 
- `server/migrations/0008_session_records.sql` (13L) — 
- `server/migrations/0009_clients.sql` (21L) — 
- `server/migrations/0010_exercise_picks.sql` (10L) — 
- `server/migrations/0011_exercise_zone.sql` (5L) — 
- `server/migrations/0012_exercise_picks_ka.sql` (10L) — 
- `server/migrations/0013_body_measures.sql` (12L) — 
- `server/migrations/0014_license_key_enc.sql` (5L) — 
- `server/migrations/0015_units.sql` (24L) — 
- `server/migrations/0016_vr_logs.sql` (12L) — 
- `server/migrations/0017_wiems_seen.sql` (15L) — 
- `server/migrations/0018_certificates.sql` (11L) — 
- `server/migrations/0019_stt_log.sql` (15L) — 
- `server/migrations/0020_ai_log.sql` (16L) — 
- `server/migrations/0021_device_log.sql` (12L) — 
- `server/migrations/0022_client_activity.sql` (15L) — 
- `server/migrations/0023_body_report.sql` (12L) — 
- `server/migrations/0024_usage_log.sql` (68L) — 
- `server/migrations/0025_guest_reports.sql` (14L) — 
- `server/migrations/0026_deepwave_mode.sql` (4L) — 
- `server/migrations/0027_studio_join.sql` (5L) — 
- `server/migrations/0027_tablet_snapshots.sql` (21L) — 
- `server/scripts/ai-smoke.mjs` (115L) — A real call to Gemini with the server's own prompts and schemas (CI, the GEMINI_API_KEY secret): proves the key,
- `server/scripts/seed-release.sh` (25L) — Register current APK as a release on the license server.

## Branding YAML maps (top-level keys)

`branding/design-config.yaml` (26L): L1 row: · L3 columns: · L9 avatar: · L20 mode_buttons: · L23 sliders: · L25 active_preset: phone

`branding/design-presets.yaml` (90L): L4 active_preset: phone · L6 presets:

`branding/train-controls-map.yaml` (405L): L9 version: 1 · L10 app: xems-pro · L11 updated: 2026-09-19 · L13 architecture: · L22 global_controls: · L92 row_controls: · L263 program_data_bean: · L328 gear_dialog: · L340 parallel_apis_existing: · L363 train_control_bridge_proposed: · L383 new_ui_element_recipe:

`branding/ui-map.yaml` (237L): L5 version: 1 · L6 app: xems-pro · L13 build_pipeline: · L44 screens: · L83 train_row: · L164 config_to_xml: · L185 safe_edit_rules: · L198 agent_checklist: · L207 coordination: · L220 visual_reference:

## Docs (headings with line numbers → Read offset/limit)

`AGENTS.md` (5L)
  - L1 # Agents

`CLAUDE.md` (120L)
  - L1 # XEMS — agent guide
  - L8 ## Token protocol — always
  - L26 ## How it fits together
  - L45 ## Invariants (breaking one = broken release)
  - L60 ## UI standard (owner's requirement — every screen, every level: tablet, band, report, card, PWA)
  - L74 ## Deeper context (read only the section you need — headings/lines are in MAP)
  - L117 ## Keeping the map true

`PORTFOLIO.md` (353L)
  - L1 # XEMS Pro — продажбено портфолио и техническа визия
  - L3 ## Кратко резюме
  - L19 ## За какво е този продукт
  - L39 ## За кого е предназначен
  - L52 ## Какво прави XEMS Pro уникално
  - L54 ### 1. Цялата работа е в един контролен слой
  - L68 ### 2. Smart Session и automatic mode
  - L83 ### 3. Wearable интеграция
  - L93 ### 4. Локален режим + cloud периодично обновяване
  - L104 ## Какво е разработено вече
  - L106 ### Таблетно Android приложение
  - L119 ### Band приложение
  - L127 ### Лицензен сървър
  - L139 ### AI и автоматизация
  - L151 ## Техническа архитектура
  - L153 ### Основни слоеве
  - L182 ## Технологичен стек
  - L193 ### Процентно разпределение на repo
  - L208 ## Каква стойност носи продуктът за клиенти
  - L210 ### За EMS студио
  - L218 ### За треньор
  - L225 ### За клиника / рехабилитация
  - L234 ## Бизнес потенциал
  - L236 ### Стойността не е само в софтуера
  - L246 ### Възможни модели на продажба
  - L259 ## Конкурентно предимство
  - L274 ## Силни страни на реализацията
  - L286 ## Ограничения и реалистична оценка
  - L299 ## Кратко бизнес обяснение
  - L307 ## Финална позиция
  - L326 ## Съдържание в GitHub
  - L341 ## Заключение

`XEMS-PROJECT-EXPLANATION.md` (417L)
  - L1 # XEMS — пълно обяснение на функциите и интеграциите
  - L3 ## 1. Какво е това приложение
  - L21 ## 2. Архитектура на проекта
  - L25 ### 2.1 Таблетното Android приложение
  - L35 ### 2.2 Band app
  - L44 ### 2.3 Cloud лицензен сървър
  - L54 ## 3. Основни функционалности на таблетното приложение
  - L56 ### 3.1 Управление на клиенти и потребители
  - L75 ### 3.2 Тренировъчни програми и режимове
  - L102 ### 3.3 EMS импулс и контрол на силата
  - L123 ### 3.4 UI и навигация
  - L138 ### 3.5 Сеансите, записването и отчетите
  - L158 ### 3.6 Наблюдение на сърдечна честота (HR)
  - L176 ### 3.7 Локален режим и синхронизация
  - L187 ## 4. AI и автоматични тренировки
  - L189 ### 4.1 Smart Session (AI)
  - L210 ### 4.2 Automatic mode
  - L230 ## 5. Интеграция с Xiaomi Band 10
  - L234 ### 5.1 Технологии и слоеве
  - L253 ### 5.2 Band app и remote interface
  - L266 ### 5.3 Разширени функции
  - L275 ## 6. Лицензиране и OTA актуализация
  - L279 ### 6.1 Какво прави сървърът
  - L299 ### 6.2 Важна интеграция
  - L309 ## 7. Music sync и ритмична тренировка
  - L329 ## 8. Local-only data and tablet storage
  - L343 ## 9. Build и patching система
  - L347 ### 9.1 Как се строи APK
  - L358 ### 9.2 Защо е важно
  - L366 ## 10. Най-важните интеграции в едно гледище
  - L382 ## 11. Кратко резюме
  - L393 ## 12. Основни директории
  - L403 ## 13. Идея на проекта

`band-app/CLAUDE.md` (29L)
  - L1 # band-app — Xiaomi Vela quick app (Band 10, 212×520)

`band-app/docs/native-first.md` (24L)
  - L1 # Интеграция с Band 9/10
  - L5 ## Слоеве
  - L11 ## Бърз вход в приложението
  - L19 ## Какво кодът не прави

`band-app/docs/screen-preview.md` (75L)
  - L1 # Извеждане на кадри от екрана на band приложението
  - L5 ## Кратко
  - L21 ## Какво прави
  - L31 ## Режими
  - L39 ## Кога да го ползваш
  - L45 ## Какво **не** е
  - L54 ## Поддръжка при промени в UI
  - L61 ## Версии на train екрана
  - L68 ## Интеграция в тестовете

`band-app/docs/ui-versions.md` (88L)
  - L1 # Band train screen — UI версии
  - L5 ## Home меню (не се пипа без изрично решение)
  - L10 ## v2 — стабилен play layout (baseline)
  - L21 ## v3 — естетика (текуща, върху v2)
  - L33 ## Модулни екрани — v4 (5.9.34)
  - L46 ## Графика — v5 (5.9.35)
  - L58 ## Старт — v4 (5.9.36)
  - L73 ## Графика — v6 (5.9.37)
  - L83 ## Colours: natural (5.9.45)

`band-app/test/README.md` (46L)
  - L1 # Band app testing (closest to Band 10 without hardware)
  - L3 ## Layers
  - L17 ## Quick run (CI / agent)
  - L23 ## Train screen preview — **canonical method for UI frames**
  - L40 ## Not automatable without hardware

`bhaptics-spy/README.md` (48L)
  - L1 # XEMS bHaptics listener (`com.bhaptics.player` look-alike) — personal research tool
  - L14 ## Use (the owner: install once, then only play)
  - L22 ## The sound (1.4)
  - L26 ## The trainer's hands + encouraging notes (1.5)
  - L32 ## Build / test
  - L38 ## Files
  - L43 ## Finding the tablet (1.2)

`bodytech/HANDOFF.md` (36L)
  - L1 # Bodytech — състояние (1.1.345-ai)
  - L9 ## Къде е какво
  - L21 ## Остава — проверка с човек в костюма
  - L29 ## Възможни следващи стъпки (не са започнати)
  - L33 ## Среда за build (облачна сесия)

`bodytech/PROTOCOL.md` (102L)
  - L1 # Bodytech (EMSFIT 5.1) suit — BLE protocol
  - L39 ## Link
  - L48 ## Frame — 8 bytes, big endian
  - L52 ### Global registers (channel 0)
  - L61 ### Channel registers
  - L80 ## Sequences (EMSFIT)
  - L88 ## Replies
  - L93 ## XEMS → bodytech mapping

`bodytech/probe/README.md` (57L)
  - L1 # XEMS BT Probe — тест на bodytech костюма
  - L7 ## Инсталиране
  - L12 ## Авто тест (версия 0.3) — без човек в костюма
  - L23 ## Ръчни тестове (когато има човек в костюма)
  - L28 ## Изолация между два канала (версия 0.5) — човек в костюма
  - L43 ## Подреждане на импулсите (версия 0.7) — човек в костюма
  - L55 ## Сглобяване

`bodytech/xems/README.md` (5L)
  - L1 # bodytech in XEMS — tests only

`branding/CLAUDE.md` (11L)
  - L1 # branding/ — resources patched into the APK

`branding/DEVELOPMENT.md` (252L)
  - L1 # XEMS Pro — ръководство за разработка
  - L6 ## Канонични файлове
  - L27 ## Build pipeline
  - L37 ### APK винаги с кода (задължително)
  - L52 ### Ред на скриптовете (важен)
  - L64 ### Login стабилност
  - L73 ## Train row — структура
  - L90 ### Промяна на размери (без Design Studio)
  - L107 ### Текущи tuned стойности (avatar/index)
  - L116 ### Пропорционално мащабиране (AvatarClusterLayout)
  - L128 ## Правила за безопасни промени
  - L130 ### Може
  - L137 ### Не прави
  - L146 ## Каталог на контроли
  - L160 ## Добавяне на нов UI елемент
  - L162 ### Прост случай (smali-only)
  - L173 ### Сложен случай (Java + smali)
  - L188 ### Interval timer (1.1.00+)
  - L202 ### Паралелен достъп (external control)
  - L214 ## Координация с потребителя (агенти)
  - L229 ## Agent checklist
  - L243 ## Локални инструменти

`branding/UI-PITFALLS.md` (291L)
  - L1 # UI и функции — чести грешки и правилен подход
  - L12 ## 1. Промяната не се вижда в APK
  - L28 ## 2. CircleSeekBar (кръгов слайдер)
  - L32 ### 2.1 Ръчен seek не стига до края на песента
  - L43 ### 2.2 Различно поведение train vs player
  - L52 ### 2.3 Rotation на seek bar
  - L56 ### 2.4 Скок при разклащане на пръста (кръгът около аватара)
  - L63 ### 2.5 Бутон, който „не реагира“: `setClickable(false)` в display метод
  - L72 ## 3. Floating overlay (AlertDialog)
  - L76 ### 3.1 Crash при показване / Activate
  - L83 ### 3.2 Бутони не реагират („безотговорни“)
  - L91 ### 3.3 Бутони около циферблата (timer)
  - L102 ### 3.4 Hide vs Close vs File picker
  - L112 ## 4. Music player — sync и state
  - L114 ### 4.1 Play → Pause → Play без импулси; MA ceiling пада
  - L123 ### 4.2 Hide player — настройки остават
  - L129 ### 4.3 Master ♫ двойно натискане
  - L135 ## 5. Interval timer — логика
  - L148 ## 6. Train list — swipe delete
  - L161 ## 7. Resource IDs (@id)
  - L177 ## 8. Координация music ↔ training ↔ timer
  - L189 ## 9. Smali patch — добри практики
  - L200 ## 10. Design pipeline vs factory UI
  - L212 ## 11c. Списъкът с редове спира да следва добавяне / махане
  - L220 ## 11c2. Бутон в реда понякога не реагира на докосване
  - L229 ## 11d. Рисунка извън екрана: маркерите на баровете стоят вляво
  - L235 ## 11b. Цветовете на темата не стигат до таблета
  - L242 ## 11a. Свечение / сянка извън контрола се реже
  - L248 ## 11. Шаблон за нова UI функция
  - L264 ## 12. Бърз указател по симптом
  - L280 ## Референции в кода

`diag-logs/README.md` (42L)
  - L1 # Diagnostic logs (music player)
  - L5 ## Important: use the correct APK
  - L14 ## Pull logs from phone
  - L32 ## Files

`docs/ble-hr-fix-v1.1.48.md` (48L)
  - L1 # BLE пулс v1.1.49-hrfix (и v1.1.48)
  - L3 ## Проблем
  - L10 ## Промени в `XiaomiBandBleClient` (build `v1.1.49-hrfix`)
  - L20 ## Сборка
  - L28 ## Верификация в лога
  - L44 ## Референция

`docs/ble-hr-fix-v1.1.53.md` (26L)
  - L1 # BLE пулс v1.1.53-ble — защо Band 8 прекъсваше след START
  - L3 ## Намерени бъгове (потвърдени със симулатора `scripts/ble-sim`)
  - L15 ## Тест

`docs/music-sync-ble-pacing-v1.1.54.md` (47L)
  - L1 # Music sync: BLE pacing + measured look-ahead (v1.1.54-sync)
  - L3 ## Problem
  - L13 ## Fix
  - L37 ## Rebuilding smali without the Android SDK

`docs/music-sync-rhythm-v1.1.55.md` (62L)
  - L1 # Music sync: unified scale, rhythm mix, floor/softness, new player UI (v1.1.55-sync)
  - L3 ## Algorithm
  - L29 ## Player UI (`apply-music-player.py` layout, `MusicPlayerHelper`)
  - L44 ## Build notes
  - L52 ## v1.1.56-sync: microphone mode removed

`docs/session-report/README.md` (73L)
  - L1 # Session report — design assets
  - L16 ## Implementation (1.1.156-ai)
  - L35 ## Share / export (1.1.157-ai)
  - L44 ## Personal context (1.1.158-ai)
  - L54 ## Languages (1.1.160-ai)
  - L60 ## One training, shown at the end (1.1.162-ai)

`docs/xbody-os.md` (72L)
  - L1 # XBody unit — operating system map
  - L8 ## Platform
  - L16 ## Boot chain
  - L33 ## The app — `/opt/xbody/`
  - L48 ## Stimulator link
  - L54 ## Network
  - L61 ## USB update hook (vendor)
  - L66 ## Pitfalls

`docs/xbody-protocol.md` (83L)
  - L1 # XBody unit — internal protocols (decoded statically, no capture)
  - L7 ## Processes
  - L19 ## Framing (both sockets, `XBCommPacket::Encode`)
  - L23 ## GUI → xbody_control
  - L35 ## xbody_control → board: `pc_emse` (38 bytes)
  - L52 ## Hardware channel ↔ XBody body part
  - L78 ## How it was read

`docs/xbody-xems-panel.md` (463L)
  - L1 # XEMS panel on the XBody unit (mod v13)
  - L11 ## Status
  - L19 ## Use (owner) — everything in `PROCHETI.txt` of the zip
  - L35 ## XBody's own cable (no XIAO): suit standard + double impulse (mod v6, fixed v7)
  - L64 ## Body figures, double impulse, ramp (mod v13, owner)
  - L78 ## Cable and wireless side by side, several wireless suits (mod v12)
  - L92 ## Ready passive programs on XBody's cable (mod v8)
  - L104 ### Length and after-training procedures (mod v10)
  - L133 ## Feedback from the stimulator (what XBody can know)
  - L143 ## Phone → XBody over a USB cable (mod v9, no stick)
  - L154 ## Update from USB while the machine runs (mod v15) — admin interface, no reboot dance
  - L182 ## Internet only on request + the network lock (mod v21, owner)
  - L225 ## Wi-Fi page (mod v22, owner: "no Wi-Fi setting, nowhere to look for a signal")
  - L254 ## First XIAO on the unit (owner, mod v24 / bridge v4)
  - L310 ## Dark theme, the WiEMS app's figures (mod v29, owner)
  - L329 ## Android: preparing the stick from a phone (`scripts/xbody/build-android.sh`)
  - L361 ## Panel
  - L395 ## Mod v16 — the WiEMS tablet app's behaviour on the panel; XEMS figures on XBody's own screen (owner)
  - L417 ## Bridge line protocol (USB CDC, 115200)
  - L428 ## Files
  - L440 ## Build / test
  - L456 ## First test on the unit (when the XIAO arrives)

`docs/xems-ai-brief.md` (51L)
  - L1 # AI brief — words over the planner (owner, 1.1.534)
  - L10 ## Layers
  - L24 ## Screen
  - L36 ## Server
  - L45 ## Tests

`docs/xems-ai-coach.md` (653L)
  - L1 # AI coach — the Smart Session with a dialogue (owner, 1.1.535)
  - L86 ## Flow (Smart Session tile)
  - L107 ## Who decides what
  - L117 ## Server
  - L127 ## The client's card
  - L132 ## Tests
  - L141 ## 1.1.542 — the wizard, the AI link fixed, AI not "Auto"
  - L158 ## 1.1.543 — preparation window, coach bar, side chat
  - L174 ## 1.1.544 — the preparation is ONE screen
  - L189 ## 1.1.545 — a spoken dialogue during the session; the 2nd-impulse blink
  - L210 ## 1.1.547 — the AI's own workout in the AI tab; hands-free on Android 11+; every function by voice; fast live answers
  - L229 ## 1.1.548 — no automatic stops in the AI training; the steps aloud
  - L245 ## 1.1.549 — the strength from 0 in the AI training with a ready program
  - L256 ## 1.1.550 — every function the AI coach reaches, tested
  - L265 ## 1.1.551 — the whole screen by voice; speech in natural sentences
  - L283 ## 1.1.552 — the coach asks back when unclear
  - L297 ## 1.1.553 — the wake word on Huawei: a microphone that gives silence
  - L310 ## 1.1.554 — voice: economical with the AI, smooth on Google tablets
  - L325 ## 1.1.555 — "Тренер" presses the chat's 🎤; a dialogue only with the AI; the trainer's voice decides
  - L338 ## 1.1.556 — the model and its thinking chosen per turn; the coach knows EMS physiology
  - L351 ## 1.1.556 (tablet) — a percent is a point of the 0–100 scale
  - L366 ## 1.1.558 — faster live answers
  - L376 ## 1.1.559 — the coach's voice: Microsoft neural Bulgarian, streamed
  - L389 ## 1.1.560 — the coach's voice set on the tablet
  - L398 ## 1.1.561 — never listening to itself; no "try again" window
  - L407 ## 1.1.563 — the listening sounds; the bar's chat button
  - L415 ## 1.1.564 — the coach knows what runs, says what the tablet decided, checks the raises
  - L433 ## 1.1.573 — "тренер" on Huawei: a recognizer that never gets ready
  - L444 ## 1.1.574 — "тренер": no "try again" window, a 3 s answer, self-correcting sensitivity
  - L462 ## 1.1.575 — signals, one pause, an ear that learns both ways
  - L476 ## 1.1.576 — the wake phrase is "окей тренер"
  - L485 ## 1.1.577 — what was useful in two older branches
  - L498 ## 1.1.577 — server cost check (Cloudflare / Azure / Gemini)
  - L508 ## 1.1.578 — "it reacts to random words": found with the offline sim, fixed
  - L523 ## 1.1.581 — the AI setup: a wizard, a button, a chat under the answer, the science in the "i"
  - L550 ## 1.1.582 — the AI's "i": sources, not our algorithm (owner)
  - L556 ## 1.1.590–591 — the wake setup: a live voice is accepted, silence is not
  - L565 ## 1.1.592 — the cloud ear: "окей тренер" in two stages; Chirp 3 HD voices
  - L587 ## 1.1.594 — the microphone hears the voice, not the hall
  - L598 ## 1.1.595 — heard from across the hall; the cloud ear's log on the server
  - L609 ## 1.1.596 — never to 100 by voice; the end of speech seen; a tone when it listens
  - L626 ## 1.1.597 — "окей тренер" starts Google's listening again; never 100, but 70 / 80 at once
  - L638 ## 2026-11-29 — the coach's words for the voice; a faster live dialogue; ai_log

`docs/xems-ai-session-implementation.md` (230L)
  - L1 # XEMS AI (Smart Session) — реализация v1.1.58-ai
  - L6 ## 1. Архитектура
  - L22 ### Връзки с приложението
  - L35 ## 2. Съответствие със спецификацията
  - L58 ## 3. Хардуерни отклонения
  - L68 ## 4. Интерфейс
  - L91 ## 5. Активен режим: паузи и почивки (v1.1.58)
  - L116 ## 6. Основният екран по време на AI сесия
  - L137 ## 7. Гривна: една връзка за всички модули
  - L144 ## 8. Тестове
  - L165 ## 9. Сглобяване
  - L172 ## Двоен импулс (активна пауза) — v1.1.68
  - L201 ## Действия по време на сесията (v1.1.68)
  - L222 ## Отворено: проверка на алгоритъма с реални данни (бъдеще)

`docs/xems-app-sim.md` (55L)
  - L1 # The app off-device (tools/app-sim)
  - L17 ## Pieces (src/test/java/sim)
  - L28 ## Tests
  - L35 ## Found with it (1.1.546)
  - L47 ## Speed (1.1.548)
  - L52 ## Limits

`docs/xems-auto-mode-spec.md` (986L)
  - L1 # XEMS Автоматичен режим — спецификация v1.0 (реализирано в 1.1.156-ai, опростено в 1.1.162-ai)
  - L24 ## 1. Място в менюто
  - L32 ## 2. Стъпки (3 + на живо; отчетът е в клиентския картон) — 1.1.257
  - L75 ## 3. Входни данни и формули
  - L77 ### 3.1 Профил
  - L88 ### 3.2 Модификатори (прилагат се към всяка програма)
  - L104 ### 3.3 Сила: какво е „лимит“
  - L127 ### 3.4 Доза
  - L133 ## 4. Твърди лимити (проверяват се на всеки тик)
  - L135 ### 4.1 Абсолютни — за всички програми
  - L153 ### 4.2 Обвивка във времето E(t) и прозорци на параметрите
  - L168 ## 5. Зони (10 канала)
  - L194 ## 6. Програми
  - L196 ### 6.0 Йерархия на избора
  - L226 ### 6.1 Общо стягане и оформяне (активна)
  - L236 ### 6.2 Сила и бързина (активна)
  - L250 ### 6.3 Седалище и бедра (активна)
  - L260 ### 6.4 Талия и корем (активна)
  - L271 ### 6.5 Кардио-метаболитна (активна, само Отслабване)
  - L282 ### 6.6 Дренаж (пасивна) — вълна по канали
  - L301 ### 6.7 Антицелулит (пасивна)
  - L313 ### 6.8 Болки в гърба и кръста (пасивна)
  - L329 ### 6.9 Следродилно възстановяване (пасивна)
  - L342 ### 6.10 Регенерация и релакс · Пасивен метаболизъм (пасивни)
  - L351 ### 6.11 Здрав гръб и стойка · Здрави мускули 50+ (активни, Здраве)
  - L370 ### 6.12 Антиейджинг (активна с упражнения · пасивна процедура; Тонус, Отслабване, Здраве) — 1.1.514-ai
  - L412 ### 6.13 Пасивната версия на всяка активна програма (собственик, 1.1.526)
  - L437 ### 6.14 Преглед на всички програми — намерени грешки (1.1.526)
  - L451 ### 6.15 Антиейджинг (longevity) ≠ 50+ — собственик, 1.1.527
  - L483 ## 7. Опции по програма
  - L505 ## 8. Какво човекът може по време на сесия
  - L517 ## 9. Реализация
  - L560 ## 11. Време, серии, почивки, старт и стоп (собственик, 1.1.270-ai)
  - L595 ## 12. Таблото „на живо“ (собственик, 1.1.271-ai; вградено в тренировъчния екран от 1.1.278-ai)
  - L716 ## 10. Подсказки (1.1.157-ai)
  - L740 ## 13. Импулсът в движение (собственик, 1.1.322-ai — `ai/AutoDynamics`, физиология §3.5)
  - L763 ## 14. „Само шаблон“ / „С упражнения“ (собственик, 1.1.325-ai)
  - L773 ## 15. Менюто, цветовете и настройването (собственик, 1.1.336)
  - L797 ## 16. Тялото, каналите, кръгът (собственик, 1.1.338)
  - L806 ## 17. «Модулация» — пасивни процедури на bodytech костюм (собственик, 1.1.372)
  - L815 ## 18. The plan clock is the real clock (owner, 1.1.494)
  - L848 ## 19. Safe start and the 25 min ceiling (owner, 1.1.531)
  - L872 ### 19.1 Where 50 min came from, and what stops it (owner, 1.1.532)
  - L894 ## 20. The program never moves the strength; calves at half a unit per point (owner, 1.1.566)
  - L917 ## 21. No preset strength, no share between channels; the protection's order (owner, 1.1.569)
  - L950 ## 22. Owner's answers on the tests (1.1.571)
  - L970 ## 23. Efficiency ≠ load: liberal (owner, 1.1.572)

`docs/xems-bhaptics-research.md` (113L)
  - L1 # bHaptics ecosystem as a source of hit ZONES (research, 2026-11-25 — nothing built yet)
  - L6 ## How a Quest game talks to bHaptics (read from `bhaptics/tact-android`, `libs/bhaptics_manager.aar`)
  - L22 ## Idea (NOT built)
  - L27 ## BLOCKER to clear first — the SDK licence (https://bhaptics.gitbook.io/license-sdk/, 11.08.2024)
  - L34 ## Licence-free alternative: our own boxing sparring in XEMS Studio
  - L38 ## Update 2026-11-25 — phase 1 built (owner accepted the licence risk, private use only)
  - L44 ## First recording — The Thrill of the Fight (Quest 3, 2026-11-25, code 5YFKJNHUHH, `com.fyian.TheThrillOfTheFight`)
  - L64 ## 1.1.579-ai — zone hits reach the tablet (owner's spec, 2026-11-25)
  - L77 ## 1.1.580-ai — the Mastogo panel shows and tests the VR hits (owner: "I feel nothing, nothing moves")
  - L86 ## No added delay (owner, 2026-11-26: "we cannot wait — that is absurd") — 1.1.581-ai
  - L94 ### In VR the ramp is out (owner, 2026-11-26, 1.1.582-ai)
  - L99 ## 1.1.583-ai — "Удар във VR": the hit's own settings (owner, 2026-11-26)

`docs/xems-bluetens.md` (172L)
  - L1 # Bluetens — protocol and the XEMS module plan
  - L7 ## Device
  - L13 ## Transport
  - L20 ## Commands (what the app uses)
  - L42 ## Program format (.lok) — `scripts/bluetens/lok.py`
  - L49 ## Unsolicited lines
  - L53 ## In XEMS (1.1.431-ai) — a page of its own, apart from the suit (owner, 2026-10-13)
  - L139 ## Music on the pads — removed (1.1.635-ai)
  - L153 ## The full session time, never the pad's (1.1.645-ai)
  - L168 ## Notes

`docs/xems-bodytech.md` (424L)
  - L1 # Bodytech suit in XEMS — plain training (1.1.351-ai)
  - L11 ## How it works
  - L33 ## Translation (XEMS → bodytech)
  - L74 ## Owner's settings (Settings → Костюм bodytech)
  - L119 ## Test of a channel and the left → right order (1.1.346)
  - L130 ## Feel a channel (1.1.372)
  - L136 ## Full parameters from the row's gear (1.1.350) — no limits
  - L149 ## What bodytech has that the XEMS suit has not (and what is used)
  - L158 ## Safety
  - L166 ## Not verified on a person yet
  - L172 ## Tests
  - L176 ## What still limits (not the app)
  - L180 ## Second impulse without limits (1.1.353)
  - L183 ## Own device names (1.1.353)
  - L186 ## Sound signals (1.1.360)
  - L193 ## Start waits for the program (1.1.371)
  - L202 ## Pulse slots (1.1.380; on by default since 1.1.382, Settings → Костюм bodytech → «Разделени импулси»)
  - L226 ## Phase of every command; the second impulse's setup (1.1.386)
  - L250 ## Double impulse on time: the link, not the suit (owner, 1.1.460)
  - L267 ## The switch as EMSFIT starts the suit (owner, 1.1.461)
  - L282 ## The 2nd impulse gated on the main Hz (owner, 1.1.463 — his EMSFIT pause script)
  - L296 ## From the hardware photos (owner, 1.1.462)
  - L319 ## All ten XEMS channels (owner, 1.1.388)
  - L329 ## The thighs (owner, 1.1.389)
  - L340 ## «Бедра» — the two thighs, one channel (owner, 1.1.456)
  - L354 ## The settings sheet, simple (owner, 1.1.390)
  - L361 ## The bodytech training row: 8 zones (owner, 1.1.391)
  - L368 ## The bodytech row's column order (owner, 1.1.393)
  - L376 ## Link drops: keep-alive from the connect, the reason in the log (1.1.410)
  - L387 ## Aussie face test — the feel test on one channel (owner, 2026-12-06; 1.1.640-ai)

`docs/xems-client-data.md` (54L)
  - L1 # XEMS — какви данни къде живеят
  - L6 ## 1. Само на таблета
  - L17 ## 2. Споделяне (треньорът изпраща файл; след това файлът е при получателя)
  - L28 ## 3. Уеб — клиентският картон (`/c/<id>` на сървъра)

`docs/xems-client-list.md` (90L)
  - L1 # Списък с клиенти, търсене, избор (1.1.243-ai)
  - L6 ## Редът на клиента
  - L15 ## Обновяване
  - L19 ## Търсене — наша клавиатура (`SearchPad`)
  - L25 ## Клавиатурата според полето (1.1.244-ai)
  - L30 ## Меню
  - L39 ## Тъмна тема и фонове
  - L46 ## Програмите на началния екран (1.1.263-ai)
  - L52 ## Общите контроли и избраните клиенти (1.1.372-ai)
  - L71 ## Подредба и филтри; заетите клиенти не се предлагат (1.1.395-ai)
  - L85 ## Езикът след доклада (1.1.395-ai)

`docs/xems-client-sync.md` (146L)
  - L1 # XEMS — синхрон клиент ↔ таблет ↔ сървър (1.1.202-ai)
  - L5 ## Досие на клиента на сървъра (етап 1)
  - L16 ## Кой е собственик на кои данни
  - L34 ## Картонът в приложението на клиента (1.1.247-ai)
  - L43 ## Опростено (1.1.265-ai)
  - L50 ## Сливане на профил на таблета (`widget/XemsClientSync`)
  - L63 ## Днес — моментно състояние (1.1.265-ai, `AiPersonal.TODAY`)
  - L71 ## Състояние → тренировката (`ai/AiPersonal`, `wearable/NextPlan.condition`)
  - L100 ## „Моят прогрес“ = всичко на клиента, без нов разход
  - L117 ## Разходи (Cloudflare Workers + D1 + KV) — принципи
  - L143 ## Кодът на студиото

`docs/xems-consent.md` (44L)
  - L1 # Информирано съгласие и декларация (таблет, 1.1.530)
  - L11 ## Текст (bg)
  - L25 ## Защо така (правни бележки — не е правен съвет; препоръчва се преглед от юрист)

`docs/xems-day.md` (47L)
  - L1 # The last 48 hours of a client ("Последните 48 часа")
  - L8 ## Where
  - L13 ## What is shown (`wearable/DayCore`, pure Java, no AI)
  - L31 ## The easing (`DayCore.adapt`, `wearable/DayAdapt`)

`docs/xems-deep-wave.md` (609L)
  - L1 # Deep Wave — passive Aussie-current procedures on the bodytech suit
  - L12 ## Files
  - L22 ## The suit's limits (they shape the design)
  - L38 ## One zone at a time (owner, 1.1.647)
  - L91 ## Smooth wave (owner, 1.1.648)
  - L120 ## Phase kinds
  - L141 ## Programs
  - L168 ## Levels (strength)
  - L203 ## Safety
  - L214 ## UI (landscape)
  - L253 ### Run screen: no stretched controls (owner, 1.1.653)
  - L261 ### Zones screen: calm, no filler (owner, 1.1.655)
  - L270 ### No labels on the figures (owner, 1.1.656)
  - L274 ### A ground with depth (owner, 1.1.657)
  - L284 ### Glass relief (owner, 1.1.665)
  - L289 ### One ground, shared with the focus board (owner, 1.1.666)
  - L296 ### The wider spot (owner, 1.1.667)
  - L304 ## Evidence (what the texts may claim)
  - L323 ### 1.1.668 — one first screen, smooth figures, zones that belong to the figure
  - L337 ### 1.1.669 — matte glare on the glass
  - L342 ### 1.1.670 — smooth glass (owner's own retouch as the reference)
  - L348 ### 1.1.680 — anthracite zones with the focus board's relief
  - L355 ## Deep Wave per tablet (owner, 1.1.681)
  - L411 ## Left / right legs and calves (owner, 1.1.682)
  - L420 ### Set on the tablet, suits allowed by themselves (owner, 1.1.683)
  - L428 ### Лифтинг, the calves at rest (owner, 1.1.684)
  - L434 ## One name per idea, the active pause (owner, 1.1.686)
  - L456 ## The run screen, lighter (owner, 1.1.691)
  - L477 ## Zone cards and the 2nd impulse control (owner, 1.1.694)
  - L505 ## Precise zone outlines, the relief at full work (1.1.699)

`docs/xems-ems-physiology.md` (269L)
  - L1 # EMS physiology — the knowledge the algorithms stand on
  - L8 ## 1. What the frequency does
  - L25 ## 2. Force–frequency curve (one function everywhere)
  - L37 ## 3. Fatigue
  - L39 ### 3.1 Model (Smart Session, `AiEngine.integrate`, planned in `AiPlanner.simulateDose`)
  - L48 ### 3.2 Recovery time constant τ
  - L52 ### 3.3 Limit F_max and rest F_rec
  - L60 ### 3.4 What was wrong before 1.1.269
  - L67 ### 3.5 The impulse moves with the fatigue (Auto, 1.1.322 — `ai/AutoDynamics`)
  - L84 ### 3.6 The AI training: how long a mode holds; the frequency is the only safety step (owner, 1.1.561–562)
  - L111 ## 4. Energy
  - L115 ### 4.1 During — frequency, force, fibres
  - L138 ### 4.2 After — the interest the body pays
  - L151 ### 4.3 Where it is counted (1.1.318)
  - L166 ### 4.4 What the total is
  - L177 ## 5. Pulse width and dose
  - L181 ## 6. Between sessions
  - L193 ## 7. Heart rate
  - L202 ## 8. Where it is used
  - L216 ## 9. Load and efficiency of a training (report, 1.1.386-ai — owner)
  - L244 ## Not yet
  - L247 ## References (from the literature the team works with; check the exact source before quoting outside)

`docs/xems-exercise-templates.md` (114L)
  - L1 # Exercise templates — Auto shows an example, the Smart Session (AI) follows them
  - L3 ## Mode definitions (owner's decision, 1.1.250-ai)
  - L17 ## Data
  - L35 ## Logic (`ai/AutoTemplates`, pure Java)
  - L53 ## Smart Session (`ai/AiExercises`, driven by `AiSession`)
  - L66 ## Auto (`AutoHints`)
  - L72 ## Energy, load and muscle map
  - L86 ## Program pictures (`ai/ProgramArt`)
  - L103 ## Figure colour
  - L106 ## Tests
  - L112 ## Not yet

`docs/xems-face.md` (330L)
  - L1 # Face — facial stimulation (owner, 2026-11-06, 1.1.500-ai)
  - L12 ## 1. Physiology the programs stand on
  - L50 ## 2. Who not (asked once, not a central block)
  - L64 ## 3. Programs
  - L65 ### Лице · Повдигане (both devices) — hypertrophy of the ZM
  - L75 ### Лице · Тонус (both devices) — fatigue resistance, upkeep after the course
  - L80 ### Под брадичката (Bluetens only) — suprahyoid (digastric, mylohyoid, geniohyoid)
  - L87 ## 4. Placement (cheek, both devices)
  - L94 ## 5. Code
  - L95 ### XEMS — `ai/AutoCatalog.FACE`, `FACE_TONE` (`isFace`)
  - L107 ### Bluetens — `wearable/bluetens/BluetensPrograms.FACE` (`XFLF`), `FACE_TONE` (`XFTN`), `CHIN` (`XCHN`)
  - L113 ## 6. The face studio (1.1.498-ai, `wearable/face/`)
  - L151 ## 7. The procedure catalogue (1.1.500-ai — owner: "words that mean something for aesthetics, more procedures")
  - L179 ## 9. Multi-channel face (owner, 2026-11-06; built in 1.1.502-ai)
  - L185 ### 9.1 What the hardware allows
  - L198 ### 9.2 Sites = sockets (`FaceArt` sites = `AutoCatalog.F_*` = suit channels 0–9; "L" = the client's left)
  - L210 ### 9.3 Procedures (`FaceProgram`: `xemsSites()`, `bluetensSites()`; Auto ids `AutoCatalog.FACE_IDS`)
  - L222 ### 9.4 Studio
  - L231 ## 10. XBody — next (owner, 2026-11-06: XEMS and Bluetens now; the XBody unit later, with a new firmware)
  - L259 ## 12. Comfort: no deep ache, no sting (owner, 2026-11-07; 1.1.504–505-ai)
  - L295 ### 12.1 Adjustable width and the pad size (owner, 2026-11-08; 1.1.506-ai)
  - L312 ### 12.2 Strength steps on the face (owner, 2026-11-10; 1.1.507-ai)
  - L319 ## 13. Open
  - L325 ## Sources

`docs/xems-focus-board.md` (260L)
  - L1 # Training screen — focus layout (1.1.412)
  - L7 ## Layout
  - L24 ## Rules
  - L34 ## 1.1.636 — another client from the name; one tap with 1 and 2 locked (owner)
  - L53 ## 1.1.415 — phase, rings, lock, colours
  - L70 ## 1.1.417 — colours of a marked muscle
  - L76 ## 1.1.419 — upright (button)
  - L91 ## 1.1.423 — board and rows in step, remove from the board
  - L100 ## 1.1.440 — chip slide past Интензитет 1, massage from the left mode
  - L165 ## 1.1.444 — chip slide: both impulses in proportion, back down, yellow to 100
  - L176 ## 1.1.445 — ring ± with muscles marked: same as the chip slide
  - L183 ## 1.1.449 — every muscle marked from a 0 start, the suit's link on the board
  - L193 ## 1.1.651 — the figures' material (owner)
  - L203 ### The ground under the figures, as on Deep Wave (owner, 1.1.661)
  - L210 ### The ground follows the figures' rectangle (owner, 1.1.662)
  - L216 ### The ground: one soft spot on the whole panel (owner, 1.1.663)
  - L229 ### Full-size figures and a deeper glass relief (owner, 1.1.665)
  - L239 ### 1.1.668 — smooth figure
  - L243 ## The keys ∿ · ▶ · ■ in the Deep Wave family (owner, 1.1.698)
  - L250 ## Key priority and the resting figure (owner, 1.1.716)

`docs/xems-license-api.md` (247L)
  - L1 # XEMS — лиценз, отключване на модули и обновяване (клиент v1.1.85)
  - L5 ## Модули
  - L24 ## Настройка на таблет (админ) и потребителски режим
  - L34 ## Отключване
  - L45 ## Данни, които клиентът праща (входни данни за сървъра)
  - L60 ## API (HTTPS, JSON, UTF-8)
  - L64 ### 1. Активиране
  - L84 ### 2. Опресняване (веднъж на 24 h, във фон)
  - L97 ### 3. Проверка за нова версия
  - L114 ### 4. Клиентски картон (линк за клиента)
  - L178 ### 5. XBody машината (мод v21) — само по заявка от треньора
  - L193 ## Жетон (подписан от сървъра)
  - L209 ## Какво остава за сървъра
  - L216 ## Проверки (без Android)
  - L222 ## Обновяване на таблета (1.1.588-ai, owner 2026-11-26)
  - L232 ### Какво вижда заключен таблет в Настройки (owner, 2026-11-26, 1.1.589-ai)
  - L239 ## Отчет за ползването (1.1.675-ai, docs/xems-usage-log.md)

`docs/xems-mastogo.md` (233L)
  - L1 # MASTOGO H-024B (DOMAS / PNrelief) — BLE protocol
  - L7 ## Hardware (owner's photos, 2026-10-27)
  - L27 ## Transport
  - L33 ## Seen on the real unit (owner's log, 2026-10-27, 1.1.464-ai)
  - L56 ## Commands (all the app ever sends to H-024B)
  - L75 ## Feedback
  - L89 ## Programs (firmware-fixed; app only sends the id)
  - L129 ## Limits — what is NOT in the protocol
  - L138 ## In XEMS (1.1.464-ai) — menu → "Mastogo", unlocked tablet only (owner, 2026-10-27: "both 1 and 2")

`docs/xems-modulation.md` (109L)
  - L1 # «Модулация» on a bodytech suit (1.1.375 phases; 1.1.372 name; was "Австралийски ток", 1.1.362)
  - L19 ## What the current is on this suit
  - L30 ## Phase kinds (`BtAus.adapt / motor / pump / sensory / tingle`)
  - L42 ## Procedures (all passive; starting values; every value is changed per phase on the screen)
  - L60 ## The owner's BODYTECH spec against this suit (review, 1.1.375)
  - L88 ## Interferential (IFC)
  - L95 ## Left out on purpose
  - L103 ## Safety

`docs/xems-motion.md` (848L)
  - L1 # XEMS Motion — body pose from five XIAO nRF52840 Sense sensors
  - L21 ## The app — "XEMS Движение" for Android (owner 2026-11-03: everything installable, as easy as possible)
  - L41 ### 1.1 / firmware 2 — "nothing lights, nothing is found" (owner's first try, 2026-11-04)
  - L57 ### 1.2 / firmware 3 — "loaded, but dark, and silent on the cable" (owner, 2026-11-04)
  - L67 ### 1.3 / firmware 4 — "blue, red, blue, red" (owner, 2026-11-04)
  - L81 ### 1.4 / firmware 6 — the real cause, from the documentation (owner, 2026-11-04: "read how it is done, don't guess")
  - L93 ### 1.5 / firmware 7 — sleep without a button; the body's limits (owner, 2026-11-04)
  - L110 ### 1.6 — Trunk sensor place (owner, 2026-11-04: "let me say exactly where the fifth one is")
  - L133 ### 1.7 / firmware 8 — the suit's impulses kept out of the movement (2026-11-04)
  - L145 ### 1.8 — "it squats by itself and never stands up" (owner, 2026-11-04)
  - L162 ### 1.9 — the principle for long use (owner, 2026-11-04: "simple, working for long; no small error may build up")
  - L181 ### 1.10 — calibration from held poses; the shoulder in 3-D (owner, 2026-11-05)
  - L196 ### 1.11 — the figure shows the calibration (owner, 2026-11-05: "a clip of exactly what to repeat")
  - L203 ### 1.12 — phone screens (owner, 2026-11-05: "the screen does not scroll on a phone")
  - L208 ### 1.13 / firmware 9 — battery; the arms learn the person (owner, 2026-11-05)
  - L223 ### 1.14 — the calibration poses that carry the most information (owner, 2026-11-05: "not just any — the best")
  - L244 ### 1.15 — the owner's clip as the truth (2026-11-05)
  - L269 ### 1.16 — the owner's raw log replayed against the clip; 7 sensors (2026-11-05)
  - L285 ### 1.17 — 5 sensors minimum, 6 at most; better computation, not more sensors (owner, 2026-11-05)
  - L304 ### VR legs — the sensors as the VR game's legs (1.18, owner 2026-11-06: "like a native controller: fast, exact")
  - L337 ### VR legs — the sensors as a gamepad, straight into the game (fw 10, app 1.22, owner 2026-11-07)
  - L365 ### 1.19 — kicks: knee up, the shin snaps out — measured and drawn (owner, 2026-11-06)
  - L378 ### 1.20 — the trunk's "forward" from the sensor's own face, not from the squat (owner, 2026-11-07)
  - L391 ### 1.23 / firmware 11 — the arms "had nothing to do with my movements": the gyro offset was never learnt (2026-11-07)
  - L406 ### 1.24 / firmware 12 — the VR legs bottom-up (owner, 2026-11-08: "direction, position, turning, knee strike, kick — very unrealistic, also when bending")
  - L438 ### 1.25 — the VR legs checked on real people; a learned prior (owner, 2026-11-08: "improve it — real improvements")
  - L462 ### 1.26 — the arm corrector retrained on 9× the people's movement (owner, 2026-11-08: "use CMU for the arms too")
  - L470 ### 1.27 — the VR legs measured with a controller; where the shin sensor should sit (owner, 2026-11-09)
  - L491 ### 1.28 — teaching with extra sensors, then off (owner, 2026-11-10: "only for training, then we take them off")
  - L505 ### 1.29 / firmware 13 — the leg sensors no longer move the Quest's menu (owner, 2026-11-10)
  - L517 ### 1.30 — the game's legs vs the app's; the legs' flight recorder (owner, 2026-11-10)
  - L528 ### 1.31 — the owner's recordings: the standing height (2026-11-11)
  - L537 ### 1.32 — the owner's takes 2A49MQ2AH8, MFCMVC9YXW: flicker, floating feet, a 0.58 m shin (2026-11-11)
  - L564 ### 1.33 — calibrated every session; the legs drawn as legs (owner, 2026-11-11)
  - L594 ### 1.34 — android legs (owner, 2026-11-11: "more futuristic — a robot, the android we have; the gloves look like a superhero's, the legs are plain")
  - L608 ### 1.35 — the player's look: cyan · white · pink (owner, 2026-11-11)
  - L616 ### AI (Gemini) — where it fits and where not
  - L623 ## Design in one picture
  - L636 ## Hardware and placement
  - L646 ## Sensor firmware (`fusion.h`, `xems_motion.ino`)
  - L657 ## Calibration (≈ 6 s, one tap) — finds places, headings, zero
  - L671 ## Pose solver (`Body.solve`, per back-sensor sample, < 1 ms)
  - L690 ## Offline test (`sh scripts/motion-sim/run.sh`, ≈ 10 s)
  - L707 ## Real movements — CMU motion capture (owner 2026-11-03: "precise movement templates")
  - L746 ## The figure: the VR workout's android (owner 2026-11-03: "use the model we had, don't make a new one")
  - L760 ## The 3-D body (owner 2026-11-03: "a 3-D model that moves in sync with the body")
  - L777 ## Precision today — what to trust (5 sensors)
  - L784 ## Arms: the learned corrector (owner 2026-11-03: "make the arms as accurate as the legs")
  - L801 ### Tested: dead reckoning of the elbow from the zero pose (owner's idea, 2026-11-03)
  - L814 ### Teacher recordings — exact arms with the same 5 sensors (built 2026-11-03)
  - L830 ## Limits with five sensors (honest)
  - L839 ## Roadmap

`docs/xems-part-strength.md` (212L)
  - L1 # Избрани мускулни групи: сила на импулсите само за тях (v1.1.85, двата импулса поотделно от 1.1.366)
  - L15 ## Как го постига (`train/utils/PartStrength`)
  - L28 ## Къде е вързано (`scripts/apply-part-strength.py`, последен в `build-apk.sh`)
  - L35 ## Проверки
  - L43 ## Бутонът „Двоен импулс“ на реда (1.1.383-ai) — заменя цикъла зелено → жълто и задържането 3 s
  - L122 ## Зелено / жълто / изключено (1.1.366-ai)
  - L141 ### Как работи
  - L150 ### Съхранение по клиент и сървър
  - L154 ### Къде е вързано (`scripts/apply-pause-parts.py`, след `apply-part-strength.py`)
  - L162 ### Защо 1.1.362–365 не работеше
  - L167 ## Жълто = вторият импулс на екрана (1.1.369-ai)
  - L199 ## Задържане 3 s върху иконата на канал = изравняване (1.1.371-ai)

`docs/xems-plan.md` (79L)
  - L1 # XEMS — „План“ и следващ клиент (1.1.188-ai)
  - L8 ## Откъде идват часовете
  - L15 ## Разпознаване на клиента (по ред)
  - L22 ## Кога пита
  - L32 ## В списъците (1.1.487-ai)
  - L38 ## Кой костюм
  - L42 ## Настройките
  - L58 ## Изглед (приоритет на вниманието)
  - L66 ## Статус в таба
  - L70 ## 1.1.602 — the admin's suit standard at the next client; Demo first (owner, 2026-11-29)

`docs/xems-program-fit.md` (111L)
  - L1 # Записана програма, запис от ⚙ на реда (1.1.238-ai, 1.1.239-ai; без адаптация от 1.1.323-ai; без дискета от 1.1.383-ai)
  - L6 ## Ръчният режим без адаптация (собственик, 1.1.323)
  - L15 ## Препоръка за импулсите в ⚙ (собственик, 1.1.458)
  - L38 ## ⚙ на реда → профилът на клиента (1.1.239-ai; без дискета от 1.1.383-ai)
  - L47 ## Диалогът с параметрите
  - L60 ## Двоен импулс по режими (1.1.240-ai)
  - L72 ## Одит 1.1.241-ai (поправено)
  - L83 ## ⚙ на реда и ⚙ Master
  - L90 ## Базови настройки на „Main“ (1.1.334)
  - L104 ## Първият импулс на нула при следващо посещение (1.1.508)

`docs/xems-program-info.md` (39L)
  - L1 # Program info (ⓘ) and the advice in the report (owner, 1.1.516-ai)
  - L7 ## ⓘ on the program card — `ai/ProgramInfo`, text `ai/ProgramGuide`
  - L18 ## Advice in the report — `branding/report/session-report.html` (`renderGuide`, `shareGuide`)
  - L29 ## In the client's phone app (XB-Studio, aidiet `studio.html`, 2026-11)

`docs/xems-program-names.md` (222L)
  - L1 # Готовите програми — имена и текстове (1.1.529)
  - L8 ## Стягане на цялото тяло
  - L17 ## Седалище и бедра
  - L26 ## Мускулна маса и сила
  - L35 ## Горна част на тялото
  - L44 ## Талия и корем
  - L53 ## Сила и експлозивност
  - L62 ## Изгаряне на мазнини
  - L71 ## Здрав гръб и правилна стойка
  - L80 ## 50+ · Сила, баланс, здрави кости
  - L89 ## Антицелулитна процедура
  - L98 ## Възстановяване след раждане
  - L107 ## Лимфен дренаж
  - L116 ## Активиране на метаболизма
  - L125 ## Облекчаване на болки в гърба
  - L134 ## Възстановяване и релакс
  - L141 ## Антиейджинг и дълголетие
  - L150 ## Антиейджинг и дълголетие · процедура
  - L159 ## Стягане на цялото тяло · процедура
  - L168 ## Седалище и бедра · процедура
  - L177 ## Мускулна маса и сила · процедура
  - L186 ## Горна част на тялото · процедура
  - L195 ## Талия и корем · процедура
  - L204 ## Сила и експлозивност · процедура
  - L213 ## 50+ · процедура

`docs/xems-pulse-control.md` (223L)
  - L1 # Пулс модул: управление на импулсите по пулса (v1.1.59, задържане в зона от 1.1.270)
  - L8 ## Граници
  - L18 ## Решение (всяка секунда) — задържане в зона (1.1.270)
  - L68 ## Калории (`AiEnergy`)
  - L72 ### 1. Покой
  - L75 ### 2. По пулса
  - L82 ### 3. От стимулацията — по канали
  - L119 ### Защо максимум, а не сбор
  - L122 ### Гориво и край
  - L126 ### Проверка (`scripts/ai-sim`, 20 мин, 4/4 s, пулс в покой)
  - L136 ### Известно отклонение
  - L139 ## Кръгът на ♥
  - L144 ## Лог
  - L149 ## Циферблат: „i“ и ↻ (v1.1.70)
  - L173 ## Баланс на каналите по ширина на импулса (`ChannelStrengthScale.balance`)
  - L199 ## 1.1.570 — the ladder without the strength (owner, 2026-11-25)
  - L207 ## 1.1.588 — arms and calves: one strength slider each, % of the other channels (owner, 2026-11-26)

`docs/xems-safety-limits.md` (46L)
  - L1 # Absolute limits of the impulse (owner, 1.1.323-ai)
  - L8 ## The rules
  - L28 ## Where

`docs/xems-scale-audit.md` (70L)
  - L1 # Одит на модула „Кантар“ (1.1.301-ai)
  - L11 ## 1. Процес на мерене (причините за оплакванията)
  - L24 ## 2. Формули
  - L52 ## 3. UI / UX
  - L65 ## 4. Какво да се провери на първото истинско мерене

`docs/xems-scale.md` (868L)
  - L1 # Body-composition scale (Lepulse Lescale P1) — direct BLE, no Fitdays
  - L47 ## Code (`branding/java/src/com/isaigu/gymapp/wearable/scale/`, compile:wearable)
  - L66 ## Senssun / MovingLife scales — Klausberg KB-7853 (1.1.306–307-ai, `ScaleSenssun`)
  - L120 ## Lefu / Unique Health — Webber PS577 "Liora" (1.1.618-ai, `ScaleLefu`)
  - L165 ### BH270 read statically — what was taken, what was left (1.1.619-ai)
  - L186 ### Lefu without disturbing the other scales (1.1.620-ai)
  - L358 ## Test mode — hidden (1.1.634-ai, `ScaleTest`)
  - L375 ## Guest with the scale (1.1.624-ai)
  - L384 ## EMS use (1.1.286-ai)
  - L395 ## Where the scale's data goes — every algorithm that uses the body (1.1.292-ai)
  - L419 ### Readiness and focus, second pass (1.1.311-ai)
  - L433 ### Client card — "Тяло" (1.1.310-ai)
  - L447 ### Weight: the newest entry wins — typed or weighed (1.1.458-ai, owner)
  - L454 ### Strength is never derived from the body (1.1.458-ai, owner)
  - L460 ### Weight: the scale wins over the card (1.1.315-ai, owner; superseded by "newest entry wins" above)
  - L467 ### Trend: tap a dot (1.1.315-ai)
  - L471 ## Body type, physical age — what the fitness apps get wrong (1.1.287-ai)
  - L490 ## XEMS model — sex-aware, steady (1.1.295-ai, `ScaleModel`)
  - L516 ## Physiological limit between weigh-ins (1.1.342-ai, owner: "fat can't change that much in minutes")
  - L526 ## State vs trait — why physical age jumped (1.1.300-ai)
  - L540 ## One session must be enough — per-value stability (1.1.301-ai)
  - L585 ## Body age = the age of a typical body like this (1.1.642-ai)
  - L604 ## Principles by sex, age and input (1.1.643-ai)
  - L630 ## Each scale in its own terms; the known scale first (1.1.644-ai)
  - L653 ## Owner's Fitdays report = test vector (1.1.288-ai)
  - L660 ## Figures (1.1.288-ai)
  - L665 ## Measuring — the stage and the session (1.1.301-ai, owner: "why does it make me step off?")
  - L697 ## Scientific basis — "Научна основа" (1.1.298-ai, `ScaleSources`)
  - L710 ## Result page (`ScaleScreen`) — two views
  - L807 ## What the hardware is
  - L818 ## Two verified open-source decoders (both MIT — portable to Java)
  - L839 ## Measuring protocol (owner: no suit, thin clothes)
  - L847 ## Validation path
  - L852 ## Gemini / LLM
  - L857 ## Licences of the ported code

`docs/xems-server-spec.md` (287L)
  - L1 # XEMS сървър — задание за доразработка (лицензи, функции, обновяване)
  - L7 ## 1. Цел
  - L15 ## 2. Какво е готово в клиента (XEMS ≥ 1.1.84)
  - L38 ## 3. Каталог: модули и функции
  - L71 ## 4. Устройство (предложение)
  - L86 ## 5. База данни (минимум)
  - L138 ## 6. Заявки (подробно в `xems-license-api.md`)
  - L140 ### 6.1 `POST /v1/license/activate`
  - L152 ### 6.2 `POST /v1/license/refresh`
  - L164 ### 6.3 `GET /v1/app/update?app=xems&channel=stable&code=209&device_id=…`
  - L172 ## 7. Подпис на жетона
  - L216 ## 8. Издания (обновяване)
  - L230 ## 9. Админ панел (минимум)
  - L244 ## 10. Сигурност
  - L255 ## 11. Пускане: стъпки
  - L266 ### Примерна проверка с curl
  - L280 ## 12. Отворени решения

`docs/xems-smart-session-spec.md` (614L)
  - L1 # XEMS Smart Session — формална спецификация v1.1
  - L14 ### Йерархия на решенията (строга)
  - L25 ### Тежести в арбитъра (ниво C)
  - L38 ### Режими на работа
  - L49 ## 1. Входни данни
  - L73 ### 1.2 Анкета (задължителна, всяка сесия)
  - L90 ### 1.1 Допустими комбинации (твърдо правило)
  - L104 ## 2. Измерване на HR в покой (състояние `CALIB_REST_HR`)
  - L131 ### 2.1 Доверие в пулса c_HR(t)
  - L149 ## 3. Производни физиологични величини
  - L151 ### 3.1 Максимален пулс
  - L158 ### 3.2 Резерв и относително натоварване (Karvonen)
  - L166 ### 3.3 Коридори по програма (в единици x)
  - L189 ## 4. Шаблони на програмите
  - L191 ### 4.1 Сегмент, цикъл, фаза
  - L216 ### 4.2 Общи твърди стойности
  - L225 ### 4.3 Шаблони (стойности по подразбиране)
  - L277 ### 4.4 Ограничения на PASSIVE за TONE/FAT
  - L289 ## 5. Защитни ограничения (SAFETY_GUARDS)
  - L312 ### 5.1 Допълнителни граници при SOLO [D]
  - L326 ## 6. Динамика: изход, доза, умора
  - L330 ### 6.1 Ток на изхода по канал k
  - L341 ### 6.2 Доза (заряд)
  - L353 ### 6.3 Модел на умората (генерира блоковете и почивките)
  - L384 ### 6.4 Генериране на блоковете (BlockMode = FATIGUE_DRIVEN)
  - L399 ## 7. Обработка на пулса в реално време
  - L411 ### 7.1 Показатели на блок j (основна фаза)
  - L426 ## 8. HR контролер
  - L434 ### 8.1 Грешки
  - L441 ### 8.2 Действия (ред на прилагане — от най-мекото)
  - L473 ### 8.3 Дисциплина на контура
  - L484 ### 8.4 Откриване на NON_RESPONDER
  - L494 ### 8.5 Упражненията в ACTIVE режим
  - L507 ## 9. Автомат на състоянията
  - L540 ## 10. Отчет след сесията
  - L552 ## 11. Калибриране на [D] параметрите
  - L568 ## 13. Покритие на сценариите
  - L597 ## 12. Източници

`docs/xems-suit-reconnect.md` (27L)
  - L1 # Прекъсната връзка с костюма — повторно свързване (1.1.246-ai)
  - L6 ## Поведение
  - L17 ## Стоково (преди)
  - L21 ## Кукички

`docs/xems-tablet-transfer.md` (32L)
  - L1 # Tablet transfer — the whole tablet on the server (owner, 1.1.685)
  - L6 ## How (the studio = the licence key)
  - L16 ## What is carried
  - L23 ## Server (`server/src/snapshot.js`, migration 0027)

`docs/xems-ui-kit.md` (203L)
  - L1 # XEMS UI kit — таймер, плейър, пулс, AI, навигация (v1.1.66)
  - L5 ## Принцип
  - L24 ## Интервален таймер
  - L45 ## Плейър — компактен режим (v1.1.63)
  - L56 ## Плейър — пълен режим
  - L69 ## Пулс
  - L73 ## Принцип „само необходимото“ (v1.1.66)
  - L85 ## Език
  - L89 ## Главен панел (`widget/XemsPanel`)
  - L101 ## Меню ☰
  - L105 ## Цял екран (`widget/XemsFullscreen`)
  - L109 ## Пулс модул по подразбиране
  - L114 ## Навигация (v1.1.64)
  - L135 ## Съкратено
  - L146 ## v1.1.69
  - L156 ## Плавно нарастване и спад (v1.1.69, `dialog/RampSetting`, `ai/AiRamp`)
  - L188 ## Accent: cyan / magenta (1.1.424-ai)

`docs/xems-ui-shots.md` (15L)
  - L1 # Off-device screenshots of our own screens (`tools/ui-shot`)

`docs/xems-usage-log.md` (29L)
  - L1 # The machine's use — accounting for studios (owner, 2026-12)
  - L6 ## Pieces
  - L18 ## Deploy (not done by the agent)
  - L24 ## Limits

`docs/xems-ux-golden-rules.md` (73L)
  - L1 # UX golden rules — every screen, every level (tablet, band, report, card, PWA)
  - L8 ## 1. The owner's rules (they win over everything below)
  - L25 ## 2. Structure and flow
  - L37 ## 3. Visual hierarchy and layout
  - L45 ## 4. Colour, symbol, picture
  - L53 ## 5. Touch and feedback
  - L59 ## 6. Words
  - L64 ## 7. Checklist before shipping a screen

`docs/xems-voice-kws.md` (48L)
  - L1 # The trainer's own "тренер" — a small model learnt on the tablet (1.1.598)
  - L6 ## How a new trainer is taught (Settings → Гласово управление → "Научи гласа ми", ~40 s)
  - L14 ## The model (`ai/Kws`, `ai/KwsTrain` — pure Java, the same code runs on the JVM)
  - L27 ## Measured (`scripts/voice-kws/run-kws.sh`, the owner's 11 "тренер" cuts, 4 folds, 10 voices only in the test)
  - L34 ## 1.1.599 — the owner's voice built in
  - L40 ## 1.1.600 — Google hears again

`docs/xems-voice.md` (122L)
  - L1 # XEMS voice — Bulgarian command words on a XIAO nRF52840 Sense (Plus)
  - L18 ## Hardware
  - L23 ## Which recogniser, and why (research)
  - L37 ## Pipeline (`kws.h`)
  - L71 ## Protocol (USB serial and BLE Nordic UART `6E400001-…`, name "XEMS Voice"; one text line each)
  - L76 ## Offline test (2026-10-27, `scripts/voice-sim/run.py`)
  - L94 ## Setting it up (owner, 2026-10-28: "programming only through the interface")
  - L105 ## XEMS side (1.1.480-ai) — `wearable/voice/`
  - L118 ## Phase 3 — learned model

`docs/xems-vr-cheer.md` (79L)
  - L1 # VR cheer — encouraging notes in the headset during any game (spec, owner 2026-12)
  - L11 ## Channel
  - L16 ## What is counted
  - L21 ## The note: kcal (sweet)
  - L27 ## Alongside (rotate with the ladder)
  - L35 ## Rules
  - L39 ## Scenario (built, 1.1.668-ai + listener 1.5)
  - L52 ## Movement in the energy (`VrMotion` → `AiEnergy.vrMet`)
  - L62 ## Wire (UDP 47800, `VrWire`, `TabletLink`)
  - L70 ## Not yet
  - L75 ## Tests

`docs/xems-vr-coach.md` (75L)
  - L1 # VR coach — the trainer leads a client in the headset (1.1.615-ai; boxing 1.1.616-ai)
  - L7 ## Two pictures
  - L13 ## Wire (UDP 47800, same socket as the impulse dock; mirror `tablet.gd` / `coach.gd` ↔ `VrWire` / `VrView` / `VrCoach`)
  - L24 ## Tablet: "Пулт VR" (`VrCoachScreen`, full screen, landscape)
  - L36 ## Boxing / any patched game — layer mode (1.1.616-ai)
  - L57 ## Floating pult over the cast (`VrCoachOverlay`)
  - L62 ## Tests
  - L71 ## Limits / not yet

`docs/xems-vr-sound.md` (45L)
  - L1 # The headset's sound in the suit (1.1.639-ai, listener 1.4)
  - L7 ## Path
  - L17 ## The feel (`VrSound`, = MusicPlayerEngine / MusicSync made live)
  - L31 ## Trainer (VR sheet "VR хаптика")
  - L36 ## Tests
  - L42 ## Not known until the device

`docs/xems-wiems-app.md` (618L)
  - L1 # XEMS WiEMS — light tablet app for one WiEMS unit, XEMS or bodytech suit (wiems/app, v1.21)
  - L7 ## What it is
  - L31 ## Look (v1.1, owner: XBody's design level or better, never lower)
  - L41 ## v1.2 — lighter figures, double impulse, ramp (owner)
  - L48 ## v1.4 — ready programs, as on XBody (owner: "Както при xbody. Искам ги")
  - L72 ## v1.5 — fixes from the first test on the unit (owner)
  - L87 ## v1.6 — real-use scenarios against a simulated unit (`wiems/app/test/.../UnitSim.java`)
  - L106 ## v1.7 — the unit still pauses when one channel is raised (owner): evidence first
  - L120 ## v1.9 — the trace from the unit: it trips on one channel
  - L133 ## v1.10 — `86` is the unit's current protection, not a channel (second trace)
  - L144 ## v1.11 — the real cause: the strengths need the vendor's check bits
  - L153 ## v1.12 — both suit standards, switchable (owner)
  - L161 ## v1.13 — picking and sliding like the XEMS focus board (owner)
  - L171 ## v1.14 — the two 1.7 lines merged (owner: "the changes in main are missing here")
  - L184 ### Channel map per suit + hidden service mode (parallel 1.7)
  - L209 ### Figures with relief, a slider that needs its fader (parallel 1.8)
  - L220 ## v1.15 — XEMS and bodytech suits, dark theme, the measured WiEMS map (owner)
  - L260 ## v1.18 — smooth figures (owner: "jagged at the edges, smeared inside")
  - L267 ## v1.19 — a unit that links but does not start says so (owner: "links, ▶ does nothing, LEDs dark — show where it fails")
  - L282 ## v1.20 — the trace reaches us by itself (owner: "the client only tests; nothing else asked of them")
  - L293 ## v1.21 — no vendor anything (owner: "unlimited minutes; a full bypass of their server, nothing needs their internet")
  - L299 ## v1.23 — also what nobody would notice to report (owner: "automatic, no button, nothing asked of anyone")
  - L309 ## v1.24 — everything the unit says, and updates with no tap (owner)
  - L323 ## v1.25 — the link loop of 1.24, and the unit's minutes quota (owner: "the counter must not stop the training")
  - L334 ## v1.26 — a wider bypass of the unit's minutes quota (owner: "more than 40 minutes, until the renewal is found")
  - L351 ## v1.27 — find the unit's quota key ourselves, then the limit is simply gone (owner: "our own engineering, no vendor, nothing in the way of real work")
  - L372 ## v1.28 — the quota search runs itself, verifies, and never touches a real training (owner: "no people in the loop, auto-approve what works, instant fallback to the safe path, nothing felt during a training")
  - L395 ## v1.29 — a working key switches the 1.26 cycles off; segments off by default (audit of 1.26–1.28)
  - L410 ## v1.30 — the unit never stops a training by itself (owner: "uninterrupted work — nothing stops, nothing gets in the way during a training")
  - L420 ## v1.32 — the version always on the screen (owner: "the tablet is not with me — we work remotely")
  - L428 ## v1.33 — the server sees which version runs where (owner: "do it" — see the tablet's version from here)
  - L436 ## v1.34 — the key search really runs (reports 13–15, 16–17.11)
  - L458 ## v1.35 — the vendor app has no quota key (decompiled NooFit Pro 1.1.4, 17.11)
  - L477 ## v1.36 — broad quota-key sweep on uuidSerieMinutos (after the 1.35 live test)
  - L486 ## v1.47 — the automatic zero-current shape self-test (owner, 2026-12-28)
  - L509 ## v1.46 — "02" is not a counter: drop the minutes-quota story and the Dur ladder (owner, 2026-12-23)
  - L532 ## v1.45 — currents=0 keep-alive through arm + count-down (owner's capture finding, 2026-12-23)
  - L545 ## v1.44 — retire the quota probe (it was the phantom second start) (owner, 2026-11-28)
  - L555 ## v1.43 — the real cause: the start sequence, not the minutes (vendor capture 2, 2026-11-28)
  - L570 ## v1.42 — the hold covers a full pass (report #40, 17.11)
  - L579 ## v1.41 — the quota search gets a fair chance before a real start (report #39, 17.11)
  - L597 ## v1.37 — the self-update retries a failed install by itself (owner: the client tablet must update with no one there)
  - L608 ## Build / test
  - L615 ## Not verified yet

`docs/xems-wiems.md` (83L)
  - L1 # WiEMS unit in XEMS and on the XBody machine (1.1.446-ai, XBody mod v7, bridge v3)
  - L11 ## How it works (tablet)
  - L38 ## Translation
  - L47 ## Safety
  - L55 ## XBody machine (panel + XIAO bridge)
  - L63 ## Channel map — measured (1.1.457-ai, XBody mod v20, WiEMS app 1.15)
  - L72 ## Tests
  - L76 ## First test on the unit

`docs/xems-workouts.md` (181L)
  - L1 # Programs ("Програми": workouts and procedures) and the exercise library
  - L12 ## The library (302 exercises)
  - L26 ## Admin (server)
  - L52 ## The impulse map (`ai/Workout`, `ai/ImpulseMapView`) — 1.1.255
  - L89 ## Running a map
  - L101 ## Impulse in motion (owner, 1.1.324 — `ai/MapDynamics`)
  - L141 ## Audit 1.1.256 — the backend decides, the screen stays quiet
  - L154 ## Tests
  - L161 ## Classifiers — what the automatic mode filters by (owner, 1.1.336)
  - L178 ## Not yet

`docs/xiaomi-band-integration.md` (630L)
  - L1 # Интеграция XEMS ↔ Xiaomi Smart Band 8 / 10
  - L13 ## 1. Цел
  - L23 ### Препоръчан път: Notify for Xiaomi
  - L34 ## 2. Поддържани устройства
  - L43 ### Хардуер (и двата модела)
  - L53 ### Достъп от XEMS
  - L66 ## 3. Архитектура
  - L84 ### Принципи
  - L93 ## 4. Предварителни изисквания (потребител)
  - L95 ### 4.1A Notify for Xiaomi (препоръчано)
  - L113 ### 4.1B Gadgetbridge (алтернатива)
  - L121 ### 4.2 Pairing (Gadgetbridge път)
  - L128 ### 4.3 Активиране на Intent API в Gadgetbridge
  - L146 ### 4.4 Package names на Gadgetbridge
  - L159 ## 5. Notify for Xiaomi Intent API (референция)
  - L166 ### 5.1 Live пулс — получаване
  - L178 ### 5.2 Live пулс — старт / стоп
  - L195 ### 5.3 Акселерометър (уникално за Notify)
  - L211 ### 5.4 Други полезни events
  - L222 ### 5.5 Команди за свързване / sync
  - L230 ### 5.6 adb примери (debug)
  - L247 ### 5.7 Notify vs Gadgetbridge
  - L260 ## 5B. Gadgetbridge Intent API (алтернатива)
  - L262 ### 5B.1 Live пулс — broadcast
  - L276 ### 5B.2 Live пулс — старт / стоп
  - L287 ### 5B.3 Синхронизация на здравни данни
  - L309 ### 5B.4 BLE свързаност (опционално)
  - L317 ### 5B.5 adb примери (debug)
  - L336 ## 6. XEMS модул: `NotifyWearableBridge`
  - L340 ### 6.1 Отговорности
  - L352 ### 6.2 Жизнен цикъл (Notify)
  - L369 ### 6.3 Mapping към EMS API
  - L386 ## 7. Правила за контрол (v1)
  - L388 ### 7.1 Адаптивен пулс
  - L401 ### 7.2 SpO₂ безопасност (след sync)
  - L410 ### 7.3 Debounce / hysteresis
  - L420 ## 8. Имплементация (Android / smali)
  - L422 ### 8.1 BroadcastReceiver (Kotlin референция — Notify)
  - L442 ### 8.2 Старт на сесия (Notify)
  - L458 ### 8.3 Регистрация (динамична)
  - L467 ### 8.4 Настройки в XEMS (UI)
  - L482 ## 9. Фази на разработка
  - L484 ### Фаза 1 — Live HR (MVP, Notify)
  - L492 ### Фаза 2 — SpO₂ и sync
  - L498 ### Фаза 3 — UX
  - L504 ### Фаза 4 — Бъдеще
  - L512 ## 10. Band 8 vs Band 10 — dev бележки
  - L526 ## 11. Тестване
  - L528 ### 11.1 Checklist (Notify)
  - L539 ### 11.3 Checklist (Gadgetbridge + XEMS v1.1.34+)
  - L576 ### 11.4 Известни проблеми
  - L595 ## 12. Ограничения и извън обхват
  - L606 ## 13. Референции
  - L623 ## 14. Changelog на документа

`docs/xiaomi-band-native-workout.md` (86L)
  - L1 # Native band workout started from the phone (Band 10)
  - L11 ## Sequence Mi Fitness sends (type 8 = Health, over the v2 protobuf channel)
  - L44 ## Sport types seen
  - L51 ## Band behaviour
  - L58 ## Open questions
  - L64 ## Sport codes (second capture, 2026-09-27 04:00–05:48)
  - L76 ## Third capture (06:10–06:16) and the mapping XEMS uses (1.1.159-ai)

`docs/xiaomi-band10.md` (299L)
  - L1 # Xiaomi Smart Band 9 / 10 — връзка през класически Bluetooth (v1.1.65)
  - L5 ## Защо е нужен втори път
  - L11 ## Избор на връзката
  - L25 ## Протокол по SPP
  - L57 ## Нови данни и за какво служат
  - L72 ## Какво още може, но не е направено
  - L85 ## Ограничения
  - L92 ## Офлайн тест
  - L110 ## Диагностика
  - L114 ## Управление от гривната (v1.1.71, `wearable/BandRemote`)
  - L144 ## Приложение XEMS на гривната (v1.1.72, `band-app/`)
  - L281 ## Две гривни: пулс на клиента + управление за треньора (1.1.208-ai)

`docs/xiaomi-band8-direct-ble.md` (324L)
  - L1 # Xiaomi Smart Band 8 — директна BLE връзка в XEMS (техническа документация)
  - L13 ## 1. Защо директна BLE връзка
  - L31 ## 2. GATT
  - L48 ## 3. Рамкиране (transport layer)
  - L64 ### Правило за ACK (коренът на бъга до v1.1.52)
  - L77 ## 4. Удостоверяване и криптиране
  - L107 ## 5. Команди (protobuf `Command{type=1, subtype=2, …}`)
  - L132 ## 6. Поток и състояния в `XiaomiBandBleClient`
  - L156 ### Диагностичен лог
  - L177 ## 7. Бъгове, поправени в v1.1.53-ble
  - L188 ## 8. Офлайн тест: `scripts/ble-sim/`
  - L210 ## 9. Какви данни дава Band 8
  - L225 ### Акселерометър и жироскоп
  - L242 ### Какво конкретно има по пътя „без други устройства“
  - L257 ### Запис на суровите данни (от v1.1.54-ble)
  - L282 ## 9a. Интерфейс (от v1.1.55-ble)
  - L300 ## 10. Сглобяване
  - L317 ## 11. Референции

`motion/viewer/models/CREDITS.md` (9L)
  - L1 # Models and data used by the XEMS Motion test page

`server/CLAUDE.md` (11L)
  - L1 # server — XEMS license server (Cloudflare Worker + D1)

`server/README.md` (63L)
  - L1 # XEMS License Server (Cloudflare Worker)
  - L14 ## OTA обновяване (GitHub)
  - L21 ## API
  - L32 ## Тестове
  - L39 ## Deploy
  - L57 ## Разходи

`vr-bridge/README.md` (129L)
  - L1 # XEMS VR haptic bridge
  - L24 ## Tablet (in the APK since 1.1.395-ai; manual mode + zones since 1.1.396-ai)
  - L45 ## Build (layer)
  - L50 ## Loader shim (default — confirmed on a Quest 3 with Open Saber, Godot 4)
  - L61 ## Deploy on Quest 3 — `vr-bridge/patcher/xems_vr_patch.py`
  - L83 ## Tablet UI — the "VR" tile (1.1.402)
  - L96 ## Protocol
  - L111 ## Test
  - L117 ## Trainer's picture + cue (T_POSE / T_BUZZ, 1.1.616-ai)
  - L124 ## Zone hits (T_ZHIT, 1.1.579-ai)

`vr-bridge/patcher/android-launcher/README.md` (125L)
  - L1 # XEMS VR Launcher (on-device front end)
  - L18 ## Install (once)
  - L33 ## Game catalog (1.5) — `../catalog.json`
  - L44 ## Any APK — 📥 Downloads (1.6)
  - L50 ## Cable mode (1.8) — the stable path
  - L75 ## XEMS Studio comes ready (1.8.3)
  - L81 ## Every time
  - L86 ## Screen (landscape, XemsUi tokens, light + dark, Bulgarian + English)
  - L95 ## Pieces
  - L111 ## Limits (what still needs a hand)
  - L118 ## Build & test

`vr-workout/README.md` (222L)
  - L1 # XEMS Studio — EMS VR workout for Quest 3
  - L7 ## The game (v0.4) — on the beat, felt three ways
  - L18 ## Real legs from the XEMS Motion sensors (body.gd source 0)
  - L29 ## The chef — scenario "Готвачът" (home menu → Сценарий)
  - L71 ## Power of a hit — every scenario (`scripts/game/power.gd`)
  - L189 ## In the Quest browser (WebXR) — the way it ships now
  - L203 ## The trainer's pult (`scripts/game/coach.gd`, 1.1.615-ai)
  - L209 ## Build / preview
  - L218 ## Licences

`vr-workout/assets/CREDITS.md` (29L)
  - L1 # Asset credits

`wiems/PROTOCOL.md` (262L)
  - L1 # WiEMS unit — BLE protocol (from capture 1)
  - L16 ## Device
  - L24 ## Characteristics (value handle on this unit; match by UUID, never by handle)
  - L39 ## Characteristic names from the vendor app's code (NooFit Pro 1.1.4, read 2026-11-17)
  - L67 ## The vendor server (from NooFit Pro 1.1.4 IL, 17.11) — activation / minutes
  - L98 ## Firmware update (DFU) path — from NooFit Pro 1.1.4 IL (17.11)
  - L125 ## Every BLE write in the vendor app (complete inventory, 17.11)
  - L135 ## Live probe result on the owner's unit (1.35, 17.11 13:15 Sofia, report #18)
  - L146 ## Capture 2 (2026-11-28) — the vendor starting THIS unit, and what "02" really is
  - L162 ## Report #62 (2026-12-23, app 1.46) — the unit refuses the low-Hz / long-work program shape
  - L177 ## Report #63 (2026-12-28, app 1.46) — the same shape refusal, so the app now tests itself (→ 1.47)
  - L190 ## Sequences seen
  - L213 ## Still open
  - L221 ## Wiems Easy (com.wiemspro.wiemsProEasy 2.0.1)
  - L225 ## Seen on the unit (XEMS WiEMS app trace, 2026-10-16)
  - L236 ## The strengths write carries a check (decoded 2026-10-16) — the cause of "86"
  - L244 ## From the vendor's code (NooFit Pro = Wiems Easy for Android, `com.wiemspro.wiemsProEasy`, 2026-11-09)

`wiems/README.md` (74L)
  - L1 # WiEMS (WiemsPro) EMS unit → XEMS — how we get the BLE protocol
  - L15 ## Route 1 — HCI log from the iPad (no jailbreak, no IPA; do this first)
  - L37 ## Route 2 — the binary (cross-check, constants, checksum, limits)
  - L47 ## Route 3 — active probe from the Android tablet
  - L51 ## Into XEMS (after the protocol is written down in `wiems/PROTOCOL.md`)
  - L59 ## Facts so far
  - L67 ## Status

`xbody/CLAUDE.md` (54L)
  - L1 # xbody/ — mod for the XBody EMS unit (i.MX53, Yocto 1.7, Qt 4.8 app Newave 3.2.0)
  - L5 ## Model
  - L16 ## Build (on request: "дай файла за картата")
  - L42 ## Panel / bridge
  - L48 ## Rules

`xbody/panel/art/README.md` (15L)
  - L1 # Program icons (XBody panel, "Програми")
