# grokOS Theme — Dark Michroma / Phosphor

**One look across every machine.**

## Direction

- **Font**: Michroma or Eurostile (geometric, wide, technical, early-system)
- **Color**: Pure black background + bright phosphor green (or pure white monochrome)
- **Icons**: Phosphor-style, 1-color, geometric, terminal-inspired
- **Desktop**: Dark everywhere. No light themes.
- **Boot / splash**: ASCII or monospaced phosphor green

## Applied in

- First-boot script (`scripts/first-boot.sh`) sets dark mode defaults where possible
- All generated artwork (wordmarks, icons, boot screens) follows this direction
- Docs and UI mockups stay consistent with it

## Implementation notes

| Desktop | How to apply |
|---------|--------------|
| **KDE Plasma** (Fedora Asahi) | Breeze Dark + custom color scheme (black + phosphor green). Install Michroma if available or use a close geometric sans. |
| **Hyprland** (Omarchy) | Edit `~/.config/hypr/` colors and fonts. Use a phosphor green accent. |
| **Both** | Prefer Flatpak apps that respect system dark theme. |

## Assets

Monochrome and phosphor-green wordmarks, icons, and boot screens live in the project history and can be regenerated in the same style.

This is the visual LCD.
