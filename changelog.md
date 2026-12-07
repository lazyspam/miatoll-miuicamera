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
