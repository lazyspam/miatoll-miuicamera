#!/system/bin/sh
# Once after install or update: drop caches that still describe the old camera,
# then let service.sh clear the camera's data.
MODDIR=${0%/*}
[ -f "$MODDIR/.fresh" ] || exit 0
. "$MODDIR/clear-caches.sh"
rm -f "$MODDIR/.fresh"
touch "$MODDIR/.clear_camera_data"
