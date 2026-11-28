# grokOS Lowest Common Denominator (LCD)

The goal is the widest possible bare-metal desktop that still feels like one project.

**Display server: Wayland.**
Native X11 is unsupported and broken on Apple Silicon. Fedora Asahi Remix is 100% Wayland. Omarchy is Hyprland (Wayland). XWayland covers legacy apps.

## Hardware Matrix (November 2026)

| Machine | Recommended base | Install method | Desktop | Steam | Notes |
|---------|------------------|----------------|---------|-------|-------|
| Old x86 / beige box | Fedora Workstation or Omarchy | USB ISO | KDE / Hyprland (Wayland) | Yes | Mature |
| Intel MacBook (2011–2019) | Fedora or Omarchy | USB ISO | KDE / Hyprland (Wayland) | Yes | Bootloader + backlight quirks |
| 2013 Mac Pro (trashcan) | Fedora or Omarchy | USB ISO | KDE / Hyprland (Wayland) | Yes | Dual GPU notes exist |
| M1 / M2 | **Fedora Asahi Remix** | `curl https://alx.sh \| sh` | KDE Plasma (Wayland) | Yes (via FEX/Proton) | Daily driver |
| M3 | Fedora Asahi or Omarchy/Aurora | Asahi or Omarchy installer | KDE / Hyprland (Wayland) | Partial | GPU limited |
| M4 / M5 / MacBook Neo | Aurora / Omarchy Mac | Omarchy Mac installer (experimental) | Hyprland (Wayland) | Experimental | Boot + select features |

## Common Layer (the LCD)

- **Display**: Wayland (KDE Plasma or Hyprland)
- **Package manager**: `dnf` (Fedora) or `pacman` (Omarchy)
- **App store equivalent**: Flatpak + Flathub
- **Gaming**: Steam (native or Flatpak) + Proton
- **First-boot**: `scripts/first-boot.sh` (Steam + Flatpak)

## Optional Extra Layers

- **macOS virtualization** for real Mac App Store apps. See [MACOS-LAYER.md](MACOS-LAYER.md).
- **Android / Waydroid** for Play Store and Android apps. See [ANDROID-LAYER.md](ANDROID-LAYER.md).
- **Windows virtualization** for Microsoft Store and Windows apps. See [WINDOWS-LAYER.md](WINDOWS-LAYER.md).

All are clearly separate from the bare-metal host.

This is the future LCD. Everything else is expansion on top of it.
