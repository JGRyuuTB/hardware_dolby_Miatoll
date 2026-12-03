#!/usr/bin/env bash
set -euo pipefail

APK="${1:?Usage: package-magisk.sh <apk> <output-dir>}"
OUT="${2:?Usage: package-magisk.sh <apk> <output-dir>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$OUT/module"

rm -rf "$STAGE"
mkdir -p "$STAGE"

cp -a "$ROOT/magisk/." "$STAGE/"
mkdir -p \
  "$STAGE/system/vendor/bin/hw" \
  "$STAGE/system/vendor/etc/init" \
  "$STAGE/system/vendor/etc/dolby" \
  "$STAGE/system/vendor/etc/vintf/manifest" \
  "$STAGE/system/vendor/lib64/soundfx" \
  "$STAGE/system/vendor/lib64" \
  "$STAGE/system/app/LunarisDolby"

cp "$ROOT"/proprietary/vendor/bin/hw/* "$STAGE/system/vendor/bin/hw/"
cp "$ROOT"/proprietary/vendor/etc/init/* "$STAGE/system/vendor/etc/init/"
cp "$ROOT"/proprietary/vendor/lib64/*.so "$STAGE/system/vendor/lib64/"
cp "$ROOT"/proprietary/vendor/lib64/soundfx/*.so "$STAGE/system/vendor/lib64/soundfx/"
cp "$ROOT"/configs/dax/dax-default.xml "$STAGE/system/vendor/etc/dolby/"
cp "$ROOT"/configs/media/media_codecs_dolby_audio.xml "$STAGE/system/vendor/etc/"
cp "$ROOT"/configs/vintf/*.xml "$STAGE/system/vendor/etc/vintf/manifest/"
cp "$APK" "$STAGE/system/app/LunarisDolby/LunarisDolby.apk"

# Keep vendor binaries executable; libraries and configuration remain read-only.
find "$STAGE/system/vendor/bin" -type f -exec chmod 0755 {} +
find "$STAGE/system/vendor/lib64" -type f -exec chmod 0644 {} +
find "$STAGE/system/vendor/etc" -type f -exec chmod 0644 {} +
chmod 0644 "$STAGE/system/app/LunarisDolby/LunarisDolby.apk"

ZIP="$OUT/LunarisDolby-Miatoll-Magisk.zip"
(
  cd "$STAGE"
  zip -qr "$ROOT/$ZIP" .
)
echo "Created $ZIP"
