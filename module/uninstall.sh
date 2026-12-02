#!/system/bin/sh
# Let the ROM's own camera come back cleanly on the next boot.
. "${0%/*}/clear-caches.sh"
pm clear com.android.camera >/dev/null 2>&1
