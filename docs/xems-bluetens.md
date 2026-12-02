# Bluetens — protocol and the XEMS module plan

Source: the Bluetens Android app 7.0.105 (APKPure), an Ionic/Cordova app — the whole device logic is plain JS in
`assets/www/build/main.js` (UltraCreation "loki" shell), so nothing below is guessed from traffic. Read on 2026-10-13.
The vendor's catalogued programs are in `branding/bluetens/programs.json` (scripts/bluetens/import-vendor.py); the APK is not.

## Device
- Small TENS/EMS unit; the app drives one output per device with one strength step **1..60** (no per-channel control in the protocol).
- Advertised names (case-insensitive): Classic `bluetens`, `bluetensq`, `bluetensx`, `blt`, `*.blt`, `pkt`, `bt2`,
  `mdt`, `bluetens2`; Sport/Duo `bst`, `duosport2`, anything with `duo` / `sport`. Several devices = several links.
- Firmware images ship in the app (`assets/upgrade/*.bin`, OTA via `>ota`); we never flash.

## Transport
- BLE GATT, "serial" profile: service **FFE0**, characteristic **FFE1** (notify + write; write-without-response
  when the characteristic offers it and firmware ≥ 2.0.0, else write-with-response).
- 20-byte writes, ≥ 27 ms apart (app targets ~5.9 kbit/s).
- **Text shell**: every command is ASCII `>cmd args` + `\r\n`; every answer is a `\r\n`-terminated line.
  Status lines are `<code>: <text>` (0 = OK, anything else = error text). One request in flight at a time.

## Commands (what the app uses)
| Command | Answer | Meaning |
|---|---|---|
| `>ver` | `v.1.2.3` / `ver=…` | firmware; app packs it as `(maj*1000+min)*10000+build` |
| `>bat` | `<mV>` or `<mV>:…` | battery in mV (v2: /5000 = %). App sends it every 20 s while running = keep-alive |
| `>stat` | `tick=<s>,str=<n>,md5=…,dmd5=…` | running time, strength, md5 of the running / default file |
| `>ls` | file list lines | files on the device |
| `>md5 <file>` | md5 | skip the upload if it matches |
| `>cat <file> -l=<bytes>` then raw bytes | `3: end of cat` | upload a program file |
| `>rm <file>` | status | delete a file |
| `>ssta <file>` | status | **start** a program |
| `>str <1..60>` | `str=<n>` or `<n>` | **set strength** (only while running) |
| `>osto` | status | **stop output** |
| `>mode [0\|2]` | `mode=…` | 0 = sync, 2 = async (Eurocept firmware ≥ 3.003.0008) |
| `>sdef <file>` / `>ndef i=<file>` | `sdef=…` / status | program the device's own button runs offline |
| `>btnm <name>` | `btnm=…` | rename the device |
| `>shdn` / `>rst` | — | power off / reset |
| `>clrfs -s=<n>`, `>fmt BBFS`, `>format . ultrafs`, `>ota -s= -c=` | — | maintenance, **not for XEMS** |

Connect sequence of the app: connect → notify FFE1 → `>ver` → `>bat` → `>sdef` (read default) → `>stat` → `>mode`.
Start: (`>md5` → `>cat` if different) → `>mode` → `>ssta` → strength starts at 1 → `>str n` as the user turns it up.

## Program format (.lok) — `scripts/bluetens/lok.py`
ASCII, e.g. `V1D16{|R1P96F6C708}{R47|R2P96F6|F7}`: `V` version, `D` digit base (10/16), `{…}` section, `|` block
(inherits the previous block), `R` repeat, `I` pause ms, `F` Hz, `T` Hz×10, `P` pulse width µs (≤ 400),
`C` pulses per repeat, `<S1S2…>` section playlist. Time = Σ (1000/F·C + I)·R. Full grammar in the script's docstring.
The script parses all 334 vendor programs and rebuilds 332 of them byte-for-byte (the other 2 differ only in a
redundant token), so XEMS can **write its own programs** — the device needs no vendor file and no vendor server.

## Unsolicited lines
`NOTIFY strength <n>` (the pad's own button), `NOTIFY stop` (program ended), `NOTIFY noload` (electrodes off the
skin), `NOTIFY low` (battery), `NOTIFY shutdown` / `NOTIFY disconnect`, `NOTIFY error`, `NOTIFY insufficient space`.

## In XEMS (1.1.431-ai) — a page of its own, apart from the suit (owner, 2026-10-13)
Owner: Bluetens is **totally separate** from the suit and its training — only a button in the dock opens it; nothing
of it mixes into the training screen. The owner has a classic pad and a Duo.
- **Dock:** link tile "Bluetens" (`XemsNav.K_BLUETENS`, icon `XemsIcon.PADS`); on a fresh bar by default, and put on
  an existing bar once if there is room (`bluetens_docked`); movable like every tile.
