#!/bin/sh
# The headset's sound → the body, off-device: the listener's band analysis + the tablet's engine on a synthetic track.
set -e
cd "$(dirname "$0")/../.."
O=$(mktemp -d)
javac -nowarn -source 8 -target 8 -d "$O" bhaptics-spy/src/com/xems/bhspy/Bands.java \
  branding/java/src/com/isaigu/gymapp/wearable/vr/VrSound.java branding/java/src/com/isaigu/gymapp/wearable/vr/VrSoundSink.java \
  scripts/vr-sound-sim/SoundSim.java 2>&1 | grep -v -E 'Picked up|bootstrap|^Note|warning' || true
java -cp "$O" com.xems.bhspy.SoundSim 2>&1 | grep -v 'Picked up'
