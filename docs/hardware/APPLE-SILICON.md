# Apple Silicon & MacBook Neo

**Status as of 28 November 2026: Not usable as a FreeBSD desktop. Closest bare-metal option is Asahi Linux (not FreeBSD).**

## FreeBSD on Apple Silicon

Experimental only.

- Root shells reported on some M-series (including an M6 Mac mini write-up with 12-core SMP, NVMe, Ethernet).
- No usable framebuffer / console on most hardware.
- USB incomplete or disabled.
- No Wi-Fi, trackpad, GPU, power management, or battery support that is ready for desktop use.
- No practical installer.
- MacBook Neo (A18 Pro) has no meaningful FreeBSD bare-metal progress documented.

You cannot install a FreeBSD desktop on a MacBook Neo or M-series Mac today.

## Asahi Linux (the actual closest thing to bare metal)

Asahi is a Linux project. It is years ahead of FreeBSD on Apple Silicon.

### MacBook Neo (A18 Pro) — official Asahi feature matrix

| Feature              | Status                          |
|----------------------|---------------------------------|
| Installer            | no                              |
| Device tree          | linux-asahi (7.4)               |
| Main display         | Boot framebuffer only           |
| Keyboard             | works                           |
| Touchpad             | TBA                             |
| Brightness           | TBA                             |
| Battery info         | TBA                             |
| Wi-Fi                | TBA                             |
| Bluetooth            | TBA                             |
| Speakers / mic / jack| TBA                             |
| GPU                  | TBA                             |
| Touch ID             | TBA                             |

Early patches were limited to a single CPU core (WFI/WFIT). Community efforts (Aurora / Omarchy Mac kernels built on Asahi) claim faster progress including some Wi-Fi on Neo, but the experience is still experimental and incomplete. Not a daily driver.

### Broader Apple Silicon

- **M1 / M2**: Mature enough for real desktop use under Asahi (Wi-Fi, trackpad, speakers, GPU via HoneyKrisp, etc.). Fedora Asahi Remix and similar are practical.
- **M3**: Generally available, GPU acceleration still limited.
- **M4 / M5 / Neo**: Early device trees + boot framebuffer. Usable desktop is still months away at best.

## Ranking of “closest to bare metal” today

1. Asahi Linux on M1/M2 — the only practical non-macOS bare-metal desktop experience.
2. Asahi / Aurora / Omarchy on M3 — closer, GPU still weak.
3. Anything on MacBook Neo or M4/M5 — boot-level only.
4. FreeBSD anywhere on Apple Silicon — root shell experiments.
5. Virtualization (QEMU/HVF under macOS) — what actually runs FreeBSD or Linux today on Neo/M-series. Not bare metal.

## What this means for grokOS

Apple Silicon (especially the MacBook Neo) stays experimental. We track FreeBSD aarch64 Apple platform work and Asahi progress. We do not promise a FreeBSD desktop on these machines until the kernel actually delivers one.

The machines that can run a FreeBSD desktop bare metal tonight remain the Intel ones (old MacBooks, beige boxes, 2013 trashcan Mac Pro).

See also: `docs/PLAN.md` Phase 3.
