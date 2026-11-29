#!/bin/sh
# grokOS simple install
# Runs first-boot then overlays. Minimal branding. Dark defaults.
# Run as normal user.

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== grokOS install ==="

if [ -f "$SCRIPT_DIR/first-boot.sh" ]; then
  sh "$SCRIPT_DIR/first-boot.sh"
else
  echo "first-boot.sh not found. Clone the repo or run from the scripts directory."
  exit 1
fi

if [ -f "$SCRIPT_DIR/apply-overlays.sh" ]; then
  sh "$SCRIPT_DIR/apply-overlays.sh"
fi

echo ""
echo "=== Install complete ==="
echo "Dark theme preference applied where possible."
echo "Set a solid black wallpaper in your desktop settings for the clean look."
echo "Steam: flatpak run com.valvesoftware.Steam"
