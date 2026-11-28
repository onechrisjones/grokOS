# grokOS

**A FreeBSD-based operating system that aims for bare-metal support on old x86 machines, Intel MacBooks, and eventually Apple Silicon. No virtualization for the core mission. No excuses.**

## Status

This is day zero. The repo exists. The work does not... yet.

### Reality check (as of Nov 2026)

- **amd64 / old x86 / Intel MacBooks**: Feasible. FreeBSD already runs bare metal. Derivatives like GhostBSD and helloSystem prove you can ship a usable desktop. This is the starting point.
- **Apple Silicon (M1/M2/M3/M4+) bare metal**: Experimental at best. Recent work has reached a root shell with SMP + NVMe + Ethernet on some hardware (e.g. M6 Mac mini). No framebuffer, no USB, incomplete power management. This is a multi-year reverse-engineering project. OpenBSD is further ahead here.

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

## Getting Started

Nothing is built yet. If you want to help:

- Fork and start with a FreeBSD base or GhostBSD/helloSystem as the foundation.
- Document Intel Mac quirks.
- Follow the FreeBSD Apple Silicon bring-up work.

## Philosophy

Bare metal or bust for the supported targets. Virtualization is a tool for development, not the product.

---

*Created because someone said "make it fuckin work."*
