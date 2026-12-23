#!/usr/bin/env bash
# Offline test of wearable/DayCore ("Последните 48 часа": levels and the day's easing) on the JVM.
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; ROOT="$(cd "${D}/../.." && pwd)"
OUT="$(mktemp -d)"; trap 'rm -rf "${OUT}"' EXIT
javac -nowarn -encoding UTF-8 -d "${OUT}" "${ROOT}/branding/java/src/com/isaigu/gymapp/wearable/DayCore.java" "${D}/DaySim.java" 2>&1 | grep -v "Picked up" || true
java -Dstdout.encoding=UTF-8 -cp "${OUT}" DaySim 2>&1 | grep -v "Picked up"
