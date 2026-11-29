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

# Make appctl available
if [ -f "$SCRIPT_DIR/appctl" ]; then
  mkdir -p "$HOME/.local/bin"
  cp "$SCRIPT_DIR/appctl" "$HOME/.local/bin/appctl"
  chmod +x "$HOME/.local/bin/appctl"
  echo "appctl installed to ~/.local/bin (add to PATH if needed)"
fi

# Minimal default apps
echo "Installing minimal defaults if missing..."
flatpak install -y --user flathub org.mozilla.firefox 2>/dev/null || true
flatpak install -y --user flathub org.kde.okular 2>/dev/null || true

# Solid black wallpaper
WALLPAPER="$HOME/.local/share/wallpapers/solid-black.png"
mkdir -p "$(dirname "$WALLPAPER")"
if command -v convert >/dev/null 2>&1; then
  convert -size 1920x1080 xc:black "$WALLPAPER" 2>/dev/null || true
elif command -v magick >/dev/null 2>&1; then
  magick -size 1920x1080 xc:black "$WALLPAPER" 2>/dev/null || true
fi

if [ -f "$WALLPAPER" ] && command -v plasma-apply-wallpaperimage >/dev/null 2>&1; then
  plasma-apply-wallpaperimage "$WALLPAPER" 2>/dev/null || true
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
echo "App manager: appctl search <term>  |  appctl ui"
echo "Steam: flatpak run com.valvesoftware.Steam"
