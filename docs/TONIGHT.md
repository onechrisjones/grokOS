# Run grokOS Tonight

**grokOS is now a curated Linux desktop on top of Fedora Asahi Remix (Apple Silicon) or Fedora/Omarchy (x86).**

## What works tonight

| Hardware | Path | Guide |
|----------|------|-------|
| Old x86 / beige box | Fedora or Omarchy | [OMARCHY.md](hardware/OMARCHY.md) or Fedora Workstation ISO |
| Intel MacBook | Fedora or Omarchy | [OMARCHY.md](hardware/OMARCHY.md) |
| M1 / M2 | **Fedora Asahi Remix** | [FEDORA-ASAHI.md](hardware/FEDORA-ASAHI.md) |
| M3 / Neo (experimental) | Omarchy Mac / Aurora | [OMARCHY.md](hardware/OMARCHY.md) |

## Quick Start

### M1 / M2 (recommended Apple Silicon path)
1. On macOS open Terminal and run:
   ```sh
   curl https://alx.sh | sh
   ```
2. Follow the installer, reboot, finish setup.
3. Run the first-boot script (see below).

### x86 / Intel Mac
1. Download Fedora Workstation or Omarchy ISO.
2. Write to USB, boot, install.
3. Run the first-boot script.

### After any install
```sh
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
sh scripts/first-boot.sh
```

This enables Flatpak + Flathub and installs Steam.

## Full matrix
See [LCD.md](LCD.md) and the hardware guides under `docs/hardware/`.

That's the path that gets a working desktop on the widest set of machines **tonight**.
