#!/bin/bash
# Falcon IDE 1-Click Installer & Gatekeeper Fix for macOS
# Author: Harshil Zore

echo "=========================================================="
echo "          🦅 FALCON IDE ONE-CLICK INSTALLER 🦅            "
echo "=========================================================="
echo ""

APP_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="/Applications/Falcon IDE.app"
FOUND_SRC=""

if [ -d "$APP_DIR/Falcon IDE.app" ]; then
    FOUND_SRC="$APP_DIR/Falcon IDE.app"
elif [ -d "$APP_DIR/mac-arm64/Falcon IDE.app" ]; then
    FOUND_SRC="$APP_DIR/mac-arm64/Falcon IDE.app"
else
    for vol in /Volumes/Falcon*; do
        if [ -d "$vol/Falcon IDE.app" ]; then
            FOUND_SRC="$vol/Falcon IDE.app"
            break
        fi
    done
fi

if [ -n "$FOUND_SRC" ]; then
    echo "1. Installing Falcon IDE from '$FOUND_SRC' to /Applications..."
    rm -rf "$TARGET"
    cp -R "$FOUND_SRC" "$TARGET"
fi

if [ -d "$TARGET" ]; then
    echo "2. Removing macOS Gatekeeper quarantine..."
    xattr -cr "$TARGET" 2>/dev/null
    echo "3. Launching Falcon IDE..."
    open -a "$TARGET"
    echo ""
    echo "✅ Falcon IDE installed and launched successfully!"
    echo "You can now open Falcon IDE anytime from Applications or Launchpad."
else
    echo "⚠️  Falcon IDE.app was not found in /Applications or a mounted .dmg."
    echo "Please double-click your Falcon IDE .dmg file, drag Falcon IDE into Applications, and run this script again."
fi
