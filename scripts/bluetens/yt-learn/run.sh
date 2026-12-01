#!/bin/sh
# YouTube learning (yt-xems.js) in headless Chromium: sh scripts/bluetens/yt-learn/run.sh
set -e
D="$(cd "$(dirname "$0")" && pwd)"
OUT="$(mktemp -d)"; trap 'rm -rf "$OUT"' EXIT
python3 - "$OUT" <<'P'
import wave, struct, math, sys
out = sys.argv[1]; sr = 44100; beat = 60 / 140
w = wave.open(out + '/beat.wav', 'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(sr)
fr = bytearray()
for i in range(sr * 20):
    t = i / sr; ph = t % beat
    s = 0.9 * math.sin(2 * math.pi * 60 * ph) * math.exp(-ph * 40) if ph < 0.08 else 0.0
    s += 0.05 * math.sin(2 * math.pi * 440 * t)
    fr += struct.pack('<h', int(max(-1, min(1, s)) * 32000))
w.writeframes(bytes(fr)); w.close()
open(out + '/index.html', 'w').write('<!doctype html><video id=v src="beat.wav" preload=auto></video>')
P
OUT="$OUT" node "$D/learn.js"
