# grokOS Project Plan — Linux LCD Edition

## Direction Change

FreeBSD was the original target. Reality check: Asahi Linux is years ahead on Apple Silicon. We are now mapping the **lowest common denominator** Linux desktop that runs bare metal on the widest set of machines.

**Display server decision: Wayland.**
Apple Silicon effectively requires it. Asahi does not support native X11. Omarchy is Hyprland. We ship Wayland everywhere.

## Phase 0: Foundation (Now)

- [x] Pivot to Linux
- [x] Document LCD matrix (`docs/LCD.md`)
- [x] Choose display server: **Wayland**
- [ ] Steam + Flatpak baseline (script exists)

## Phase 1: Working LCD

- Curated package list / first-boot script that works on both Fedora and Omarchy
- Consistent theming and defaults (phosphor / Michroma direction)
- Steam install path (native or Flatpak)
- Flatpak/Flathub as the App Store equivalent
- Hardware notes for Intel Macs and old x86

## Phase 2: Apple Silicon Polish

- Officially recommend Fedora Asahi Remix for M1/M2
- Track Aurora / Omarchy Mac for M3–M5 + Neo
- Contribute or document workarounds as features land
- Keep one kernel story for all Apple Silicon where possible

## Phase 3: Unification

- Single install experience or clear dual-path docs
- Automated testing matrix
- Community hardware reports

## Non-goals

- Pretending MacBook Neo is a daily driver today
- Rebuilding the kernel from scratch
- Being a full macOS clone
- Shipping the real Mac App Store
- Supporting native X11

Ship the widest LCD that works tonight. Expand as Asahi and Aurora expand.
