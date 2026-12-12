#!/usr/bin/env bash
# Landscape-only, fullscreen game settings for the generated Android project.
set -e
M=android/app/src/main/AndroidManifest.xml
grep -q 'screenOrientation' "$M" || sed -i 's#android:name=".MainActivity"#android:name=".MainActivity"\n            android:screenOrientation="sensorLandscape"#' "$M"
echo "Patched $M"
