# grokOS

**A FreeBSD-based operating system that aims for bare-metal support on old x86 machines, Intel MacBooks, and eventually Apple Silicon. No virtualization for the core mission. No excuses.**

## Run it Tonight

**Yes.** On Intel MacBooks and old x86 / beige-box PCs you can have a working desktop tonight.

1. Go to **[docs/TONIGHT.md](docs/TONIGHT.md)**
2. Download GhostBSD 26.3.R15.1p6
3. Make a USB
4. Boot and install

That's the practical grokOS path right now.

| Hardware | Tonight? |
|----------|----------|
| Old Intel MacBooks | Yes |
| Old beige-box / x86 PCs | Yes |
| MacBook Neo (A18 Pro) | No |
| Apple Silicon M-series | No |

## Status

Day zero is over. The repo has a base decision (GhostBSD), Steam path documented + installer script, package notes, hardware testing template, and now concrete "run it tonight" guides.

### Reality check (as of Nov 2026)

- **amd64 / old x86 / Intel MacBooks**: Feasible. FreeBSD already runs bare metal. Derivatives like GhostBSD prove you can ship a usable desktop. This is the starting point.
- **Apple Silicon (M1/M2/M3/M4+/A18) bare metal**: Experimental at best. Recent work has reached a root shell with SMP + NVMe + Ethernet on some hardware. No usable framebuffer/desktop yet. Multi-year reverse-engineering. OpenBSD is further ahead.

We do not pretend otherwise.

## Goals

1. Ship a usable FreeBSD-based desktop/image for x86 and Intel MacBooks first.
2. Track and contribute to Apple Silicon bare-metal bring-up.
3. Prefer FreeBSD kernel strengths: ZFS, jails, Linuxulator, clean design.
4. Be honest about hardware support tiers.

## Hardware Tiers

- **Tier 1**: Known-good amd64 machines and Intel MacBooks (roughly 2015-era and selected later models).
- **Tier 2**: Older x86.
- **Experimental**: Apple Silicon bare metal.

## Getting Started

See **[docs/TONIGHT.md](docs/TONIGHT.md)** for the full path.

After install, optionally:

```sh
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
sudo sh scripts/install-steam.sh
```

See `docs/BASE.md`, `docs/STEAM.md`, `docs/APPSTORE.md`, and `docs/PLAN.md` for more.

## Philosophy

Bare metal or bust for the supported targets. Virtualization is a tool for development, not the product.

---

*Created because someone said "make it fuckin work."*
