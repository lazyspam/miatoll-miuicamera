#!/system/bin/sh
# Camera data from another build (e.g. the Leica port) crashes this one: clear it once.
MODDIR=${0%/*}
[ -f "$MODDIR/.clear_camera_data" ] || exit 0
until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 2; done
sleep 5
pm clear com.android.camera >/dev/null 2>&1
rm -f "$MODDIR/.clear_camera_data"
