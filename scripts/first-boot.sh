#!/bin/sh
# grokOS first-boot LCD script
# Works on Fedora and Omarchy (Arch-based).
# Enables Flatpak + Flathub, installs Steam, and applies basic defaults.
# Run as your normal user (not root). Some steps will prompt for sudo.

set -e

echo "=== grokOS first-boot ==="

# Detect distro
if [ -f /etc/fedora-release ]; then
  DISTRO=fedora
elif [ -f /etc/arch-release ] || [ -f /etc/omarchy-release ] || command -v pacman >/dev/null 2>&1; then
  DISTRO=arch
else
  echo "Unknown distro. This script supports Fedora and Omarchy/Arch."
  exit 1
fi

echo "Detected: $DISTRO"

# Install Flatpak if missing
if ! command -v flatpak >/dev/null 2>&1; then
  echo "Installing Flatpak..."
  if [ "$DISTRO" = fedora ]; then
    sudo dnf install -y flatpak
  else
    sudo pacman -S --noconfirm flatpak
  fi
fi

# Add Flathub
echo "Adding Flathub..."
flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo || \
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Install Steam via Flatpak (common path)
echo "Installing Steam (Flatpak)..."
flatpak install -y --user flathub com.valvesoftware.Steam || \
  flatpak install -y flathub com.valvesoftware.Steam

# Basic theme / defaults (phosphor direction, non-destructive)
echo "Applying basic defaults..."

# Prefer dark mode where easy
if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface color-scheme prefer-dark 2>/dev/null || true
fi

# KDE (Fedora Asahi / Plasma) dark theme preference
if [ "$DISTRO" = fedora ] && command -v kwriteconfig5 >/dev/null 2>&1; then
  kwriteconfig5 --file kdeglobals --group KDE --key LookAndFeelPackage org.kde.breezedark.desktop 2>/dev/null || true
fi

# Simple note for Omarchy/Hyprland users
if [ "$DISTRO" = arch ]; then
  echo "On Omarchy: open Super+Space → Setup to tweak theme, or edit ~/.config/hypr/"
fi

echo ""
echo "=== Done ==="
echo "Launch Steam with: flatpak run com.valvesoftware.Steam"
echo "Or find it in your application menu."
echo ""
echo "Optional: On Omarchy you can also install the native Steam via Super+Space → Install → Gaming → Steam"
echo ""
echo "Theme: dark/phosphor direction applied where possible. Customize further in your desktop settings."
