#!/system/bin/sh
ui_print "****************************************"
ui_print " Lunaris Dolby - Vendor-only module"
ui_print "****************************************"

ARCH="$(getprop ro.product.cpu.abi)"
SDK="$(getprop ro.build.version.sdk)"
DEVICE="$(getprop ro.product.device)"

case "$ARCH" in
  arm64-v8a) ;;
  *) abort "Unsupported ABI: $ARCH. This module requires arm64-v8a." ;;
esac

case " curtana joyeuse excalibur gram miatoll " in
  *" $DEVICE "*) ;;
  *) abort "Unsupported device codename: $DEVICE. Intended for Miatoll family only." ;;
esac

[ "$SDK" -ge 36 ] || abort "Android 16 (SDK 36+) is required. Detected SDK: $SDK"

ui_print "Device: $DEVICE"
ui_print "Android SDK: $SDK"
ui_print "Checking existing Vendor files..."

# Keep ROM-provided files. Only files absent from the live Vendor partition
# remain in the systemless overlay and are added by Magisk.
if [ -d "$MODPATH/system/vendor" ]; then
  find "$MODPATH/system/vendor" -type f | while IFS= read -r module_file; do
    relative_path="\${module_file#"$MODPATH/system/vendor/"}"
    live_file="/vendor/$relative_path"
    if [ -e "$live_file" ] || [ -L "$live_file" ]; then
      rm -f "$module_file"
      ui_print "Keeping ROM file: $relative_path"
    else
      ui_print "Adding missing file: $relative_path"
    fi
  done
  find "$MODPATH/system/vendor" -depth -type d -empty -delete
fi

ui_print "Lunaris Dolby Vendor files prepared."
