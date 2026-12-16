#!/bin/sh
# Encouraging notes in the headset + the trainer's hands on it, off-device (docs/xems-vr-cheer.md):
#   A: the ladder, the walking, the summary, the pace, the movement's MET (VrCheer, VrMotion; tiny stand-ins)
#   B: the listener 1.5 (real TabletLink) ↔ the tablet (real VrTelemetryReceiver + VrHeadset) over loopback UDP
set -e
cd "$(dirname "$0")/../.."
D=scripts/vr-cheer-sim
V=branding/java/src/com/isaigu/gymapp/wearable/vr
JAR=android-sdk/platforms/android-30/android.jar
A=$(mktemp -d); B=$(mktemp -d)
javac -nowarn -source 8 -target 8 -encoding UTF-8 -d "$A" $(find $D/stubs-a -name '*.java') $V/VrCheer.java $V/VrMotion.java \
  $V/VrView.java $D/CheerSim.java 2>&1 | grep -v -E 'Picked up|bootstrap|^Note|warning' || true
java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -cp "$A" com.isaigu.gymapp.wearable.vr.CheerSim 2>&1 | grep -v 'Picked up'
javac -nowarn -source 8 -target 8 -encoding UTF-8 -d "$B" -cp "$JAR" vr-bridge/test/stubs/android/*/*.java \
  $V/VrWire.java $V/VrHapticEvent.java $V/VrHapticSink.java $V/VrControlSink.java $V/VrClockSync.java \
  $V/VrTelemetryReceiver.java $V/VrZoneSink.java $V/VrZoneHit.java $V/VrViewSink.java $V/VrView.java $V/VrPoseSink.java \
  $V/VrPose.java $V/VrSoundSink.java $V/VrHeadsetSink.java $V/VrHeadset.java $D/stubs-b/com/isaigu/gymapp/wearable/vr/VrBridge.java \
  bhaptics-spy/src/com/xems/bhspy/TabletLink.java $D/hook/com/xems/bhspy/TestHook.java $D/LinkSim.java \
  2>&1 | grep -v -E 'Picked up|bootstrap|^Note|warning' || true
java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -cp "$B:$JAR" com.isaigu.gymapp.wearable.vr.LinkSim "${XEMS_CHEER_PORT:-47831}" 2>&1 | grep -v 'Picked up'
