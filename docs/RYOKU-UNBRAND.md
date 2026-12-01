# grokOS on Ryoku — Unbranded Base

Ryoku gives a complete, reproducible Wayland desktop (Hyprland or niri + Quickshell).  
grokOS strips the branding and adds the integral System Agent.

## Goal

- No 力 seal
- No vermillion brand red
- No “Ryoku” strings in the UI
- Solid black paper, phosphor / high-contrast ink
- System Agent (`sysagent`) as the primary control surface

## Path

1. Install Ryoku (Arch or CachyOS edition recommended)
2. Run the grokOS unbrand + agent layer

```bash
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
bash scripts/unbrand-ryoku.sh
bash scripts/install.sh
```

## What the unbrand script does

- Replaces the brand color (`#e2342a`) with a neutral phosphor accent
- Removes or blanks the 力 seal from the shell and Hub
- Sets a solid black wallpaper
- Applies a minimal dark theme overlay
- Leaves the rest of the Ryoku desktop (snapshots, control plane, theming engine) intact

## After

```bash
sysagent
appctl search firefox
```

The machine is now a custom unbranded Ryoku base with the grokOS agent on top.
