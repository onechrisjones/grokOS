# grokOS Lowest Common Denominator (LCD)

The goal is the widest possible bare-metal desktop that still feels like one project.

## Hardware Matrix (November 2026)

| Machine | Recommended base | Install method | Desktop | Steam | Notes |
|---------|------------------|----------------|---------|-------|-------|
| Old x86 / beige box | Fedora Workstation or Omarchy | USB ISO | KDE / Hyprland | Yes | Mature |
| Intel MacBook (2011–2019) | Fedora or Omarchy | USB ISO | KDE / Hyprland | Yes | Bootloader + backlight quirks |
| 2013 Mac Pro (trashcan) | Fedora or Omarchy | USB ISO | KDE / Hyprland | Yes | Dual GPU notes exist |
| M1 / M2 | **Fedora Asahi Remix** | `curl https://alx.sh \| sh` | KDE Plasma | Yes (via FEX/Proton) | Daily driver |
| M3 | Fedora Asahi or Omarchy/Aurora | Asahi or Omarchy installer | KDE / Hyprland | Partial | GPU limited |
| M4 / M5 / MacBook Neo | Aurora / Omarchy Mac | Omarchy Mac installer (experimental) | Hyprland | Experimental | Boot + select features |

## Common Layer (the LCD)

- **Package manager**: `dnf` (Fedora) or `pacman` (Omarchy)
- **App store equivalent**: Flatpak + Flathub
- **Gaming**: Steam (native or Flatpak) + Proton
- **Desktop**: KDE Plasma (Fedora path) or Hyprland (Omarchy path) — we pick one as primary later
- **First-boot**: simple script that installs Steam, enables Flatpak, sets a few defaults

## Next concrete steps

1. Write `scripts/first-boot.sh` that works on both Fedora and Omarchy.
2. Document exact Fedora Asahi install for M1/M2.
3. Document Omarchy Mac path for newer silicon.
4. Collect real hardware reports.

This is the future LCD. Everything else is expansion on top of it.
