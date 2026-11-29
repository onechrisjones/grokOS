# grokOS

**The lowest common denominator Linux desktop that actually runs bare metal on old x86, Intel Macs, and Apple Silicon (M1–M5 + MacBook Neo).**

We ditched FreeBSD. Linux + Asahi gets us further, faster, on more machines.

**Look**: Dark Michroma/Eurostile + phosphor icons. One visual language everywhere. See [docs/THEME.md](docs/THEME.md).

**Custom OS path**: We are merging branding, overlays, and defaults into something that feels like one OS. See [docs/CUSTOM-OS.md](docs/CUSTOM-OS.md).

## LCD Strategy (Lowest Common Denominator)

One curated desktop experience on top of:

| Hardware | Base | Status (Nov 2026) |
|----------|------|-------------------|
| **Old x86 / beige boxes** | Fedora or Omarchy | Mature. Install tonight. |
| **Intel MacBooks** | Fedora or Omarchy | Mature. Install tonight. |
| **M1 / M2** | **Fedora Asahi Remix** | Daily driver quality. |
| **M3** | Fedora Asahi Remix or Omarchy/Aurora | Usable, GPU still limited. |
| **M4 / M5 / MacBook Neo** | Aurora / Omarchy Mac | Experimental. Boot + some features. |

**Steam + Flatpak** work on all of the above. **Wayland** is the display server.

## Get Started Tonight

See **[docs/TONIGHT.md](docs/TONIGHT.md)** for the full path.

- **M1/M2**: `curl https://alx.sh | sh` → then `scripts/first-boot.sh`  
  Details: [docs/hardware/FEDORA-ASAHI.md](docs/hardware/FEDORA-ASAHI.md)
- **x86 / Intel**: Fedora or Omarchy ISO → then `scripts/first-boot.sh`  
  Details: [docs/hardware/OMARCHY.md](docs/hardware/OMARCHY.md)

Full matrix: [docs/LCD.md](docs/LCD.md)  
Theme: [docs/THEME.md](docs/THEME.md)  
Custom path: [docs/CUSTOM-OS.md](docs/CUSTOM-OS.md)

## Goals

1. Curated, consistent desktop experience across x86 and Apple Silicon.
2. Steam + Flatpak/Flathub as the App Store layer.
3. Honest hardware tiers. No pretending Neo is a daily driver yet.
4. Track and contribute to Asahi / Aurora progress.
5. One dark phosphor visual language.
6. Own branding and overlays that turn the base into grokOS.

## Philosophy

Bare metal. No virtualization required for the supported targets. Ship what works today, document what is experimental, and keep the LCD as wide as possible.

---

*Pivoted because someone said "fuck it, ditch FreeBSD — what gets us furthest?"*
