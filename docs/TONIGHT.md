# Run grokOS Tonight

Right now, **grokOS = latest GhostBSD** on supported hardware. Download, make a USB, boot, install. That's it for tonight.

**Current base**: GhostBSD 26.3.R15.1p6 (FreeBSD 15.1)

## What works tonight (bare metal)

| Hardware | Status | Guide |
|----------|--------|-------|
| Old Intel MacBooks (2010s) | Excellent | [INTEL-MAC.md](hardware/INTEL-MAC.md) |
| Old beige-box / generic x86 PCs | Excellent | [OLD-X86.md](hardware/OLD-X86.md) |
| MacBook Neo (A18 Pro) / Apple Silicon | Not ready | [APPLE-SILICON.md](hardware/APPLE-SILICON.md) |

## Quick Start (any supported machine)

1. Download the ISO (MATE recommended for most people):
   - MATE: https://download.ghostbsd.org/releases/amd64/26.3.R15.1p6/GhostBSD-26.3.R15.1p6.iso
   - XFCE (lighter): https://download.ghostbsd.org/releases/amd64/26.3.R15.1p6/GhostBSD-26.3.R15.1p6-XFCE.iso
   - Checksum (MATE): `2d1b46e7d0d9339ef04d2ee386783a2431f43eecb873b8f11b7109a43c577f7f`

2. Make a bootable USB (8GB+ stick).
   - **Windows**: Rufus → select ISO → start (DD mode if asked).
   - **macOS**:
     ```sh
     diskutil list   # find your USB (e.g. /dev/disk2)
     sudo dd if=GhostBSD-26.3.R15.1p6.iso of=/dev/rdisk2 bs=1m
     ```
   - **Linux**:
     ```sh
     sudo dd if=GhostBSD-26.3.R15.1p6.iso of=/dev/sdX bs=4M status=progress; sync
     ```

3. Boot the USB (hold Option/Alt on Intel Macs, or set USB first in BIOS on PCs).
4. Install (ZFS + encryption recommended) or just use the live desktop.
5. After install: clone this repo and optionally run the Steam script.

```sh
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
sudo sh scripts/install-steam.sh
```

## After it boots

Fill out a test report: copy `docs/hardware/TESTING.md` and post results (or open an issue).

That's the path that gets a working FreeBSD desktop on your machine **tonight**.
