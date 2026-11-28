# grokOS Project Plan

## Phase 0: Foundation (Now)

- [x] Create the repository
- [ ] Choose base: FreeBSD + GhostBSD-style desktop or helloSystem-inspired
- [ ] Define minimal package set (desktop, networking, ZFS tools, Linuxulator enabled)
- [ ] Hardware support matrix document

## Phase 1: x86 / Intel Mac Image

- Bootable live/install ISO for amd64
- Desktop (XFCE, MATE, or custom)
- Basic power management, Wi-Fi on known chips
- Document Intel MacBook install quirks (bootloader, backlight, trackpad, etc.)

## Phase 2: Polish & Community

- Automated builds
- Hardware testing notes
- Contribution guidelines

## Phase 3: Apple Silicon (Long-term / Experimental)

- Track upstream FreeBSD aarch64 Apple Silicon bring-up
- Contribute patches for framebuffer, USB, power management when possible
- Do not promise usable support until the kernel actually boots to a desktop

## Non-goals

- Pretending Apple Silicon bare metal works today
- Virtualization as the primary way to run the OS
- Being a full macOS clone

Let's build the thing that can actually run first.
