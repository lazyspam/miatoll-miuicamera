## 4.5.000740.1-r4

- Fixed the camera closing on start on Android 17 builds with the newer StreamConfigurationMap
  (HyperOS 4, ColorOS 17). Older Android versions unchanged
- HyperOS 4: fixed the camera closing on start and after every photo. It keeps the ROM's own camera
  libraries, fixed for miatoll; every other ROM gets the same ones as before
- Fixed the camera closing on full-screen (20:9) photos where SELinux kept it from its own setting
- Camera libraries load on ROMs that keep the camera outside /system
- Same MIUI Camera 4.5.000740.1

## 4.5.000740.1-r3

- Flashable from recovery as well (TWRP / OrangeFox), built on Dynamic Installer 5.5 by @BlassGO:
  from recovery it installs straight into the ROM's partitions, from a root manager it is the module
- Fixed the camera closing on start where the ROM had an unlabeled libgui_shim_miuicamera.so: the
  camera JNI libs and the shim go to /system/lib64, the first place they are looked up on every ROM,
  with SELinux labels set (system_lib_file)
- Installs on miatoll only (ro.boot.hwname: curtana, excalibur, gram, joyeuse)
- mod_device: a ROM that has one keeps it; a ROM without one gets the phone's codename
- ro.miui.notch=1 on every ROM

## 4.5.000740.1-r2

- Fixed the camera closing on start on Android 12 and 13 (NoSuchMethodError in
  StreamConfigurationMap): it now uses the constructor those versions have. Android 14+ unchanged
- Same MIUI Camera 4.5.000740.1, only its code changed

## 4.5.000740.1

- MIUI Camera 4.5.000740.1 as a system app for miatoll: AOSP ROMs, stock MIUI and HyperOS ports
- The installer finds where the ROM keeps its camera (MIUI: /system, HyperOS: /product) and
  replaces it there, with its permissions on the same partition
- Night mode and other heavy-processing shots work on Android 16 and 17
- Camera libraries replace the ROM's own copies (/system, /system_ext, /product)
- AOSP ROMs get the camera's mod_device and notch (they set its device setup and UI);
  MIUI / HyperOS keep their own
- Adaptive icon (no white plate, proper splash, themed icon)
- Smaller module: 110 MB instead of 136 MB
- KernelSU / APatch: turn off Umount modules for Camera, your launcher, System UI and Permission controller
