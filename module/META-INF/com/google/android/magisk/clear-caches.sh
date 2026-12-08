# Sourced by post-fs-data.sh and uninstall.sh: forget the cached camera package,
# its odex and the launchers' icon cache, so the next boot reads the APK again.
rm -rf /data/system/package_cache/*
rm -f /data/dalvik-cache/arm64/*@MiuiCamera@* /data/dalvik-cache/arm64/*@MiuiExtraPhoto@*
for db in /data/user_de/0/*/databases/app_icons.db; do rm -f "$db" "$db"-*; done
