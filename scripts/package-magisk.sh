#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

OUT="\${1:?Usage: package-magisk.sh <output-dir>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$OUT/module"

[[ -d "$ROOT/magisk" ]] || { echo "ERROR: Magisk module template is missing" >&2; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -a "$ROOT/magisk/." "$STAGE/"

mkdir -p \
  "$STAGE/system/vendor/bin/hw" \
  "$STAGE/system/vendor/etc/init" \
  "$STAGE/system/vendor/etc/dolby" \
  "$STAGE/system/vendor/etc/vintf/manifest" \
  "$STAGE/system/vendor/lib64/soundfx" \
  "$STAGE/system/vendor/lib64"

copy_required() {
  local source_dir="$1" destination="$2"
  local files=( "$source_dir"/* )
  if (( \${#files[@]} == 0 )); then
    echo "ERROR: Required module source directory is empty: $source_dir" >&2
    exit 1
  fi
  cp -a "\${files[@]}" "$destination/"
}

copy_required "$ROOT/proprietary/vendor/bin/hw" "$STAGE/system/vendor/bin/hw"
copy_required "$ROOT/proprietary/vendor/etc/init" "$STAGE/system/vendor/etc/init"

lib_files=( "$ROOT/proprietary/vendor/lib64/"*.so )
soundfx_files=( "$ROOT/proprietary/vendor/lib64/soundfx/"*.so )
if (( \${#lib_files[@]} == 0 || \${#soundfx_files[@]} == 0 )); then
  echo "ERROR: Dolby shared libraries are missing" >&2
  exit 1
fi
cp -a "\${lib_files[@]}" "$STAGE/system/vendor/lib64/"
cp -a "\${soundfx_files[@]}" "$STAGE/system/vendor/lib64/soundfx/"

copy_required "$ROOT/configs/vintf" "$STAGE/system/vendor/etc/vintf/manifest"

for file in \
  "$ROOT/configs/dax/dax-default.xml" \
  "$ROOT/configs/media/media_codecs_dolby_audio.xml"; do
  [[ -s "$file" ]] || { echo "ERROR: Required Vendor configuration missing: $file" >&2; exit 1; }
done

cp "$ROOT/configs/dax/dax-default.xml" "$STAGE/system/vendor/etc/dolby/"
cp "$ROOT/configs/media/media_codecs_dolby_audio.xml" "$STAGE/system/vendor/etc/"

find "$STAGE/system/vendor/bin" -type f -exec chmod 0755 {} +
find "$STAGE/system/vendor/lib64" -type f -exec chmod 0644 {} +
find "$STAGE/system/vendor/etc" -type f -exec chmod 0644 {} +

ZIP="$OUT/LunarisDolby-Miatoll-Vendor-Magisk.zip"
mkdir -p "$OUT"
(
  cd "$STAGE"
  zip -qr "$ROOT/$ZIP" .
)
unzip -t "$ROOT/$ZIP" >/dev/null

if find "$STAGE/system" -mindepth 1 -maxdepth 1 ! -name vendor | grep -q .; then
  echo "ERROR: Non-Vendor files found in module staging area" >&2
  exit 1
fi

echo "Created Vendor-only module: $ROOT/$ZIP"
