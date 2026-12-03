# GitHub Actions builds

The `ci-magisk-android16` branch adds a standalone Gradle build for LunarisDolby and a Magisk ZIP packager.

## Outputs

- `LunarisDolby.apk`: standalone app build.
- `LunarisDolby-Miatoll-Magisk.zip`: Magisk module containing the app, Dolby vendor prebuilts, init services, DAX configuration and VINTF fragments.

## Run

Open **Actions → Build Dolby APK and Magisk module → Run workflow**. Download the `Dolby-Miatoll-Android16` artifact after the run completes. Pushing a tag such as `v1.0.0` also attaches both files to a GitHub Release.

## Compatibility and limitations

This package is specifically gated to arm64 Miatoll codenames and Android 16 (SDK 36+). It does not build proprietary Dolby binaries: it packages the ARM64 prebuilts already tracked in this repository. The ROM must provide compatible Android vendor audio/HIDL dependencies and SELinux policy. The module overlays files; it cannot guarantee that every ROM loads the Dolby HAL, audio effect descriptors or codec fragment. Test on a recoverable device and keep a way to disable/remove the module before installing.
