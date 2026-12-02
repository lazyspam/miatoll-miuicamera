# MIUI Camera for miatoll

A KernelSU / Magisk / APatch module that installs MIUI Camera 4.5.000740.1 as a system app on
miatoll ROMs (Redmi Note 9 Pro / 9S / 9 Pro Max, Poco M2 Pro, Redmi Note 10 Lite).

- MIUI Camera 4.5.000740.1 (priv-app, permissions and SELinux rules included)
- Camera JNI libraries with the Android 16+ fix, so Night mode and other heavy-processing shots save
- Adaptive icon overlay (no white plate, proper splash, themed icon)

## Install

Download the zip from [Releases](https://github.com/lazyspam/miatoll-miuicamera/releases), flash it
in your root manager and reboot. The camera's data is cleared once on the first boot, so it asks
for permissions again. Updates show up in the root manager (`update.json`).

KernelSU / APatch: turn off **Umount modules** for Camera, your launcher, System UI and
Permission controller. Otherwise the icon and the app name show up wrong.

Tested on excalibur, Android 17.

## Layout

- `module/`: the module as it is flashed. `MiuiCamera.apk` is over GitHub's 100 MB limit, so it
  is only in the release zip.
- `build.sh`: zips `module/` into `out/`.
- `update.json`, `changelog.md`: what root managers read for updates.
