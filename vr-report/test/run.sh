#!/bin/sh
# The VR report agent's interval rules on the JVM (no Android needed).
set -e
D="$(cd "$(dirname "$0")/.." && pwd)"; O="$(mktemp -d)"
javac -nowarn -d "$O" "$D/src/eu/xems/vrreport/Intervals.java" "$D/test/IntervalsTest.java" 2>&1 | grep -v 'Picked up' || true
java -cp "$O" eu.xems.vrreport.IntervalsTest 2>&1 | grep -v 'Picked up'
