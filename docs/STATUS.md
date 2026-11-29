# grokOS Status

**Mature LCD as of November 2026.**

## What it is
A curated bare-metal Linux desktop that runs on old x86, Intel Macs, and Apple Silicon (M1–M5 + Neo experimental). It is not a custom kernel. It is a consistent experience, branding, and bootstrap on top of Fedora Asahi Remix and Omarchy.

## Locked decisions
- **Base**: Linux (Fedora Asahi / Omarchy)
- **Display**: Wayland only
- **Look**: Dark Michroma/Eurostile + phosphor
- **App layer**: Flatpak + Steam
- **Optional**: macOS / Android / Windows layers (clearly separate)

## What is ready
- Hardware matrix and install guides
- First-boot script (Steam + Flatpak + dark defaults)
- Overlay applicator (os-release, MOTD, fastfetch, theme notes)
- Branding direction and config drops
- Optional store layers documented
- Honest tiers (M1/M2 daily driver, Neo experimental)

## What is not ready
- Custom ISO
- Full Plymouth theme package
- Real-world testing reports
- Neo as a polished daily driver

## How to use it
See [TONIGHT.md](TONIGHT.md).

This is the current mature state of the project.
