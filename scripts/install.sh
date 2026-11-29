#!/bin/sh
# grokOS simple install
# Minimal. Solid dark. No forced branding.
# Run as normal user.

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== install ==="

if [ -f "$SCRIPT_DIR/first-boot.sh" ]; then
  sh "$SCRIPT_DIR/first-boot.sh"
else
  echo "first-boot.sh not found."
  exit 1
fi

if [ -f "$SCRIPT_DIR/apply-overlays.sh" ]; then
  sh "$SCRIPT_DIR/apply-overlays.sh"
fi

# Minimal default apps (browser, terminal already present on most bases)
echo "Installing minimal defaults if missing..."
flatpak install -y --user flathub org.mozilla.firefox 2>/dev/null || true
flatpak install -y --user flathub org.kde.okular 2>/dev/null || true

# Solid black wallpaper (create a simple one if possible)
WALLPAPER="$HOME/.local/share/wallpapers/solid-black.png"
mkdir -p "$(dirname "$WALLPAPER")"
if command -v convert >/dev/null 2>&1; then
  convert -size 1920x1080 xc:black "$WALLPAPER" 2>/dev/null || true
elif command -v magick >/dev/null 2>&1; then
  magick -size 1920x1080 xc:black "$WALLPAPER" 2>/dev/null || true
fi

if [ -f "$WALLPAPER" ]; then
  echo "Solid black wallpaper created at $WALLPAPER"
  # KDE attempt
  if command -v plasma-apply-wallpaperimage >/dev/null 2>&1; then
    plasma-apply-wallpaperimage "$WALLPAPER" 2>/dev/null || true
  fi
fi

# Optional: ArtCraft launcher
echo ""
echo "Optional: Install ArtCraft Launcher? (y/N)"
read -r ARTCRAFT
if [ "$ARTCRAFT" = "y" ] || [ "$ARTCRAFT" = "Y" ]; then
  flatpak remote-add --user --if-not-exists artcraft-oci https://getartcraft.com/artcraft-oci.flatpakrepo || true
  flatpak install -y --user artcraft-oci ai.storyteller.artcraft-launcher || echo "See docs/ARTCRAFT.md"
fi

echo ""
echo "=== done ==="
echo "Solid dark. No branding forced."
echo "Set the black wallpaper in desktop settings if it did not apply automatically."
echo "Steam: flatpak run com.valvesoftware.Steam"
