#!/bin/sh
# Actiwear Wi-Fi sniffer (actiwear/sniffer) → build/actiwear/sniffer-<board>.bin (docs/xems-actiwear.md step 3).
# Board: c5 (XIAO ESP32-C5, default, 2.4 + 5 GHz) | c6 | s3. Flash: esptool write_flash 0x0 <merged .bin>,
# or the browser flasher (espressif.github.io/esptool-js) from a PC. arduino-cli + esp32 core go to build/xtool/arduino.
set -eu
REPO=$(cd "$(dirname "$0")/../.." && pwd)
T=$REPO/build/xtool; O=$REPO/build/actiwear
mkdir -p "$T" "$O"
export ARDUINO_DIRECTORIES_DATA=$T/arduino ARDUINO_DIRECTORIES_DOWNLOADS=$T/arduino/dl ARDUINO_DIRECTORIES_USER=$T/arduino/user
URL=https://espressif.github.io/arduino-esp32/package_esp32_index.json
case "${1:-c5}" in c5) B=XIAO_ESP32C5 ;; c6) B=XIAO_ESP32C6 ;; s3) B=XIAO_ESP32S3 ;; *) echo "board: c5|c6|s3"; exit 2 ;; esac
[ -x "$T/arduino-cli" ] || curl -fsSL https://downloads.arduino.cc/arduino-cli/arduino-cli_latest_Linux_64bit.tar.gz | tar xzf - -C "$T" arduino-cli
if [ ! -d "$T/arduino/packages/esp32/hardware/esp32" ]; then
	"$T/arduino-cli" core update-index --additional-urls "$URL"
	"$T/arduino-cli" core install esp32:esp32 --additional-urls "$URL"
fi
"$T/arduino-cli" compile --additional-urls "$URL" -b "esp32:esp32:$B" --output-dir "$O/$1" "$REPO/actiwear/sniffer"
cp "$O/$1/sniffer.ino.merged.bin" "$O/sniffer-$1.bin"
echo "→ $O/sniffer-$1.bin"
