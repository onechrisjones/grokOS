# grokOS

**Curated bare-metal Linux desktop.** Solid dark. Minimal branding. Wayland. Steam + Flatpak.

## Install

**[docs/INSTALL.md](docs/INSTALL.md)** — simple path + every major caveat.

```sh
# Base first (Asahi for M1/M2, Fedora/Omarchy for x86)
# Then:
curl -fsSL https://raw.githubusercontent.com/onechrisjones/grokOS/main/scripts/install.sh | sh
```

## App Manager

CLI + UI. Huge Flathub library. Optional Play Store / App Store layers.

```sh
appctl search krita
appctl install org.kde.krita
appctl ui
```

See [docs/APP-MANAGER.md](docs/APP-MANAGER.md).

## Hardware

| Machine | Ready? |
|---------|--------|
| x86 / Intel Mac | Yes |
| M1 / M2 | Daily driver |
| M3 | Usable |
| Neo / M4 / M5 | Experimental |

## Docs

- [INSTALL](docs/INSTALL.md) — click-through + caveats
- [APP-MANAGER](docs/APP-MANAGER.md) — CLI + stores
- [LCD](docs/LCD.md) — full matrix
- [STATUS](docs/STATUS.md) — current state

Bare metal. Dark. Honest about what works.
