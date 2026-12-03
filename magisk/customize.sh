#!/system/bin/sh
ui_print "****************************************"
ui_print " Lunaris Dolby - Miatoll / Android 16"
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
ui_print "Installing vendor overlays and LunarisDolby app..."
