# Path to a Custom grokOS

We are not building a kernel. We are merging existing pieces into something that feels and brands as grokOS.

## Low-hanging fruit (doing now)

1. **Branding assets** — wordmarks, phosphor icons, boot concepts (`branding/`)
2. **Config overlays** — dark theme defaults, first-boot messages, desktop tweaks (`overlays/`)
3. **First-boot script** — already applies Steam + Flatpak + dark defaults; extend with branding
4. **Docs that treat it as one OS** — even while the base is Fedora or Omarchy

## Next scaffolding (bigger pieces)

1. **Meta-package / package list** that pulls the overlays and branding (`overlays/packages.txt`)
2. **Plymouth theme** (or simple boot splash) for the phosphor look (`overlays/plymouth/`)
3. **Desktop config packages** (Plasma color scheme + Hyprland config snippet)
4. **Custom ISO notes** — how to rebuild Fedora Asahi or Omarchy with the overlays baked in
5. **Installer hooks** so the first boot already looks like grokOS

## What stays external

- Kernel (Asahi or upstream)
- Base distro packaging
- GPU drivers
- Wayland compositors

The custom IP is the curation, branding, defaults, and optional layers on top.

## Status

- Foundation docs: done
- First-boot script: exists
- Branding + overlays directories: scaffolded
- KDE color scheme + Hyprland snippet: added
- Plymouth scaffold + package list: added
- Real theme packages / ISO: next
