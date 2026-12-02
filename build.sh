#!/bin/sh
# Zip module/ into out/<id>-<version>.zip. MiuiCamera.apk is not in git (over 100 MB):
# take it from the latest release zip and put it in module/system/priv-app/MiuiCamera/.
set -e
cd "$(dirname "$0")"
apk=module/system/priv-app/MiuiCamera/MiuiCamera.apk
[ -f "$apk" ] || { echo "missing $apk (get it from the latest release zip)"; exit 1; }
id=$(sed -n 's/^id=//p' module/module.prop)
ver=$(sed -n 's/^version=//p' module/module.prop)
mkdir -p out
rm -f "out/$id-$ver.zip"
(cd module && zip -q -r -0 "../out/$id-$ver.zip" .)
echo "out/$id-$ver.zip"
md5sum "out/$id-$ver.zip"