- **Page** `wearable/bluetens/BluetensScreen` (landscape, full screen): left — program (5) and minutes (10/15/20/30);
  right — time left with a bar, then one card per pad (classic, or Duo 1 / Duo 2) with its strength 0–60 big and
  − / + (hold repeats); footer — one primary ▶ Пусни / ■ Спри. Pads are found and linked by themselves (up to 2).
  Electrodes off → amber line on that pad's card. ⓘ = the impulse in numbers + how to place the electrodes.
  **✕ stops the pads; "—" folds the window and they keep running (1.1.438).**
- **Code** (compile:wearable): `BluetensLok` (format), `BluetensPrograms` (XEMS's ready programs), `BluetensProgram`
  + `BluetensStore` + `BluetensEditor` (the manual module), `BluetensShell`
  (the conversation: queue, one request in flight, strength coalescing, md5 → upload only when changed, keep-alive
  `>bat` every 20 s while running), `BluetensAdvert` (tell a pad / Duo / v2 from the advert), `BluetensScan`,
  `BluetensLink` (GATT, 20-byte writes ≥ 27 ms apart, reconnect), `BluetensScreen`. All pure parts are tested
  offline: `bash scripts/bluetens/run.sh` (a simulated pad + every program re-read by `lok.py`).
- **Programs** (`BluetensPrograms`, files `X<code><min>` on the pad): Възстановяване 3–8 Hz · 250 µs; Масаж 80 Hz
  bursts of 0.1 s + 4 Hz; Облекчаване burst TENS 100 Hz × 7 / × 5 · 150 µs; Активиране 50 Hz · 300 µs, 0.5 s rise,
  3.5 s hold, 6 s rest at 4 Hz; Загряване 4 → 12 → 4 Hz. All inside docs/xems-safety-limits.md (fused ≤ 4 s,
  ≤ 300 µs from 100 Hz, rest ≤ 10 Hz). Strength always starts at 1.
- **Manual module** (1.1.432-ai, owner: "I want control over the parameters, programs I create" — the ready ones
  stay): the left column has two tabs, "Готови" and "Мои · ръчно". "Мои" lists the trainer's programs (name, time,
  steps, Hz / µs range), ✎ opens `BluetensEditor`, ＋ makes a new one. The editor is full screen. Each step has
  time, Hz, pulse width µs, impulse s (0 = continuous, only under 20 Hz), pause s, pulses in the pause (0 = silence,
  ≤ 10 Hz) and soft rise. Steps sit side by side; ⧉ duplicates, ✕ removes. Every change goes through
  `BluetensProgram.safe` (`ai/SafeLimits`): the value shown is what the pad gets, and an amber line says why. Saved
  as you go (`BluetensStore`, prefs `xems_bluetens` / `progs`). On the pad all own programs share one file, `XMINE`.
- **На живо** (1.1.433-ai, owner: "real-time control of the parameters"): a third tab. Kind of current
  (Импулси / Австралийски ток), Hz, µs, burst ms, impulse s, pause s, and the minutes. While the pads run, a change
  is sent 0.6 s after the last tap. The protocol has no live parameter command; only `>str` is live. So
  `BluetensShell.swap` uploads a program for the time left under the other file (`XLIVA` ↔ `XLIVB`, never over the
  one playing), sends `>ssta` and then `>str <the strength before>` (`>ssta` restarts at 1). A newer change replaces
  one still waiting, and a `NOTIFY stop` during the swap is not the end of the session. If the pad refuses `>cat`
  while running, the shell ends the line it polluted (bare CRLF), sends `>osto`, and does the newest swap again.
  The simulated pad covers all three firmware variants. "Запази като моя програма" copies the values into "Мои".
- **Australian current** (`Step.burstMs`, 1–5 ms; storage adds an 8th number; old 7-number lines still read):
  bursts of 1 kHz pulses (`F1000`, `C = burst ms`, `I = 1000/rate − burst`), with the step's Hz as the burst rate.
  The pad tops out at 1200 Hz (vendor `MAX_FREQ`), and its own `PAIN.lok` runs 1200 Hz bursts of 3–9 pulses at
  100 µs. So 1 kHz works, but the 2.5–4 kHz kind (and a true sine) is out of the pad's reach: these are rectangular
  biphasic pulses. Width ≤ 250 µs. The burst rate goes through the same limits as Hz, so ≥ 20 bursts/s is an
  impulse with a pause. The classic setting is 4 ms × 50/s.
