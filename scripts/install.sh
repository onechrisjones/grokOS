#!/usr/bin/env bash
# grokOS top-level installer
# Normie-friendly one-script path.
# Works on:
#   - Native Apple Silicon (Fedora Asahi Remix / Omarchy)
#   - x86 bare metal or VM (Omarchy preferred)
#   - Parallels / VMware / other VMs

set -euo pipefail

GROKOS_BIN="${HOME}/.local/bin"
GROKOS_CONFIG="${HOME}/.config/grokos"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "${GROKOS_BIN}" "${GROKOS_CONFIG}" "${HOME}/.local/share/applications"

clear || true
echo "=========================================="
echo "  grokOS"
echo "  Chatbot-first Linux. Solid dark. No branding."
echo "=========================================="
echo

# --- Environment detection ---
RAM_GB=$(awk '/MemTotal/ {printf "%.0f", $2/1024/1024}' /proc/meminfo 2>/dev/null || echo 4)
ARCH=$(uname -m)
VIRT=$(systemd-detect-virt 2>/dev/null || echo "none")
IS_VM=0
IS_APPLE_SILICON=0

if [[ "$VIRT" != "none" && "$VIRT" != "unknown" ]]; then
  IS_VM=1
fi

if [[ "$ARCH" == "aarch64" ]] && (grep -qi apple /proc/cpuinfo 2>/dev/null || [[ -d /sys/firmware/devicetree ]] || command -v mlx-omarchy-info >/dev/null 2>&1); then
  IS_APPLE_SILICON=1
fi

echo "Detected:"
echo "  Arch:     $ARCH"
echo "  RAM:      ~${RAM_GB} GB"
if [[ $IS_APPLE_SILICON -eq 1 ]]; then
  echo "  Hardware: Apple Silicon (native preferred)"
elif [[ $IS_VM -eq 1 ]]; then
  echo "  Hardware: Virtual machine ($VIRT)"
else
  echo "  Hardware: x86 bare metal or other"
fi
echo

# --- Guided path ---
echo "Choose your path:"
echo "  1) I already have Linux running (Asahi, Omarchy, or any Wayland desktop)"
echo "  2) I need help installing the base OS first"
echo "  3) Just install the grokOS layer now (theme + appctl + agent)"
read -r -p "Choice [1/2/3]: " PATH_CHOICE
PATH_CHOICE=${PATH_CHOICE:-3}

if [[ "$PATH_CHOICE" == "2" ]]; then
  echo
  echo "=== Base OS install guidance ==="
  if [[ $IS_APPLE_SILICON -eq 1 ]]; then
    echo "Native Apple Silicon (MacBook / iMac / Studio):"
    echo "  From macOS Terminal run:"
    echo "    curl https://alx.sh | sh"
    echo "  This installs Fedora Asahi Remix (KDE Plasma, Wayland-only)."
    echo "  After reboot into Linux, re-run this script."
    echo "  Docs: https://asahilinux.org"
  elif [[ $IS_VM -eq 1 ]]; then
    echo "Virtual machine ($VIRT):"
    echo "  Recommended: Install Omarchy (Arch + Hyprland) inside the VM."
    echo "  Download ISO: https://omarchy.org"
    echo "  Or on a fresh Arch VM:"
    echo "    wget -qO- https://omarchy.org/install | bash"
    echo "  Note: Local AI will be slower in a VM. Cloud agent works fine."
  else
    echo "x86 bare metal:"
    echo "  Recommended: Omarchy (Arch + Hyprland)"
    echo "  Download ISO: https://omarchy.org"
    echo "  Or on fresh Arch:"
    echo "    wget -qO- https://omarchy.org/install | bash"
  fi
  echo
  echo "After the base OS is running and you are in a Wayland desktop, re-run:"
  echo "  bash scripts/install.sh"
  exit 0
fi

echo
echo "Installing grokOS layer..."
echo

