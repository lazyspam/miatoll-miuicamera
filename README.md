# MIUI Camera for miatoll

A KernelSU / Magisk / APatch module that installs MIUI Camera 4.5.000740.1 as a system app on
miatoll (Redmi Note 9 Pro / 9S / 9 Pro Max, Poco M2 Pro, Redmi Note 10 Lite): AOSP ROMs, stock
MIUI and HyperOS ports.

The installer looks up where the ROM keeps its camera (`com.android.camera`; MIUI: `/system`,
HyperOS: `/product`) and replaces it there, with its permissions on the same partition and the
camera libraries in /system/lib64 (HyperOS 4 keeps its own, fixed for miatoll). Every ROM gets `ro.miui.notch=1`; a ROM that
already has `ro.product.mod_device` keeps it (MIUI / HyperOS take their region from it), a ROM
without one gets the phone's codename (`ro.boot.hwname`). Both set the camera's device setup and UI.

Install it from the root manager app (as a module) or from recovery (TWRP / OrangeFox), which puts
the camera straight into the ROM's partitions, SELinux rules included. It installs on miatoll only
(checked with ro.boot.hwname). Built on [Dynamic Installer](https://github.com/BlassGO/DynamicInstaller)
5.5 by @BlassGO.

- MIUI Camera 4.5.000740.1 (priv-app, permissions and SELinux rules included)
- Camera JNI libraries with the Android 16+ fix, so Night mode and other heavy-processing shots save
- Adaptive icon overlay (no white plate, proper splash, themed icon)
- Runs on Android 12 and 13 as well (the camera's StreamConfigurationMap call fixed for them)

## Install

Download the zip from [Releases](https://github.com/lazyspam/miatoll-miuicamera/releases), flash it
in your root manager and reboot. The camera's data is cleared once on the first boot, so it asks
for permissions again. Updates show up in the root manager (`update.json`).

KernelSU / APatch: turn off **Umount modules** for Camera, your launcher, System UI and
Permission controller. Otherwise the icon and the app name show up wrong.

Tested on excalibur, Android 17: Infinity X and a HyperOS 4 port. On older MIUI / HyperOS the
install layout was checked against stock MIUI 14 and HyperOS 1 dumps; the camera itself is not
tested there yet.

## Layout

- `module/`: the zip as it is flashed (Dynamic Installer). `META-INF/com/google/android/magisk/` holds
  the payload and the module script (`customize.sh`), `META-INF/com/google/android/updater-script`
  the recovery install. `magisk/camera/MiuiCamera.apk` is over GitHub's 100 MB limit, so it is
  only in the release zip.
- `build.sh`: zips `module/` into `out/`.
- `update.json`, `changelog.md`: what root managers read for updates.
