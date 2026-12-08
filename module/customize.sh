# Installer hook (Magisk / KernelSU / APatch).
# The camera replaces com.android.camera where the ROM keeps it (MIUI: /system, HyperOS:
# /product, AOSP ROMs: /system or nowhere), so it never ends up next to the ROM's camera.

# a ROM path -> the same path inside the module
in_module() {
  case "$1" in
    /product/*|/system_ext/*) echo "$MODPATH/system$1" ;;
    *) echo "$MODPATH$1" ;;
  esac
}

# the ROM's camera folders: the one Android runs, plus any other MiuiCamera folder
dirs=""
cam=$(pm path com.android.camera 2>/dev/null | sed -n 's/^package://p' | head -n 1)
case "$cam" in /system/*|/product/*|/system_ext/*) dirs="${cam%/*}" ;; esac
for d in /system/priv-app/MiuiCamera /product/priv-app/MiuiCamera /system_ext/priv-app/MiuiCamera \
         /system/app/MiuiCamera /product/app/MiuiCamera; do
  [ -d "$d" ] || continue
  case " $dirs " in *" $d "*) ;; *) dirs="$dirs $d" ;; esac
done
dirs=$(echo $dirs)
[ -n "$dirs" ] || dirs=/system/priv-app/MiuiCamera   # no camera in the ROM
main=${dirs%% *}
ui_print "- camera: $main"

for d in $dirs; do
  mkdir -p "$(in_module "$d")"
  touch "$(in_module "$d")/.replace"
done
mv "$MODPATH/camera/MiuiCamera.apk" "$(in_module "$main")/MiuiCamera.apk"
rmdir "$MODPATH/camera"

# The camera finds its JNI libs, and the libgui shim they need, in its own lib folder before the
# system lib folders: copies here win over a missing, older or wrongly labeled one in the ROM
# (an unlabeled /system/lib64/libgui_shim_miuicamera.so made SELinux refuse it: camera crash)
applib="$(in_module "$main")/lib/arm64"
mkdir -p "$applib"
cp -f "$MODPATH"/system/lib64/*.so "$applib/"

# Android reads a priv-app's permission allowlist only from the app's own partition
part=${main#/}; part=${part%%/*}
if [ "$part" != system ]; then
  mkdir -p "$MODPATH/system/$part/etc/permissions"
  mv "$MODPATH/system/etc/permissions/privapp-permissions-miuicamera.xml" "$MODPATH/system/$part/etc/permissions/"
fi

# MIUI / HyperOS keep their own copies of the camera JNI libs; ours replace each one
for lib in /system_ext/lib64 /product/lib64; do
  for so in libcamera_algoup_jni.xiaomi.so libcamera_mianode_jni.xiaomi.so libcamera_jpegutil_jni.xiaomi.so; do
    [ -f "$lib/$so" ] || continue
    ui_print "- libs: $lib"
    mkdir -p "$(in_module "$lib")"
    cp -f "$MODPATH"/system/lib64/*.so "$(in_module "$lib")/"
    break
  done
done

# The camera picks its device setup and UI from mod_device and miui.notch: AOSP ROMs always get
# ours. MIUI / HyperOS (miui-framework.jar in /system or /system_ext) keep their own region.
if [ -f /system/framework/miui-framework.jar ] || [ -f /system_ext/framework/miui-framework.jar ]; then
  ui_print "- MIUI / HyperOS: keeping the ROM's mod_device and notch"
  sed -i '/^ro\.product\.mod_device=/d; /^ro\.miui\.notch=/d' "$MODPATH/system.prop"
fi

# /product and /system_ext are their own partitions on miatoll; the module keeps them under system/
# SELinux labels as a ROM has them: mounted module files keep their own, and an app may only
# load libraries labeled system_lib_file (or system_file)
set_perm_recursive "$MODPATH/system" 0 0 0755 0644 u:object_r:system_file:s0
find "$MODPATH/system" -type f -name '*.so' | while read -r so; do
  set_perm "$so" 0 0 0644 u:object_r:system_lib_file:s0
done

for p in product system_ext; do
  [ -d "$MODPATH/system/$p" ] && ln -sfn "./system/$p" "$MODPATH/$p"
done
