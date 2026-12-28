# Module install (Magisk / KernelSU / APatch). Recovery runs ../updater-script.

hw=$(getprop ro.boot.hwname)
case "$hw" in
  curtana|excalibur|gram|joyeuse) ui_print "- device: $hw" ;;
  *) abort "! miatoll only (curtana, excalibur, gram, joyeuse), not '${hw:-unknown}'" ;;
esac

in_module() {
  case "$1" in
    /product/*|/system_ext/*) echo "$MODPATH/system$1" ;;
    *) echo "$MODPATH$1" ;;
  esac
}

# replace the ROM's camera where it is
dirs=""
cam=$(pm path com.android.camera 2>/dev/null | sed -n 's/^package://p' | head -n 1)
case "$cam" in /system/*|/product/*|/system_ext/*) dirs="${cam%/*}" ;; esac
for d in /system/priv-app/MiuiCamera /product/priv-app/MiuiCamera /system_ext/priv-app/MiuiCamera \
         /system/app/MiuiCamera /product/app/MiuiCamera; do
  [ -d "$d" ] || continue
  case " $dirs " in *" $d "*) ;; *) dirs="$dirs $d" ;; esac
done
dirs=$(echo $dirs)
[ -n "$dirs" ] || dirs=/system/priv-app/MiuiCamera
main=${dirs%% *}
ui_print "- camera: $main"

for d in $dirs; do
  mkdir -p "$(in_module "$d")"
  touch "$(in_module "$d")/.replace"
done
mv "$MODPATH/camera/MiuiCamera.apk" "$(in_module "$main")/MiuiCamera.apk"
rmdir "$MODPATH/camera"

# privapp permissions go on the app's partition
part=${main#/}; part=${part%%/*}
if [ "$part" != system ]; then
  mkdir -p "$MODPATH/system/$part/etc/permissions"
  mv "$MODPATH/system/etc/permissions/privapp-permissions-miuicamera.xml" "$MODPATH/system/$part/etc/permissions/"
fi

# HyperOS 4: its libgui breaks our algoup, so it keeps its own libs, with the frame layout fix
case "$(md5sum /system_ext/lib64/libcamera_algoup_jni.xiaomi.so 2>/dev/null)" in
  bec36bdd5db4c0ca4760a281690ae083*|658285f7fb8f66a29f3f72124dd1f9fb*)
    ui_print "- camera libs: HyperOS 4"
    mkdir -p "$MODPATH/system/system_ext/lib64"
    mv "$MODPATH/hyperos4/libcamera_algoup_jni.xiaomi.so" "$MODPATH/system/system_ext/lib64/"
    rm -f "$MODPATH/system/lib64/libcamera_algoup_jni.xiaomi.so" "$MODPATH/system/lib64/libcamera_mianode_jni.xiaomi.so"
    ;;
esac
rm -rf "$MODPATH/hyperos4"

# outside /system the camera only reaches public libs: add ours to the ROM's list
if [ "$part" != system ]; then
  list=$MODPATH/system/etc/public.libraries-xiaomi.txt
  { cat /system/etc/public.libraries-xiaomi.txt 2>/dev/null; echo; } | grep . > "$list"
  for so in algoup jpegutil mianode; do
    grep -qx "libcamera_${so}_jni.xiaomi.so" "$list" || echo "libcamera_${so}_jni.xiaomi.so" >> "$list"
  done
fi

# mod_device: keep the ROM's, else the codename
mod=$(getprop ro.product.mod_device)
[ -n "$mod" ] && grep -qx "ro.product.mod_device=$mod" /data/adb/modules/miuicamera_miatoll/system.prop 2>/dev/null && mod=
if [ -n "$mod" ]; then
  ui_print "- mod_device: $mod (ROM)"
else
  echo "ro.product.mod_device=$hw" >> "$MODPATH/system.prop"
  ui_print "- mod_device: $hw"
fi

chcon -R u:object_r:system_file:s0 "$MODPATH/system"
chcon u:object_r:system_lib_file:s0 "$MODPATH"/system/lib64/*.so
[ -d "$MODPATH/system/system_ext/lib64" ] && chcon -R u:object_r:system_lib_file:s0 "$MODPATH/system/system_ext/lib64"

for p in product system_ext; do
  [ -d "$MODPATH/system/$p" ] && ln -sfn "./system/$p" "$MODPATH/$p"
done
