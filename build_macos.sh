#!/usr/bin/env bash
# Build a macOS .app (and .dmg) for Space Invaders with PyInstaller.
# Requires: Python >= 3.11, git. Run from the repository root: ./build_macos.sh
set -euo pipefail
cd "$(dirname "$0")"

PYTHON="${PYTHON:-python3}"
VENV=".venv"
# Release version shown in the macOS About dialog; bump together with the release tag.
VERSION="${VERSION:-1.0.5}"

if [ ! -x "$VENV/bin/python" ]; then
  "$PYTHON" -m venv "$VENV"
fi
"$VENV/bin/pip" install --upgrade pip
"$VENV/bin/pip" install -r requirements.txt pyinstaller

# --- App icon (.icns) from images/logo.png ---------------------------------
ICONSET="icons/SpaceInvaders.iconset"
mkdir -p "$ICONSET"
TMP_SQUARE="$(mktemp -t logo_square).png"
sips --padToHeightWidth 1024 1024 images/logo.png --out "$TMP_SQUARE" >/dev/null
for sz in 16 32 128 256 512 1024; do
  sips -z "$sz" "$sz" "$TMP_SQUARE" --out "$ICONSET/icon_${sz}x${sz}.png" >/dev/null
done
for sz in 16 32 64 128 256; do
  dbl=$((sz * 2))
  sips -z "$dbl" "$dbl" "$TMP_SQUARE" --out "$ICONSET/icon_${sz}x${sz}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o icons/SpaceInvaders.icns

# --- Freeze into a .app -----------------------------------------------------
# --onedir + --windowed produces dist/SpaceInvaders.app; images/icon.png is
# loaded via _resource_path(), so bundle it under images/.
rm -rf build/SpaceInvaders dist/SpaceInvaders dist/SpaceInvaders.app
"$VENV/bin/pyinstaller" \
  --noconfirm --clean \
  --onedir --windowed \
  --name SpaceInvaders \
  --icon icons/SpaceInvaders.icns \
  --osx-bundle-identifier com.github.martianmr.spaceinvaders \
  --add-data "images/icon.png:images" \
  invaders.py

# PyInstaller defaults CFBundleShortVersionString to 0.0.0 (shown in About);
# set it (and CFBundleVersion) to the release version before signing.
PLIST="dist/SpaceInvaders.app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString $VERSION" "$PLIST" 2>/dev/null \
  || /usr/libexec/PlistBuddy -c "Add :CFBundleShortVersionString string $VERSION" "$PLIST"
/usr/libexec/PlistBuddy -c "Set :CFBundleVersion $VERSION" "$PLIST" 2>/dev/null \
  || /usr/libexec/PlistBuddy -c "Add :CFBundleVersion string $VERSION" "$PLIST"

# Ad-hoc sign so the locally built app launches without a developer ID.
codesign --force --deep --sign - dist/SpaceInvaders.app

# --- DMG ---------------------------------------------------------------------
DMG="dist/SpaceInvaders.dmg"
rm -f "$DMG"
STAGE="$(mktemp -d)"
cp -R dist/SpaceInvaders.app "$STAGE/"
ln -s /Applications "$STAGE/Applications"
hdiutil create -volname "Space Invaders" -srcfolder "$STAGE" -ov -format UDZO "$DMG"
rm -rf "$STAGE"

echo
echo "Built: dist/SpaceInvaders.app"
echo "Built: $DMG"
echo "Launch with: open dist/SpaceInvaders.app"
