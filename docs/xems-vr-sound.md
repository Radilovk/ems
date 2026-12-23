# The headset's sound in the suit (1.1.639-ai, listener 1.4)

Owner, 2026-12: "the sound in the ears and the feeling on the body as one — the widest rhythm one can feel; the strong
hits a little stronger, within limits; take the idea of our music engine into the Quest". Works with **any** game or
music on the Quest 3 (Meta Store / Horizon+ too): nothing in the game is patched.

## Path
`bhaptics-spy` (the XEMS listener on the headset, already there for the bHaptics hits) → opening it asks by itself (= **🔊 Звук към костюма**) →
Android playback capture (one system question "start"; only the sound is taken; media / game / unknown usages; a game
may forbid it → the microphone instead, said on both screens) → `Bands` (8 band-pass biquads on the mono mix, 10 ms
frames) → `T_AUDIO 0x09` (72 B: source, index, 8 × band power, total, peak; header time = AudioRecord's capture time)
→ tablet `VrTelemetryReceiver` (capture time on the tablet's clock via the link's PING/PONG) → `VrSound` → `VrDrive`.

Bands: 20–60 sub · 60–120 kick · 120–250 bass body · 250–500 · 500–1k · 1–2.5k (snare crack, voice, a racket) ·
2.5–6k · 6–16k (hats). Stereo is not used: the suit's channels are one per muscle, left = right.

## The feel (`VrSound`, = MusicPlayerEngine / MusicSync made live)
- Strength = loudness against the last seconds' peak (MusicSync's dB map) mixed with the rhythm: onsets per group
  (bass 50 %, mids 35 %, highs 15 %, each against its own slow level), normalised by the strong hits of the last
  second, gate 0.3. Mix 50 % rhythm, 65 % once the beat is locked. A pulse holds 50 ms, then decays (×0.85 / 10 ms).
- **On the beat**: tempo = autocorrelation of the onsets over 6 s (65–210 BPM, weighted to ~120), locked after
  three agreeing estimates; the phase is corrected by each hit on the beat (35 %). A predicted beat is written at
  `beat (captured) + EAR_MS 35 − BODY_MS 45 + the trainer's nudge` — the body and the ears meet. Hits off the beat
  (punch, explosion, fill) go at once. 4 missed beats → unlocked, everything reactive.
- **Accents** ("Ритъм + акценти", default): a hit ≥ 0.8 while loud ≥ 65 % → 110 ms extra on top of the ceiling:
  ≤ 10 % of it, ≤ 8 points, ≤ 1 per 300 ms; SafeGuard's absolute limits after it.
- **Hz by tone**: treble-vs-bass against this sound's own range → MusicSync's bass Hz (30) … treble Hz (85), 5 Hz
  steps, via `VrHitParams.soundHz` → `SoftRamp.vrHit` (a VR hit's own Hz wins while it runs).
- With hits (bHaptics zones / layer haptics) the stronger of the two drives; the zone focus stays.

## Trainer (VR sheet "VR хаптика")
"🔊 Звукът от очилата в костюма": Изкл. · Ритъм · Ритъм + акценти; live line (BPM · в такт ✓ · Wi-Fi ms ·
microphone); **синхрон** −/+ 10 ms (± 80; + = the body later) for what the estimates miss. The pult's Костюм hint
shows the same line.

## Tests
- `sh scripts/vr-sound-sim/run.sh` — synthetic track (124 → 100 BPM, an explosion, silence) through the real `Bands`
  + `VrSound`, Wi-Fi 18–26 ms: tempo found, kick felt vs heard median ≈ 0 ms (|p90| ≤ 25), reactive-only ≈ +37 ms.
- `bash bhaptics-spy/run-test.sh` — T_AUDIO over loopback into the real receiver (+ the sim).
- `sh tools/app-sim/run.sh -Dtest=SimVrSound` — the APK: frames from a fake listener → the sheet says 120 BPM, in time.

## Not known until the device
Whether Horizon OS shows the capture question / lets a game's sound be captured (bHaptics' own player does it, so the
path exists); EAR_MS / BODY_MS are estimates — the sync stepper corrects them by feel.
