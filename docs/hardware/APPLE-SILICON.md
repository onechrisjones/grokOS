# Apple Silicon & MacBook Neo

**Status as of 28 November 2026: Linux path is the way. FreeBSD is not.**

## Recommended Path

| Generation | Base | Status |
|------------|------|--------|
| **M1 / M2** | Fedora Asahi Remix | Daily-driver quality. Install from macOS with `curl https://alx.sh \| sh` |
| **M3** | Fedora Asahi Remix or Omarchy/Aurora | Usable desktop, GPU still limited |
| **M4 / M5 / MacBook Neo** | Aurora / Omarchy Mac | Experimental. Boot + select features (community claims Wi-Fi, etc. on Neo) |

## Fedora Asahi Remix (flagship)

- Official collaboration with the Asahi project
- KDE Plasma (and GNOME option)
- Mature on M1/M2
- Initial support for M3
- Installs by shrinking the macOS partition from Terminal

## Aurora / Omarchy Mac (aggressive track)

- Arch-based, Hyprland desktop
- Claims one kernel for M1–M3 + Neo
- Native installer for supported machines
- Faster movement on newer chips; more experimental
- Omacom is funding Aurora work

## MacBook Neo (A18 Pro)

Still early. Official Asahi has device trees and boot framebuffer. Community Aurora builds claim additional features. Not a daily driver yet. Track Omarchy Mac for the fastest progress.

## What this means for grokOS

Apple Silicon is now on the Linux LCD path. M1/M2 can run a real desktop tonight via Fedora Asahi Remix. Newer chips are experimental but moving. See `docs/LCD.md` for the full matrix.