# --- Theme ---
echo "[1/4] Theme (solid dark, no branding)"
mkdir -p "${HOME}/.config/hypr" "${HOME}/.config/grokos/theme"
if [[ ! -f "${HOME}/.config/hypr/grokos-theme.conf" ]]; then
  cat > "${HOME}/.config/hypr/grokos-theme.conf" << 'EOF'
# grokOS theme overlay
# Solid dark, high contrast, no branding
general {
    gaps_in = 4
    gaps_out = 8
    border_size = 1
    col.active_border = rgba(00ff88ee)
    col.inactive_border = rgba(333333aa)
}
decoration {
    rounding = 0
    blur { enabled = false }
}
misc {
    background_color = rgb(000000)
}
EOF
  echo "[+] Theme snippet written to ~/.config/hypr/grokos-theme.conf"
  echo "    Add this line to your hyprland.conf if not present:"
  echo "    source = ~/.config/hypr/grokos-theme.conf"
fi

# --- appctl ---
echo
echo "[2/4] appctl (Flatpak app manager)"
if [[ -f "${SCRIPT_DIR}/../bin/appctl" ]]; then
  cp "${SCRIPT_DIR}/../bin/appctl" "${GROKOS_BIN}/appctl"
else
  cat > "${GROKOS_BIN}/appctl" << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
cmd="${1:-}"
shift || true
case "$cmd" in
  search)   flatpak search "$@" ;;
  install)  flatpak install -y flathub "$@" ;;
  remove|uninstall) flatpak uninstall -y "$@" ;;
  list)     flatpak list "$@" ;;
  update)   flatpak update -y "$@" ;;
  info)     flatpak info "$@" ;;
  run)      flatpak run "$@" ;;
  *) echo "Usage: appctl {search|install|remove|list|update|info|run} [args]"; exit 1 ;;
esac
EOF
fi
chmod +x "${GROKOS_BIN}/appctl"
echo "[+] appctl → ~/.local/bin/appctl"

# --- System Agent tools ---
echo
echo "[+] Installing sysagent and grokchat"
if [[ -f "${SCRIPT_DIR}/../bin/sysagent" ]]; then
  cp "${SCRIPT_DIR}/../bin/sysagent" "${GROKOS_BIN}/sysagent"
  chmod +x "${GROKOS_BIN}/sysagent"
  echo "[+] sysagent → ~/.local/bin/sysagent"
fi
if [[ -f "${SCRIPT_DIR}/../bin/grokchat" ]]; then
  cp "${SCRIPT_DIR}/../bin/grokchat" "${GROKOS_BIN}/grokchat"
  chmod +x "${GROKOS_BIN}/grokchat"
  echo "[+] grokchat → ~/.local/bin/grokchat"
fi

# --- System Agent ---
echo
echo "[3/4] System Agent (local LLM first, free cloud fallback, Grok Bot option)"
if [[ -f "${SCRIPT_DIR}/install-system-agent.sh" ]]; then
  bash "${SCRIPT_DIR}/install-system-agent.sh"
else
  echo "[!] install-system-agent.sh missing — run it manually later"
fi

# --- Optional voice ---
echo
echo "[4/4] Optional"
read -r -p "Install offline voice bot? [y/N]: " VOICE
if [[ "${VOICE,,}" == "y" && -f "${SCRIPT_DIR}/install-voice-bot.sh" ]]; then
  bash "${SCRIPT_DIR}/install-voice-bot.sh" || true
fi

# --- Done ---
echo
echo "=========================================="
echo "  grokOS layer ready"
echo "=========================================="
echo
echo "Start the agent:"
echo "  sysagent"
echo "  grok-agent launch"
echo
echo "Or use the desktop entry: System Agent"
echo
echo "App management:"
echo "  appctl search firefox"
echo "  # or just ask the agent"
echo
if [[ $IS_VM -eq 1 ]]; then
  echo "Note: Running in a VM ($VIRT)."
  echo "Local models will be slower. Free cloud or Grok Bot is recommended."
fi
echo
echo "The System Agent is a primary way to operate the machine."
echo "Docs: docs/INSTALL.md  docs/SYSTEM-AGENT.md  docs/SYSTEM-CONTROLS.md"
