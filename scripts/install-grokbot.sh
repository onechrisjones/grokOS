#!/usr/bin/env bash
# grokOS install-grokbot.sh
# Seamless install of the official Grok Bot desktop app on Linux.
# User with an existing Grok / X / Cursor account just signs in once in the browser.

set -euo pipefail

echo "=== grokOS — Official Grok Bot installer ==="
echo "For users who already have a Grok, X, or Cursor account that includes Grok Bot."
echo

ARCH=$(uname -m)
case "$ARCH" in
  x86_64)  ARCH_LABEL="x64" ;;
  aarch64) ARCH_LABEL="arm64" ;;
  *) echo "[!] Unsupported architecture: $ARCH"; exit 1 ;;
esac

if command -v apt >/dev/null 2>&1; then
  FORMAT="deb"
elif command -v dnf >/dev/null 2>&1 || command -v yum >/dev/null 2>&1; then
  FORMAT="rpm"
else
  FORMAT="AppImage"
fi

echo "[i] Detected: $ARCH_LABEL, preferred format: $FORMAT"
echo "[i] Opening official download page..."
xdg-open "https://x.ai/bot" >/dev/null 2>&1 || true

echo
echo "Download the $FORMAT build for $ARCH_LABEL from the page that just opened."
echo
read -r -p "Path to the downloaded file (or press Enter to skip automatic install): " PKG

if [[ -n "${PKG}" && -f "${PKG}" ]]; then
  case "$FORMAT" in
    deb)  sudo apt install -y "./${PKG}" || sudo dpkg -i "./${PKG}" || true ;;
    rpm)  sudo dnf install -y "./${PKG}" || sudo rpm -i "./${PKG}" || true ;;
    AppImage)
      chmod +x "${PKG}"
      mkdir -p "${HOME}/.local/bin"
      cp "${PKG}" "${HOME}/.local/bin/grok-bot"
      echo "[+] AppImage installed to ~/.local/bin/grok-bot"
      ;;
  esac
  echo "[+] Package installed."
else
  echo "[i] Manual path. After downloading:"
  echo "    .deb  → sudo apt install ./Grok_Bot_*.deb"
  echo "    .rpm  → sudo dnf install ./Grok_Bot_*.rpm"
  echo "    AppImage → chmod +x Grok_Bot_*.AppImage && ./Grok_Bot_*.AppImage"
fi

echo
echo "=== Sign-in (one time) ==="
echo "1. Launch Grok Bot (menu or 'grok-bot')"
echo "2. Click Sign in"
echo "3. Finish in the browser with your existing Grok / X / Cursor account"
echo "4. Return to the app — done."
echo
echo "No separate Grok Bot account is required."
echo "After sign-in, Grok Bot can be your primary agent interface on grokOS."
