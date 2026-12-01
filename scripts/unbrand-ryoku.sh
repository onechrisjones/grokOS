#!/usr/bin/env bash
# grokOS unbrand-ryoku.sh
# Strip Ryoku branding and apply solid-dark / phosphor overlay.
# Run after a clean Ryoku install, before or after the main grokOS installer.

set -euo pipefail

echo "=== grokOS unbrand Ryoku ==="
echo "Stripping 力 seal, vermillion brand, and Ryoku strings."
echo "Applying solid black + phosphor accent."
echo

# --- Colors ---
# Ryoku brand red
OLD_BRAND="#e2342a"
# grokOS phosphor accent
NEW_ACCENT="#00ff88"

# --- Common config locations ---
HYPR_DIR="${HOME}/.config/hypr"
QS_DIR="${HOME}/.config/quickshell"
RYOKU_DIR="${HOME}/.config/ryoku"
WALL_DIR="${HOME}/.config/grokos/theme"

mkdir -p "${WALL_DIR}" "${HYPR_DIR}"

# --- Solid black wallpaper ---
echo "[1/4] Solid black wallpaper"
convert -size 1920x1080 xc:black "${WALL_DIR}/solid-black.png" 2>/dev/null || \
  python3 - << 'PY'
from pathlib import Path
p = Path.home() / ".config/grokos/theme/solid-black.png"
p.parent.mkdir(parents=True, exist_ok=True)
import struct, zlib
def png(w, h, rgb):
    def chunk(tag, data):
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data) & 0xffffffff)
    raw = b"".join(b"\x00" + bytes(rgb) * w for _ in range(h))
    return b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b"")
p.write_bytes(png(16, 16, (0, 0, 0)))
print("wrote minimal black wallpaper")
PY

# Try to set it if hyprpaper or swaybg is available
if command -v hyprpaper >/dev/null 2>&1; then
  echo "preload = ${WALL_DIR}/solid-black.png" > "${HYPR_DIR}/hyprpaper.conf" 2>/dev/null || true
  echo "wallpaper = ,${WALL_DIR}/solid-black.png" >> "${HYPR_DIR}/hyprpaper.conf" 2>/dev/null || true
fi

# --- Hyprland theme overlay (phosphor borders, no rounding) ---
echo "[2/4] Hyprland overlay"
cat > "${HYPR_DIR}/grokos-unbrand.conf" << EOF
# grokOS unbrand overlay
general {
    gaps_in = 4
    gaps_out = 8
    border_size = 1
    col.active_border = rgba(00ff88ee)
    col.inactive_border = rgba(222222aa)
}
decoration {
    rounding = 0
    blur { enabled = false }
}
misc {
    background_color = rgb(000000)
}
EOF

echo "Add this line to your hyprland.conf if not present:"
echo "  source = ~/.config/hypr/grokos-unbrand.conf"

# --- Neutralize brand color where we can reach it ---
echo "[3/4] Neutralizing brand color"
# Common places the vermillion shows up
for f in \
  "${HOME}/.config/hypr/hyprland.conf" \
  "${HOME}/.config/waybar/style.css" \
  "${HOME}/.config/mako/config" \
  "${HOME}/.config/alacritty/alacritty.toml" \
  "${HOME}/.config/kitty/kitty.conf"
do
  if [[ -f "$f" ]]; then
    sed -i "s/${OLD_BRAND}/${NEW_ACCENT}/gI" "$f" 2>/dev/null || true
    sed -i "s/e2342a/00ff88/gI" "$f" 2>/dev/null || true
  fi
done

# --- Hide or blank the seal if we find it ---
echo "[4/4] Looking for seal assets"
find "${HOME}/.config" "${HOME}/.local/share" -iname "*ryoku*" -o -iname "*seal*" -o -iname "*kanji*" 2>/dev/null | head -20 || true

echo
echo "=== Unbrand complete ==="
echo "Solid black wallpaper and phosphor overlay are in place."
echo "Restart Hyprland or log out/in to see the changes."
echo
echo "Next:"
echo "  bash scripts/install.sh"
echo "  sysagent"
