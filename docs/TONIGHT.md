# Run grokOS Tonight

**grokOS is a curated bare-metal Linux desktop.**
Base is Fedora Asahi Remix (Apple Silicon) or Fedora/Omarchy (x86). Overlays make it identify and feel like grokOS.

## What works tonight

| Hardware | Path | Guide |
|----------|------|-------|
| Old x86 / beige box | Fedora or Omarchy | [OMARCHY.md](hardware/OMARCHY.md) |
| Intel MacBook | Fedora or Omarchy | [OMARCHY.md](hardware/OMARCHY.md) |
| M1 / M2 | **Fedora Asahi Remix** | [FEDORA-ASAHI.md](hardware/FEDORA-ASAHI.md) |
| M3 / Neo (experimental) | Omarchy Mac / Aurora | [OMARCHY.md](hardware/OMARCHY.md) |

## Quick Start

### M1 / M2
```sh
curl https://alx.sh | sh
```
Finish the installer, reboot, then run the scripts below.

### x86 / Intel Mac
Download Fedora Workstation or Omarchy ISO, install, then run the scripts.

### After any install
```sh
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
sh scripts/first-boot.sh
sh scripts/apply-overlays.sh
```

- `first-boot.sh` — Flatpak + Flathub + Steam + dark defaults
- `apply-overlays.sh` — os-release, MOTD, fastfetch, theme notes

## After that

- Steam is ready (`flatpak run com.valvesoftware.Steam`)
- System identifies as grokOS
- Optional layers (macOS / Android / Windows) are documented if you want them later

Full matrix: [LCD.md](LCD.md)  
Theme: [THEME.md](THEME.md)  
Custom path: [CUSTOM-OS.md](CUSTOM-OS.md)

That is the mature path that gets a working, branded desktop on the widest set of machines **tonight**.
