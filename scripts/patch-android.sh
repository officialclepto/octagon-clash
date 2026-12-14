#!/usr/bin/env bash
# Landscape-only, fullscreen game settings for the generated Android project.
set -e
M=android/app/src/main/AndroidManifest.xml
grep -q 'screenOrientation' "$M" || sed -i 's#android:name=".MainActivity"#android:name=".MainActivity"\n            android:screenOrientation="sensorLandscape"#' "$M"
echo "Patched $M"
# App icons (square launcher, round launcher, adaptive foreground on near-black)
R=android/app/src/main/res
for d in icons/android/mipmap-*; do cp "$d"/*.png "$R/$(basename $d)/"; done
mkdir -p $R/values
cat > $R/values/ic_launcher_background.xml <<'X'
<?xml version="1.0" encoding="utf-8"?>
<resources><color name="ic_launcher_background">#05070C</color></resources>
X
echo "Icons copied"
# Branded splash (replaces Capacitor's default splash everywhere it appears)
find $R -name 'splash.png' | while read f; do case "$f" in *port*) cp icons/splash/splash-port.png "$f";; *) cp icons/splash/splash-land.png "$f";; esac; done
echo "Splash copied"
