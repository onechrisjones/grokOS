# Base Decision

## Current Decision (Nov 2026)

**Start with GhostBSD.**

Reasons:

- Actively maintained desktop FreeBSD (latest 26.3.R15.1p6 on FreeBSD 15.1).
- Real installer with ZFS + full-disk encryption.
- Working MATE / Xfce desktops out of the box.
- Build system exists and is used to produce their ISOs.
- Vanilla FreeBSD still has no desktop installer option (pushed to 15.3 / mid-2027).
- helloSystem is less active and on older FreeBSD.

Apple Silicon bare metal remains a separate, long-term experimental track. Do not block x86 progress for it.

## Build Path

GhostBSD's live image builder lives here:

https://github.com/ghostbsd/ghostbsd-build

Key points from their README:

- Requires a recent GhostBSD install to build from.
- Packages: `git transmission-utils rsync`
- `linux64` module loaded.
- Build example: `./build.sh -d mate -b release`
- Supports mate, xfce, plasma, gershwin.

### Immediate next steps

1. Boot current GhostBSD on target hardware and fill out `docs/hardware/TESTING.md`.
2. Once a machine is usable, clone `ghostbsd-build` and attempt a first custom build (rebrand, package set, etc.).
3. Decide what to change first: branding, default packages, desktop tweaks, or kernel config.

## Long-term options

- Keep tracking GhostBSD upstream and rebase.
- Eventually diverge more (own ports overlay, kernel patches, branding).
- Parallel Apple Silicon work when/if FreeBSD aarch64 Apple Silicon becomes usable.

No need to reinvent the wheel on day zero.
