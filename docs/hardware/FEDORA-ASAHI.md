# Fedora Asahi Remix — M1 / M2 Install Guide

**Recommended path for daily-driver Apple Silicon (M1 and M2).**

## Requirements

- Apple Silicon Mac (M1 or M2 series)
- macOS installed
- At least 40 GB free space (more is better)
- Internet connection

## Install from macOS

1. Open Terminal in macOS.
2. Run:
   ```sh
   curl https://alx.sh | sh
   ```
3. Follow the prompts. The script will:
   - Download the installer
   - Shrink the macOS partition
   - Set up dual-boot
4. Reboot and choose Fedora from the boot picker (hold Option/Alt or use the firmware boot menu).
5. Complete the first-boot setup wizard (user account, etc.).

## After install

1. Update the system:
   ```sh
   sudo dnf update
   ```
2. Clone this repo and run the first-boot script:
   ```sh
   git clone https://github.com/onechrisjones/grokOS.git
   cd grokOS
   sh scripts/first-boot.sh
   ```
3. Launch Steam:
   ```sh
   flatpak run com.valvesoftware.Steam
   ```

## Notes

- KDE Plasma is the flagship desktop.
- GPU acceleration works well on M1/M2 (HoneyKrisp).
- Wi-Fi, trackpad, speakers, and most laptop features work out of the box.
- For M3 and newer, see `OMARCHY.md` or the Aurora track.

Official docs: https://asahilinux.org
