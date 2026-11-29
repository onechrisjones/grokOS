# Simple Install Path

Goal: as close to click-through as the hardware allows. Solid dark desktop. Minimal branding. Caveats listed.

## 1. Pick your machine

| Machine | Installer | Caveats |
|---------|-----------|---------|
| M1 / M2 | `curl https://alx.sh \| sh` on macOS | Needs internet. Dual-boot with macOS is normal. Wi-Fi usually works. |
| x86 / Intel Mac | Fedora Workstation or Omarchy ISO to USB | Intel Macs may need specific boot options. Old beige boxes are fine. |
| M3 / Neo | Omarchy Mac / Aurora | Experimental. Expect missing features (GPU, Wi-Fi, etc.). |

## 2. Install the base

Follow the installer. Reboot into the new system.

## 3. One command after login

```sh
curl -fsSL https://raw.githubusercontent.com/onechrisjones/grokOS/main/scripts/install.sh | sh
```

Or clone and run:
```sh
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
sh scripts/install.sh
```

This runs first-boot + overlays and sets dark defaults.

## 4. What you get

- Flatpak + Flathub
- Steam
- Dark mode preference
- Solid dark wallpaper direction (set manually if the script cannot)
- System still identifies as the base distro unless you apply the optional os-release override

## Caveats (almost everything)

- **No single ISO yet** — you install the base first, then the script.
- **Apple Silicon** requires the Asahi or Aurora installer. There is no pure click-through from a USB on all models.
- **Neo / M4 / M5** is experimental. Do not expect a full desktop.
- **Intel Macs** can have backlight, keyboard, or Wi-Fi quirks depending on year.
- **Steam** on Apple Silicon uses FEX/Proton translation. Some games work, some do not.
- **Optional store layers** (macOS/Android/Windows) are extra VMs or containers, not part of the main install.
- **Wallpaper** — pure black is recommended. Script sets dark theme; set the solid black image yourself if needed.
- **No branding forced** — overlays that rename the OS are optional.

## After install

Open Steam. Set a solid black wallpaper in your desktop settings. Done.

See [TONIGHT.md](TONIGHT.md) for the older detailed path and [LCD.md](LCD.md) for the full matrix.
