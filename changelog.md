## 4.5.000740.1-r3

- Fixed the camera closing on start where the ROM has an unlabeled or broken
  libgui_shim_miuicamera.so (SELinux refused it): the camera's JNI libs and the shim now also sit
  in the camera's own lib folder, which it searches first
- Module files get the SELinux labels a ROM gives them (system_file, system_lib_file for libraries)
- Flashable from recovery as well (TWRP / OrangeFox): built on Dynamic Installer 5.5 by @BlassGO.
  From recovery it installs straight into the ROM's partitions (camera, libs, permissions, icon
  overlay, props, SELinux rules); from a root manager it is the module, as before
- Checks ro.boot.hwname: installs on miatoll only (curtana, excalibur, gram, joyeuse)
- mod_device: a ROM that already has one keeps it (MIUI / HyperOS take their region from it); a ROM
  without one gets the phone's codename (ro.boot.hwname), instead of excalibur_global for every phone
- ro.miui.notch=1 on every ROM, MIUI / HyperOS included
- The camera JNI libs always go into /system_ext/lib64 and /product/lib64 too, over any copy the
  ROM has there, not only where it had one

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
