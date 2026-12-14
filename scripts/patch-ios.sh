#!/usr/bin/env bash
# Landscape-only, fullscreen game settings for the generated iOS project.
set -e
P=ios/App/App/Info.plist
PB=/usr/libexec/PlistBuddy
for key in UISupportedInterfaceOrientations "UISupportedInterfaceOrientations~ipad"; do
  $PB -c "Delete :$key" "$P" 2>/dev/null || true
  $PB -c "Add :$key array" "$P"
  $PB -c "Add :$key:0 string UIInterfaceOrientationLandscapeLeft" "$P"
  $PB -c "Add :$key:1 string UIInterfaceOrientationLandscapeRight" "$P"
done
$PB -c "Delete :UIRequiresFullScreen" "$P" 2>/dev/null || true
$PB -c "Add :UIRequiresFullScreen bool true" "$P"
$PB -c "Delete :UIStatusBarHidden" "$P" 2>/dev/null || true
$PB -c "Add :UIStatusBarHidden bool true" "$P"
echo "Patched $P"
# App icon (1024 square, no alpha)
cp icons/ios/AppIcon-512@2x.png ios/App/App/Assets.xcassets/AppIcon.appiconset/AppIcon-512@2x.png
echo "Icon copied"
# Branded splash
for f in ios/App/App/Assets.xcassets/Splash.imageset/*.png; do [ -f "$f" ] || continue; cp icons/splash/splash-square.png "$f"; done
echo "Splash copied"
