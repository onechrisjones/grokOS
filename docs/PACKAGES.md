# Minimal Package Set (Phase 0 / 1)

Starting point for a GhostBSD-based grokOS image. Goal: a usable desktop that can bootstrap Steam and basic productivity without fighting the package manager.

## Base (already in GhostBSD MATE/Xfce)

- Desktop: mate or xfce
- Networking: networkmgr, wifi tools
- Browser: firefox or chromium (or linux-chrome via Linuxulator later)
- Terminal, file manager, basic utilities
- ZFS tools, beadm
- Update Station / Software Station

## Extra for grokOS goals

### Linuxulator + Steam path

```
linux-steam-utils
wine-proton
libc6-shim
python3
git
ca_root_nss
ruby
```

### Desktop polish / common tools

```
vlc
gimp
libreoffice
keepassxc
transmission
neofetch   # or fastfetch
htop
```

### Development / build (for contributors)

```
git
rsync
transmission-utils   # for ghostbsd-build
```

## Notes

- Prefer binary packages. Ports only when necessary.
- NVIDIA users will need the appropriate nvidia packages (GhostBSD 26.3 fixed the leftover repo issue on fresh installs).
- Intel/AMD: mesa-dri is usually sufficient; test on real Intel Mac hardware.
- Future: a `grokOS-meta` package or package set file that the image builder can consume.

Update this list as testing reveals what is missing or broken.
