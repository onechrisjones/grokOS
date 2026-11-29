# grokOS Project Plan — Linux LCD Edition

## Direction

FreeBSD was the original target. We pivoted to the lowest common denominator Linux desktop that runs bare metal on the widest set of machines.

**Locked**: Wayland, dark phosphor theme, Flatpak + Steam, optional separate store layers.

## Phase 0: Foundation — Done

- [x] Pivot to Linux
- [x] Document LCD matrix
- [x] Wayland as the display server
- [x] Steam + Flatpak baseline

## Phase 1: Working LCD — Done

- [x] First-boot script (Fedora + Omarchy)
- [x] Overlay applicator (branding, os-release, MOTD, fastfetch)
- [x] Theme direction documented and partially applied
- [x] Hardware notes for x86, Intel Macs, Apple Silicon
- [x] Optional layers (macOS / Android / Windows) documented

## Phase 2: Polish — Ongoing

- Official Fedora Asahi path for M1/M2
- Track Aurora / Omarchy Mac for M3–Neo
- Real hardware testing reports
- Stronger theme assets (wallpaper, Plymouth)

## Phase 3: Unification — Later

- Clearer single-path docs or custom ISO
- Community reports

## Non-goals

- Pretending MacBook Neo is a daily driver today
- Rebuilding the kernel
- Native Mac App Store
- Supporting native X11

Ship the widest LCD that works tonight. Expand as Asahi and Aurora expand.

Current status: [STATUS.md](STATUS.md)
