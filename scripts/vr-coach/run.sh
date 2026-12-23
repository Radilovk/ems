#!/bin/sh
# The trainer's line (docs/xems-vr-coach.md): the real game (vr-workout, headless, simulated player) against a fake
# tablet in Python — VIEWs arrive, every CMD is done once and shows in the next VIEW.
set -e
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
G="${GODOT:-/tmp/xems-godot/Godot_v4.4.1-stable_linux.x86_64}"
[ -x "$G" ] || { echo "no Godot 4.4.1 at $G (bash vr-workout/build.sh fetches it)"; exit 2; }
[ -d "$ROOT/vr-workout/.godot" ] || timeout 600 "$G" --headless --path "$ROOT/vr-workout" --import >/dev/null 2>&1 || true
timeout 120 "$G" --headless --path "$ROOT/vr-workout" -- --sim=1 --skiptut=1 --mute=1 > /tmp/vr-coach-game.log 2>&1 &
GP=$!
python3 -I "$ROOT/scripts/vr-coach/fake_tablet.py" 14; R=$?
kill $GP 2>/dev/null || true; pkill -f "path $ROOT/vr-workout -- --sim=1" 2>/dev/null || true
grep -E 'SCRIPT ERROR' -A2 /tmp/vr-coach-game.log | head -20
exit $R
