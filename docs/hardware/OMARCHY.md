# Omarchy — x86 and Apple Silicon Install Guide

Omarchy is an Arch-based desktop (Hyprland by default) with a strong focus on being ready for work and play. It is the aggressive track for newer Apple Silicon and a solid choice on x86.

## x86 / Intel Macs / beige boxes

1. Download the latest Omarchy ISO from https://omarchy.org
2. Write it to a USB stick (balenaEtcher, Rufus, or `dd`).
3. Boot from USB.
4. Follow the installer (full-disk or dual-boot).
5. After first login, open the Omarchy menu with **Super + Space**.

## Apple Silicon (M1, M2, M3, Neo)

Omarchy M has a native installer that installs alongside macOS (no USB needed).

1. From macOS, go to https://omarchy.org and use the Omarchy M Installer link.
2. Follow the on-screen steps.
3. Reboot and select Omarchy from the boot menu.

Status (Nov 2026):
- M1 / M2 / M3 / Neo: Installer available.
- M4 / M5: Experimental (Aurora kernel work in progress).

## After install (all platforms)

1. Open the Omarchy menu: **Super + Space**
2. Install Steam: **Install → Gaming → Steam**
   (or run the grokOS first-boot script for the Flatpak version)
3. Optional Flatpak path:
   ```sh
   git clone https://github.com/onechrisjones/grokOS.git
   cd grokOS
   sh scripts/first-boot.sh
   ```

## Notes

- Omarchy ships with gaming tools ready (Steam, RetroArch, Lutris, etc.).
- Hyprland is the default compositor. A traditional desktop mode is also available.
- Graphics drivers are configured during install on supported hardware.

Official site: https://omarchy.org
