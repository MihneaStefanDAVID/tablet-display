#!/bin/bash
# Compiles the AppleScript into a double-clickable macOS app.
set -euo pipefail
cd "$(dirname "$0")"
APP="dist/Tablet Display.app"
rm -rf "$APP"
mkdir -p dist
osacompile -o "$APP" "Tablet Display.applescript"
cp icon.icns "$APP/Contents/Resources/applet.icns"
# Newer macOS versions prefer the generic icon in Assets.car; drop it so ours is used.
rm -f "$APP/Contents/Resources/Assets.car"
plutil -remove CFBundleIconName "$APP/Contents/Info.plist" >/dev/null 2>&1 || true
codesign --force --sign - "$APP"
echo "Built $APP"
