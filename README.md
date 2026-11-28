# grokOS

**The lowest common denominator Linux desktop that actually runs bare metal on old x86, Intel Macs, and Apple Silicon (M1–M5 + MacBook Neo).**

We ditched FreeBSD. Linux + Asahi gets us further, faster, on more machines.

## LCD Strategy (Lowest Common Denominator)

One curated desktop experience on top of:

| Hardware | Base | Status (Nov 2026) |
|----------|------|-------------------|
| **Old x86 / beige boxes** | Fedora or Omarchy | Mature. Install tonight. |
| **Intel MacBooks** | Fedora or Omarchy | Mature. Install tonight. |
| **M1 / M2** | **Fedora Asahi Remix** | Daily driver quality. |
| **M3** | Fedora Asahi Remix or Omarchy/Aurora | Usable, GPU still limited. |
| **M4 / M5 / MacBook Neo** | Aurora / Omarchy Mac | Experimental. Boot + some features. |

**Steam + Flatpak** work on all of the above.

## Get Started Tonight

- **x86 / Intel Mac**: Download Fedora Workstation or Omarchy and install.
- **M1/M2 Mac**: From macOS Terminal run `curl https://alx.sh | sh` (Fedora Asahi Remix).
- **Newer Apple Silicon**: Track [Omarchy Mac / Aurora](https://omarchy.org) — native installer for M1–M3 + Neo.

Full hardware matrix and install notes live in `docs/LCD.md` and `docs/hardware/`.

## Goals

1. Curated, consistent desktop experience across x86 and Apple Silicon.
2. Steam + Flatpak/Flathub as the App Store layer.
3. Honest hardware tiers. No pretending Neo is a daily driver yet.
4. Track and contribute to Asahi / Aurora progress.

## Philosophy

Bare metal. No virtualization required for the supported targets. Ship what works today, document what is experimental, and keep the LCD as wide as possible.

---

*Pivoted because someone said "fuck it, ditch FreeBSD — what gets us furthest?"*
