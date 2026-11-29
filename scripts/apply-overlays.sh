#!/bin/sh
# grokOS overlay applicator
# Applies branding so the system identifies and feels like grokOS.
# Run as normal user. Some steps need sudo.

set -e

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OVERLAYS="$REPO_ROOT/overlays"

echo "=== Applying grokOS overlays ==="

# os-release (system identity)
if [ -f "$OVERLAYS/os-release" ]; then
  echo "Installing os-release override..."
  sudo cp "$OVERLAYS/os-release" /etc/os-release.grokos
  echo "  (manual: sudo cp /etc/os-release.grokos /etc/os-release if you want full override)"
fi

# MOTD
if [ -f "$OVERLAYS/motd" ]; then
  echo "Installing MOTD..."
  sudo cp "$OVERLAYS/motd" /etc/motd
fi

# fastfetch
if [ -f "$OVERLAYS/fastfetch.jsonc" ]; then
  echo "Installing fastfetch config..."
  mkdir -p "$HOME/.config/fastfetch"
  cp "$OVERLAYS/fastfetch.jsonc" "$HOME/.config/fastfetch/config.jsonc"
fi

# Hyprland snippet (Omarchy)
if [ -f "$OVERLAYS/hyprland/grokOS.conf" ]; then
  echo "Hyprland snippet available at:"
  echo "  $OVERLAYS/hyprland/grokOS.conf"
  echo "  Source it from your hyprland config or copy relevant lines."
fi

# KDE color scheme note
if [ -f "$OVERLAYS/kde-dark-phosphor.conf" ]; then
  echo "KDE color scheme available:"
  echo "  $OVERLAYS/kde-dark-phosphor.conf"
  echo "  Import via System Settings → Colors, or place in ~/.local/share/color-schemes/"
fi

echo ""
echo "=== Overlays applied ==="
echo "System will identify more like grokOS."
echo "Re-login or open a new terminal to see MOTD / fastfetch changes."
