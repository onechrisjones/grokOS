# grokOS

**A curated bare-metal Linux desktop for old x86, Intel Macs, and Apple Silicon.**

Lowest common denominator that actually installs and runs. Dark phosphor look. Wayland. Steam + Flatpak. Optional store layers on top.

## Status

Mature LCD as of November 2026. See [docs/STATUS.md](docs/STATUS.md).

| Hardware | Base | Ready? |
|----------|------|--------|
| Old x86 / beige boxes | Fedora or Omarchy | Yes — install tonight |
| Intel MacBooks | Fedora or Omarchy | Yes — install tonight |
| M1 / M2 | Fedora Asahi Remix | Daily driver |
| M3 | Fedora Asahi or Omarchy/Aurora | Usable |
| M4 / M5 / MacBook Neo | Aurora / Omarchy Mac | Experimental |

## Get Started

**[docs/TONIGHT.md](docs/TONIGHT.md)** — full path.

```sh
# M1/M2
curl https://alx.sh | sh

# Then on any install
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
sh scripts/first-boot.sh
sh scripts/apply-overlays.sh
```

## What you get

- Wayland desktop
- Steam + Flatpak/Flathub
- System that identifies as grokOS
- Dark phosphor direction
- Optional macOS / Android / Windows layers (documented, separate)

## Docs

- [LCD](docs/LCD.md) — hardware matrix
- [THEME](docs/THEME.md) — look
- [CUSTOM-OS](docs/CUSTOM-OS.md) — how we own it
- [TONIGHT](docs/TONIGHT.md) — install now
- [STATUS](docs/STATUS.md) — current state

Bare metal. Honest tiers. Ships what works today.
