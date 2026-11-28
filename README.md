# grokOS

**A FreeBSD-based operating system that aims for bare-metal support on old x86 machines, Intel MacBooks, and eventually Apple Silicon. No virtualization for the core mission. No excuses.**

## Status

Day zero is over. The repo has a base decision (GhostBSD), Steam path documented + installer script, package notes, and hardware testing template. Still no custom ISO yet — that comes after testing on real hardware.

### Reality check (as of Nov 2026)

- **amd64 / old x86 / Intel MacBooks**: Feasible. FreeBSD already runs bare metal. Derivatives like GhostBSD prove you can ship a usable desktop. This is the starting point.
- **Apple Silicon (M1/M2/M3/M4+) bare metal**: Experimental at best. Recent work has reached a root shell with SMP + NVMe + Ethernet on some hardware. No usable framebuffer/desktop yet. Multi-year reverse-engineering. OpenBSD is further ahead.

We do not pretend otherwise.

## Goals

1. Ship a usable FreeBSD-based desktop/image for x86 and Intel MacBooks first.
2. Track and contribute to Apple Silicon bare-metal bring-up.
3. Prefer FreeBSD kernel strengths: ZFS, jails, Linuxulator, clean design.
4. Be honest about hardware support tiers.

## Hardware Tiers (planned)

- **Tier 1**: Known-good amd64 machines and Intel MacBooks (roughly 2015-era and selected later models).
- **Tier 2**: Older x86.
- **Experimental**: Apple Silicon bare metal.

## Getting Started (right now)

1. Download the latest GhostBSD ISO: https://www.ghostbsd.org/download (currently 26.3.R15.1p6 based on FreeBSD 15.1).
2. Boot it on an Intel Mac or generic x86 machine.
3. Install (ZFS recommended) or use live.
4. Clone this repo and run the Steam setup:

   ```sh
   git clone https://github.com/onechrisjones/grokOS.git
   cd grokOS
   sudo sh scripts/install-steam.sh
   ```

5. Follow the output, then fill out a report using the template in `docs/hardware/TESTING.md`.

See `docs/BASE.md`, `docs/STEAM.md`, `docs/APPSTORE.md`, and `docs/PLAN.md` for more.

## Philosophy

Bare metal or bust for the supported targets. Virtualization is a tool for development, not the product.

---

*Created because someone said "make it fuckin work."*
