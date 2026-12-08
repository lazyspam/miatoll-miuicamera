#!/bin/sh
# Zip module/ into out/<id>-<version>.zip: a Dynamic Installer zip that installs from a root
# manager (as a module) and from recovery (into the ROM's partitions).
# MiuiCamera.apk is not in git (over 100 MB): take it from the latest release zip.
set -e
cd "$(dirname "$0")"
M=module/META-INF/com/google/android/magisk
apk=$M/camera/MiuiCamera.apk
[ -f "$apk" ] || { echo "missing $apk (get it from the latest release zip)"; exit 1; }
# root managers read module.prop from the zip root, Dynamic Installer from the magisk folder
cmp -s module/module.prop "$M/module.prop" || { echo "module/module.prop and $M/module.prop differ"; exit 1; }
id=$(sed -n 's/^id=//p' module/module.prop)
ver=$(sed -n 's/^version=//p' module/module.prop)
mkdir -p out
rm -f "out/$id-$ver.zip"
(cd module && zip -q -r -0 "../out/$id-$ver.zip" .)
echo "out/$id-$ver.zip"
md5sum "out/$id-$ver.zip"