- **Window over XEMS + the native programs** (1.1.438-ai, owner, 2026-10-14: "a modal window; minimised, Bluetens keeps
  working; XEMS and Bluetens run together; every program of the native Bluetens app in our module; only on an unlocked
  tablet"):
  - The page is a large modal (96 % × 94 %), XEMS visible around it. **"—"** in the header (or Back while pads are
    linked) folds it to a floating pill (`BluetensMini`): time left with a blinking dot, the program, ⚡ strength per
    pad, ■ stop. The pill floats over XEMS (`FLAG_NOT_TOUCH_MODAL | FLAG_NOT_FOCUSABLE`: touches outside go to XEMS),
    drags anywhere (place kept in prefs `mini_x` / `mini_y`), a tap opens the window again. The links, the shell and
    the timers stay alive while folded — only **✕** closes and stops the pads. One window at a time
    (`BluetensScreen.current`): the dock tile reopens the folded one.
  - Fourth tab **"Bluetens"** (1.1.439-ai, owner: "every program of the native app, by body part — no dependency on
    that app being installed"): the Bluetens app's own catalog, **shipped inside XEMS** — 219 programs, 17 body parts,
    9 categories, Bulgarian names and descriptions. `scripts/bluetens/import-vendor.py <unpacked APK>/assets/www` reads
    `assets/i18n/scriptfile.json` (FileName → category, mode, program family, body parts), `light.json` (the long
    30–600 min variants), `bg|en/master.json, cat.json, ui.json` (names) and `assets/lok/*.lok`, checks every file with
    `lok.py`, and writes `branding/bluetens/programs.json` (one file: catalog + the .lok text, ~165 KB);
    apply-exercise-assets.py ships it as `assets/xems/bluetens.json`; `BluetensLibrary` reads it off the main thread.
    The vendor's 132 other .lok files (not in its catalog — no name, not shown by the app) are left out. The
    `Override` entries of scriptfile.json only change the exercise picture / text, not the file.
    UI: chips "where on the body" (head → feet) → chips of the categories that part has → programs two to a row
    (time · Hz · µs), a 📍 line where the electrodes go (`BluetensLibrary.placement`); ⓘ = the program's own
    description. Played byte for byte, file `XNAT` on the pad; all inside 400 µs and ≤ 300 µs from 100 Hz (checked).
    The vendor APK itself is not in the repo (owner's Google Drive copy, Bluetens 7.0.105 APKPure).
  - **Only on an unlocked (admin) tablet** (`SuitStandard.unlocked()`): a locked tablet has no dock tile, no menu row,
    and `BluetensScreen.open` does nothing.
- Not done yet: no device test (protocol from the vendor app only); `>mode` (async, Eurocept) is not sent.
- **1.1.616 — learning in seconds (owner: "an extraction tool, as the XEMS engine does it?").** Extracting YouTube's
  audio stream was declined again (YouTube's terms; the stream URLs are ciphered and change). Instead: (1) **learning at
  3×** with a sample clock — the clip's ms of each sample is a straight line fitted through every (samples so far,
  video clock) pair, so the tablet's coarse video clock and the true speed at 3× come out right on average (headless
  Chromium, 140 BPM test clip: 2× 5.3 ms, 3× 10.2 ms mean error; 4× breaks — the browser loses sound); the page
  reports samples' speed ÷ video speed, and a clip with > 2 % lost is learned again at 2× by itself. (2) **The shared
  library** (`server/src/maps.js`, D1 `yt_maps`, `GET|PUT /v1/maps/yt/<id>`; PUT with the tablet's licence token): a
  map is numbers, not sound — the first tablet that learns a clip (or reads its file) sends its map, every other tablet
  gets it in a second ("· от библиотеката"). `BluetensMapShare`.
- **1.1.615 — the pad is the clock (owner's log of 1.1.614 + "acceptable: ~10–15 s per song before it starts").**
  The log showed the cause: a `>ssta` before almost every hit (the live 4-sensation switching restarted the pad 1–2× a
  second — the "reload" again), a map that missed the beat (140 BPM read as 93: learned at 2× where the tablet's video
  clock is coarse), and YouTube's own stalls (16 s at 35.4 s, then half speed for 3 s). Now: each item is rendered into
  the pad's own program again (frequencies, widths and hits inside, to the ms) in **2-minute segments** (`XSA` / `XSB`,
  ≈ 10 KB, 20 s tail); the first one is sent before ▶, every next one while the one before plays, and started (one
  `>ssta` per 2 min) so that its music begins where the segment before ends. **The pad is the clock**: its program time
  = the confirmed start (`BluetensShell.startedNs`) − RTT/2; every 50 ms the heard music (`position − audio latency`,
  measured) is compared with it: |error| < 25 ms nothing, ≤ 300 ms the music's speed 1 ± error/2500 (≤ 4 %, pitch kept —
  YouTube's playbackRate / MediaPlayer PlaybackParams), ≤ 1.5 s a jump, more (a seek in YouTube, a long stall) → the
  rest of the segment rendered from the heard position, sent (`XSR`) and started, the music waiting there. Pause = the
  media pauses, the pads stop; ▶ = the same fresh start from there. The log gets each start and every 2 s
  "звук / програма / разлика / скорост". Learning is 1× (`yt1x_` maps — the 2× ones are learned again by themselves);
  the beat grid only at ≥ 75 % confidence.
- **1.1.613 (owner: "no manual sync — it must correct itself, precisely, in real time"; "not one frequency for the
  whole rhythm"):** four sensation programs on the pad (uploaded once, ~25 B each, an hour): `XKB` deep thump 50 Hz ·
  250 µs, `XKM` punch 100 Hz · 200 µs, `XKH` tingle 5 ms of 1 kHz × 25/s · 150 µs, `XKL` melody taps 8/s · 180 µs.
  `BluetensLive.drive` per **20 ms**: level + sensation (bass / punch hold 80 ms, highs 40 ms lighter, melody faint;
  ≤ 400 ms strong a second). Every 20 ms: `position − audio latency + RTT/2 + 40 ms` → level; **before each main hit**
  (bass ↔ punch) the pads are switched to its program (`>ssta` + `>str 1`, ≈ 2 RTT) once the hit before has ended —
  highs ride on the current program (an eighth-note hat is closer than a switch takes); only-highs passages get the
  tingle. Sync is **measured, never set**: the pads' `>str` round trip (EMA), YouTube's audio output latency from the
  page (WebAudio `baseLatency + outputLatency` of a running context — Bluetooth speakers included), a file's from
  Android (`AudioManager.getOutputLatency`, 120 ms if unknown). The manual "Звук спрямо тялото" is gone. Test:
  `liveDrive()` — 140 BPM live clip: every hit on the eighth grid, bass + punch + tingle, ~2 switches a second.
- **Third test (owner, 1.1.611): "terrible sync — the file is reloaded every time; neither the start nor the stop is
  on time; YouTube must be started again by hand".** Rendering the music into files was the wrong model for this pad:
  every start / pause / seek / next part = an upload (~700 B/s) + `>ssta` (restarts). **1.1.612 — live** (`BluetensLive`),
  as Music EMS drives the suit: one base program (`XBASE`, 50 Hz · 200 µs, an hour, 22 B — uploaded once, md5 after),
  and the music **as the strength**: every 40 ms the media's own clock (file or YouTube — whatever the trainer does in
  YouTube's own controls, now visible) → the map's level per 100 ms (`BluetensLive.drive`: bass / mid hit = its felt
  level, highs lighter, melody faint, 0 between; ≤ 4 strong windows a second) read at `position − 120 ms (sound) + RTT/2
  (the pad's measured `>str` round trip, ~70–100 ms) + 40 ms (muscle) − sync` → each person's strength = level × their
  maximum (sent only on a change; 1 = nothing). − / + and "Всички" set the maximum (🔒 as before). Start = `>ssta XBASE`
  + play; pause / seek / resume / next song = the media only. Lost: the per-hit frequency and width (the pad has no live
  command for them) — the beat, the dynamics and the timing are what the strength carries. Test: `liveDrive()`.
- **Second device test (owner's log, Duo 3.0.12, 1.1.610):** `>md5 XACT10` → `1002: failure` (no file); `>cat XACT10
  -l=84` → `1028: failure` at once — **a new file is refused when the memory is full** (filled by the earlier "Ритъм"
  parts); rewriting an existing file (`XLIVA`) works, so "На живо" and the face (files already there) ran, "Готови"
  did not. Codes are 4-digit on this firmware (0 = ok, 3 = end of cat, 1000+ = failure). 1.1.611: (1) `refused()` = a
  negative or 1000+ code; (2) the program's bytes wait 450 ms after `>cat` and are not sent after a refusal (before,
  they landed in the command line); (3) on a refusal `>ls`, `>rm` of **our** files (`X…`; the vendor's never start
  with X) that this link does not use, then the upload once more; (4) "🧹 Изчисти паметта" in the log window (the pad
  has no button for it); (5) "Ритъм" as a **stream**: 30 s parts (≈ 2–3 KB), only two on the pad (`XMA` / `XMB`), the
  next one sent while the other plays — a training of any length, never more than ~6 KB in the pad. Tested offline:
  `full()`, `stream()` in `BluetensSim` (a 7 KB pad).
- **First device test (owner's Duo, 1.1.607–608, 2026-12-02): uploads of the "Ритъм" parts (~10 KB) never finished, and
  after that the plain Bluetens page did not work either.** Cause (1.1.609): `BluetensLink.pump` dropped a 20-byte write
  when Android refused it (GATT busy) and sent the next one — rare with small programs, near certain over 500 writes. A
  pad that misses bytes of a `>cat` keeps counting: every later command is file data to it, it answers nothing — deaf
  until power-off. Fix: a piece leaves the queue only once delivered (refused → the same bytes again after 40 ms, up to
  100×; a write that returns an error → again, up to 3×). Recovery: an upload with no "end of cat" is finished with
  spaces + one line end of its own length (`BluetensShell.fill`); a pad that does not answer the first `>ver` after
  linking gets 13 000 of them (stuck from an earlier session), then the hello again. The pads' conversation is in
  `BluetensShell.log` (the "Ритъм" readiness chips open it). Offline test: `stuck()` in `BluetensSim`.

## Music in the muscles (1.1.603–607-ai) — tab "Музика"
Owner, 2026-12-01: "the same engine as Music EMS on Bluetens — the most real feel of the music in the muscles,
hearing it with the body"; then (1.1.604) "a playlist, songs straight after each other; several pads, one per
person; all together and each alone, up to what the person bears; quiet sounds felt too, at their own frequency".
Code (compile:wearable): `BluetensMusic` (pure: song → .lok), `BluetensMusicTab` (playlist, analysis, upload,
gapless audio + pad switching), `BluetensMusicStrip` (hits as bars + play head), `BluetensMusicPick` (system picker
through a headless fragment; songs join the player's playlist, `MusicPlaylistStorage`). Offline test:
`bash scripts/bluetens/run.sh` (`music()`, `normalising()` in `BluetensSim`).
- **Why rendered, not streamed:** the pad has no live Hz / width command (only `>str`), and BLE gives ~10 updates/s.
  The music engine (`MusicPlayerEngine.buildEnvelope`: level, rhythm onsets per band, tone, 20 ms) reads each song;
  `BluetensMusic` writes it into the program; the pad plays it on its own clock, each hit to the millisecond. Only Hz
  that divide 1000 (50 / 100 / 1000) → whole-ms blocks → file time = song time.
- **Level = a broadcast-style processor for the skin** (radio: loudness normalisation + slow AGC + kept transients;
  not a plain limiter, which flattens the punch). Felt electric magnitude grows ~charge^3.5 (Stevens; loudness
  ~intensity^0.3), so a song's 30–40 dB must become a narrow charge band, or quiet parts vanish and loud ones hurt:
  (1) per song, its 95th percentile = 0 dB (every song of a playlist felt alike, as ReplayGain); (2) AGC 3 : 1 over
  ±1.5 s, at most +15 / −4 dB (a quiet verse comes up, the chorus stays a bit over it); (3) hits keep their
  transient (width × 0.82…1 by the onset); (4) felt dB → width factor 2^(dB/35): −30 dB = 0.55 (just over the
  threshold when the strength is set for the loud parts), 0 dB = 1. Under −45 dB: silence. Test: a −24 dB verse is
  felt at ~82 % of the chorus width.
- **Depth and place by the sound's frequency:** bass hit → 2 / 3 pulses at 50 Hz, ≤ 280 µs (wide reaches the deep
  motor fibres: thump); mid → 3 / 5 at 100 Hz, ≤ 230 µs (punch); high → 3 / 5 ms burst of 1 kHz, ≤ 160 µs (narrow,
  surface: tingle). "Цялата музика" adds the melody between hits: single pulses 4–8 / s, brighter = faster and
  narrower (100 µs), darker = slower and wider (180 µs). "Само ударите" = hits only.
- **Timing for the ear:** a twitch peaks 40–60 ms after its pulse → bass hits start 40 ms, mid 30, melody 20 before
  the sound; the tingle (sensory) at the sound. Audio output latency 120 ms built in; "Звук спрямо тялото" ±20 ms
  steps up to ±600 ms (a Bluetooth speaker is later), kept.
- **Limits:** ≤ 280 µs at 50 Hz, ≤ 230 from 100 Hz, ≤ 250 at 1 kHz; a fused stretch ≤ 80 ms; ≤ 300 ms of fused hits in
  any second (fatigue — the later hit gives way); between hits ≤ 8 Hz.
- **Size:** the vendor's files reach 12.8 KB / 2 896 blocks / 501 a section → ≤ 12 000 B, ≤ 300 blocks a section,
  ≤ 60 sections. Repeated bars → a section with R. Otherwise in turn: coarser widths, slower melody, no melody, the
  weakest hits (hi-hats first). Live-recorded test songs: 2 min ≈ 10 KB with melody; 4 min = all hits, no melody;
  6 min = hi-hats thinned.
- **Playlist (up to 10):** tap songs in the order to play (numbers; tap again = out; "Изчисти"). Files `XM00…XM09`:
  the first = 3 s lead-in + song + 3 s tail, the rest = 300 ms + song + 3 s tail (the pad never stops between
  songs). As soon as the songs are read and pads linked, every program goes to every pad (md5: only what is new;
  ~700 B/s per pad, all pads at once) — "Слагам песните в устройствата · 5/16", then ✓; ▶ waits for it.
- **Gapless:** the audio is the clock — `setNextMediaPlayer` chains the songs with no gap. Every 40 ms the position is
  read; near the end the next file is started on every pad (`BluetensShell.play` = `>ssta` + `>str` back) at
  `end + 120 ms − sync − 300 ms − 40 ms (BLE)`, so its music lands where the next song is heard. Pads and sound
  re-align every song.
- **Several pads (up to 6, one per person):** cards slide sideways. "Всички заедно" − / +: one step on every running pad,
  up only to each one's 🔒 limit. A person's limit = the value the trainer lowers them to with their own − ("what
  they bear"); their + stops there; tap 🔒 to lift it. Lead-in: each pad comes back from 1 to 70 % of what it had last
  music session (by pad), never over its limit; any − / + stops that.
- **Workout clips (1.1.605):** "＋ Песен / клип" takes audio and video. A clip's sound track is read by the same
  engine (`MusicPlayerEngine` picks the file's audio track). Its picture plays in the left card while it runs (⛶ =
  full screen, `BluetensVideo`: pause / resume, "Всички" − / +, each person's strength with 🔒, ✕ back), letterboxed.
  Pictures do not chain: after a clip the next item starts 220 ms later, with its part on the pads.
- **Parts:** every item is cut into ≤ 2-minute parts (no part under 20 s), one file each (`XM00…`, at most 30): a
  40-minute clip fits, every part keeps full detail (≈ 10 KB), and a resume re-sends at most one part. The felt level
  and the beat are worked out over the whole item once (`BluetensMusic.analyse` → `Song`), so the parts match.
  Inside an item the next part is switched on the pads where the sound reaches its start.
- **Beat grid (`BluetensBeat`):** tempo by a comb over the first 3 min (70–190 BPM, ½ BPM steps, mild preference around
  120 against half / double), then a phase-locked walk (an onset near the expected beat pulls the beat 20 % and the
  period 5 %, at most ±4 %; none = keep the count). When steady (≥ 60 % of beats found an onset), every hit within
  35 ms of a 16th of the beat goes onto it. Test: a live 140 BPM clip (±20 ms) → 139.95 BPM, 100 %, kicks on whole
  beats within ~5 ms. The tempo shows by the item ("140 BPM · 3:24") and under the strip.
- **Pause / move:** ⏸ (footer or full screen) pauses the sound and stops the pads (their strength kept); while paused a
  touch on the strip moves the play head (whole item); ▶ Продължи renders that part from there (`XMRS`), sends it to
  every pad (~1–15 s by how much of the part is left), starts it with the strength back, and the sound follows
  `300 − 20 − 120 ms + sync` after the first pad answers. ■ in a pause ends the session.
- **YouTube (1.1.606) — first in the tab:** "＋ Линк" takes a YouTube link (straight from the clipboard when one is
  there; otherwise a field). Nothing of the clip is kept on the tablet: it plays from YouTube in the page
  (`BluetensTube`, one WebView with m.youtube.com), and the tablet keeps only its **map** (`BluetensMaps`, filesDir
  `xems_bluetens_maps/yt_<id>.map`: per 20 ms level dB×100 + rhythm + tone, 4 B ≈ 11 KB a minute; felt level, beat and
  the pads' programs are worked out from it again). Title from YouTube's public oEmbed, else the page title.
  - **Ads:** `assets/xems/yt-xems.js` carries YT Контрол's data layer verbatim (Radilovk/Game `yt-control/src/hook.js`,
    the owner's project): ads and Shorts are cut out of YouTube's JSON before the player sees them. Injected before the
    page's own code via the WebView's support-library glue (`BluetensDocStart` — what androidx's
    `addDocumentStartJavaScript` does, by reflection, the vendor app has no androidx); without that feature, at page
    start + a DOM fallback (an ad that gets through is muted and skipped). Only https YouTube / consent hosts load inside.
  - **Clock:** the page reports the video's own `currentTime` every 40 ms; `BluetensTube.position` smooths it (re-anchors
    on a jump > 120 ms, else 15 % toward it). YouTube's own start delay is measured each time (`yt_latency`, EMA) and
    the start is asked that much earlier. The page shows only the picture (YouTube's controls hidden; XEMS drives
    play / pause / seek / speed; YouTube's autoplay held). Buffering / an ad mid-way = an automatic pause of sound and
    pads, and an automatic resume when the clip has data again.
  - **A map — two ways:** 🎧 **Научи**: the clip plays once in the page at 2×, silent (🔈 to hear it); its sound goes
    through WebAudio (`createMediaElementSource` on the video — YouTube's MSE stream is same-origin) into the music
    engine's bands (full RMS, bass ≤ 150 Hz 2-pole, mid, treble ≥ 2.5 kHz) per 20 ms of the **clip's** time, so 2× and
    dropped blocks do not shift it → `MusicPlayerEngine.fromBuckets` → the same curves as a file. No permission, no
    sound kept. Checked in headless Chromium (a 140 BPM test clip, 20 s): learned in 10 s, 998 contiguous buckets,
    47 kicks found (46.7 expected), 7.6 ms mean off the true beat (the 20 ms grid). 📁 **От файл**: the same clip from a
    file, read once (not added to the library, not kept) — its map is used for the YouTube item (start assumed equal;
    "Звук спрямо тялото" fixes a constant offset).
  - Items without a map stay out of the playlist (hint says so). A YouTube item after another item starts when it is
    loaded (its pads wait: the part before ends in a 20 s faint tail). Files keep a map too (no second decode).
  - Risks (not on a tablet yet): YouTube page changes (CSS selectors, `.ad-showing`), the EU consent page (shown big
    once, accept inside), WebView versions without document-start (fallback), WebAudio on a progressive (non-MSE)
    stream = silence → "дай файла му с 📁".
- **"Ритъм" — its own page (1.1.607, owner: "the best practical design, easy, intuitive").** Menu / bar tile
  "Ритъм" (`XemsNav.K_RHYTHM`, icon `XemsIcon.BEAT`, magenta) → `BluetensScreen.openMusic`; the Bluetens page keeps its
  4 tabs. The page body is `BluetensMusicTab.fillPage` (the tabs' layout stays built but hidden: links, footer, render
  shared). Landscape, side by side — checked in app-sim (`SimBluetensMusic` → `tools/app-sim/out/rhythm-*.png`):
  - **Preparing:** left — sources, `▶ YouTube | ♪ От таблета`: one wide "＋ Постави линк от YouTube" (from the
    clipboard), rows with YouTube's thumbnail (kept in the maps folder), title, one state line (✓ 140 BPM · 15:00 /
    уча · 34 % / ще го науча / не се чу), one big ＋ / ✓ (in the playlist) and ⋯ (научи отново · карта от файл ·
    махни). A clip without a map **is learned by itself** (the playlist's ones, one at a time) in a panel over the list
    (picture, %, 🔇/🔈, ✕). Right — "Плейлист" (count · total time) + ⚙; a **readiness line** of chips (each pad ✓ /
    свързвам · Карти 3/3 · В устройствата 6/6 · YouTube ✓); the playlist as **cards sliding sideways** (picture with its
    number, title, state, ◀ ✕ ▶; a tap shows its strip); the strip of hits + "Ритъм 128 BPM · 256 удара в минута" and the
    colour key (● бас дълбоко · ● удари · ● високи леко). ▶ in the footer lights up when everything is ready.
  - **⚙** (rare): Усещане (само ударите / цялата музика) and Звук спрямо тялото, each with one line why.
  - **Session:** left — the stage: "2/3 · title" + time left; the YouTube / clip picture big (⛶), or for a song a
    **"now" window** (10 s, the play head at a third, every hit its true width, the coming ones bright); under it the
    whole item's strip (seek while paused). Right — "Всички заедно" − / + and **one row per person** (colour number,
    name + link / battery, 🔒 limit, − strength +, 52 dp). Footer: ⏸ Пауза · ■ Спри.
  - The strip draws one column per pixel (the strongest hit there, its kind's colour; the melody soft under it), so a
    30-minute clip reads as its shape, not a block.
- Not verified on a pad yet: the pad's clock drift, its file-system room for 10 songs (≤ 120 KB; NOTIFY "insufficient
  space" shows), the real `>ssta` delay, ssta-while-running on every firmware. App-sim `SimBluetensMusic` needs
  dl.google.com.

### The automatic sync check (1.1.617-ai, owner: "an automatic check, now or in real time")
`BluetensSyncCheck` — two independent witnesses while "Ритъм" plays, both visible in the log and as a badge by the
clock ("Проверявам синхрона…" → "Синхрон ✓ ±n мс" / "Изравнявам +n мс"; a tap opens the log):
- **The pad's own clock.** A quiet `>stat` ~4×/s (not while a segment uploads, not 1.5 s before the next one starts).
  Each answer bounds the program's true start: between *sent − (tick+1) s* and *answered − tick s*; the bounds of many
  answers at shifting phases close to ~one round trip. When the window is narrow (≤ max(70, rtt+30) ms, ≥ 6 answers)
  the assumed start (`padNs`, from the `ok` − rtt/2) moves to its centre (|diff| 15…400 ms; beyond that only a log
  line — the tick's meaning would then be different). Log: "⏱ часовникът на пада …", the ♪ line shows "часовник на
  пада ±n ms (k отг.)".
- **The map against the real sound.** `XEMSYT.listen(true)` taps the clip's audio while it plays (the learning
  processor, 1×, a fresh clock fit every ~10 s) → `XemsTube.hear(rows)` → onsets of the live loudness vs the map's
  (felt + rhythm) onsets, cross-correlation ±400 ms every 4 s; three agreeing answers (spread ≤ 60 ms) set `mapDelta`,
  and the error becomes *e = heard + mapDelta − pad*. Log: "👂 звукът срещу картата …".
- Not measured: the speaker's acoustic delay (the browser's `outputLatency` stands in) — that would need the mic.
- Tests: `bash scripts/bluetens/run.sh` (`syncCheck`: start found to ±45 ms from 40–140 ms answers; +60 / −100 / 0 ms
  map offsets read to ±10 ms; silence → no verdict); `sh scripts/bluetens/yt-learn/run.sh` (real Chromium: learned at
  3×, then heard live at 1× and 1.03× — map − sound 20 ms, within one bucket).

### Seeing the impulses, moving, pausing, the speaker (1.1.618-ai)
- **The impulse picture** (`BluetensPulseView`, owner: "see, not only feel, whether there is a delay") — by the pad's
  program clock (`padSongMs`), never by the sound: an orb that flashes with each impulse (kind colour, size = strength,
  a ring per pulse, "50 Hz · бас" inside) and a lane of the coming impulses toward a "now" line (Hz over the bars);
  ♪ marks where the music is against them (green ≤ 40 ms, amber beyond, with ms). A song: it is the picture
  (in place of the old "now" strip); a clip: under the video (video 282 dp). The legend names the frequencies
  (bass 50 Hz, punch 100 Hz, highs 1 kHz).
- **YouTube's own controls**: paused there (state READY for 3 ticks, not within 1.5 s of our own start) → the pads
  pause; played there while paused → resume from the clip's position (resync). A jump of the clip the watch did not
  make (> 450 ms off the expected progress, not within 0.8 s of our nudge or 1.5 s of the start) → the program from
  there. The strip: lifting the finger while playing → the program and the music from there (`seekEnd`).
- **🔈 Колонка −/+** (people pane, 10 ms steps, −300…+600, pref `bt_speaker_ms`): added to the measured audio latency
  while it plays; the music moves to it by speed. The speed correction now starts at 15 ms and stops at 6 ms
  (was a 25 ms dead band), so a 10 ms step is followed.

### The groove: the pad loops the song's bar (1.1.619-ai — owner: "another approach: no sync, no feel, pause / start far too slow")
Three earlier ways all sent the pad new programs while it played (live strength 1.1.612, sensations switched per hit
1.1.613, 2-minute pre-rendered segments 1.1.615) — Bluetooth is too slow for that, and every pause / move meant a new
file (seconds). Now **the pad plays the groove by itself** (`BluetensGroove`):
- The song's hits (the music engine) fold onto its beat grid: per 16th of the bar, the kind that sounds there in
  ≥ 30 % of the bars → 50 Hz bass / 100 Hz punch / 1 kHz highs, its pulses and width. Quiet bars (< 45 % of the
  usual bar's hits) are LIGHT (the beats only, 60 % width), runs < 4 bars merged.
- 8 tiny loop files per item (FULL / LIGHT × starting beat 0–3, ~100–300 B, an hour each): `XAF0`…`XBL3` (slot A / B
  for this / next item). 260 ms of near nothing first (`>ssta` restarts at strength 1; the `>str` after it lands
  before the first hit), then the loop — 1–8 bars, as many as make its length closest to whole ms (drift ≲ 0.1 ms/bar).
- **The music is the clock.** ▶ starts the music; the pads join on its next beat: `>ssta` is sent one-way trip
  (rtt/2) before that beat's file time 0 is heard (a handler timed to the ms, checked again when it fires). Pause =
  `>osto` + music pause (instant); play = music at once, the pads on the next beat (≈ 0.4 s); a move (the strip,
  YouTube's bar, YouTube's own pause / play) = the pads off, on again on the beat. Nothing is uploaded during a session
  except the next item's 8 files while this one plays.
- Checked all the time: the pad's position by its own clock (`soundAt`) against what is heard (+ the map check);
  > 35 ms off (≥ 6 s after the last start) → it starts again on the next beat. A LIGHT / FULL change starts the
  other file on that bar. `>stat` ticks refine the pad's start (as in 1.1.617).
- Fallback: an item without a beat grid (< 16 beats) keeps the 2-minute segments (the whole playlist does).
- Test: `bash scripts/bluetens/run.sh` (`groove`: 140 BPM folded, 8 files ≤ 600 B, an hour each, parse back; the
  pad's impulses by its own clock within 22 ms of the song's 16ths for 30 s).

## Notes
- Legal: talking to the device for interoperability is normally allowed; copying the vendor's programs or app
  code is not. The owner decided (2026-10-14) to ship the Bluetens app's program files and catalog in XEMS
  ("Bluetens" tab); XEMS's own programs ("Готови", "Мои", "На живо") are generated here.
