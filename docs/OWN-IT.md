# Pieces We Can Merge to Own It

Low-to-medium effort items that turn Fedora Asahi or Omarchy into something that identifies and feels like grokOS.

## Already scaffolded
- Branding directory
- KDE color scheme
- Hyprland snippet
- Plymouth direction
- Package list seed
- First-boot script

## Easy next merges
1. **`/etc/os-release` override** — system identifies as grokOS (`overlays/os-release`)
2. **MOTD** — phosphor welcome on login (`overlays/motd`)
3. **fastfetch / neofetch config** — branded system info (`overlays/fastfetch.jsonc`)
4. **Custom wallpapers** — black + phosphor green wordmark (drop in `branding/wallpapers/`)
5. **Desktop files** — rename a few launchers or add a grokOS welcome app
6. **GRUB theme** — simple black/green boot menu (parallel to Plymouth)
7. **Font preference** — document or package Michroma/Eurostile fallback

## Medium
- Real Plymouth theme package
- Plasma look-and-feel package
- Hyprland full config overlay
- Post-install script that applies all overlays automatically
- Custom ISO that ships the overlays

## What this buys
The machine boots, logs in, and reports itself as grokOS even though the kernel and package base stay upstream. That is the first real ownership.

Apply the easy ones via first-boot or a new `scripts/apply-overlays.sh`.
