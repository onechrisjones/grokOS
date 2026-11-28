# grokOS Project Plan

## Phase 0: Foundation (Now)

- [x] Create the repository
- [x] Choose base: GhostBSD (see `docs/BASE.md`)
- [ ] Define minimal package set (desktop, networking, ZFS tools, Linuxulator enabled)
- [x] Hardware testing template (`docs/hardware/TESTING.md`)

## Phase 1: x86 / Intel Mac Image

- Bootable live/install ISO for amd64
- Desktop (XFCE, MATE, or custom)
- Basic power management, Wi-Fi on known chips
- Document Intel MacBook install quirks (bootloader, backlight, trackpad, etc.)
- Steam path documented (`docs/STEAM.md`) — test LSU on GhostBSD base
- Software center direction documented (`docs/APPSTORE.md`)

## Phase 2: Polish & Community

- Automated builds
- Hardware testing notes
- Contribution guidelines
- Working Steam recipe + compatibility list
- Usable one-click software center

## Phase 3: Apple Silicon (Long-term / Experimental)

- Track upstream FreeBSD aarch64 Apple Silicon bring-up
- Contribute patches for framebuffer, USB, power management when possible
- Do not promise usable support until the kernel actually boots to a desktop
- MacBook Neo / A18 Pro is even further out

## Non-goals

- Pretending Apple Silicon bare metal works today
- Virtualization as the primary way to run the OS
- Being a full macOS clone
- Shipping the real Mac App Store

Let's build the thing that can actually run first.
