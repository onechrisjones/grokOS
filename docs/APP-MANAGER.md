# App Manager

One place to find and install apps. CLI for bots/MCP. UI for people.

## Layers

| Source | How | Notes |
|--------|-----|-------|
| **Flatpak / Flathub** | Native | Huge library. Primary path. Works everywhere. |
| **Steam** | Flatpak or native | Games. Already in first-boot. |
| **Android / Play Store** | Waydroid | Optional. See [ANDROID-LAYER.md](ANDROID-LAYER.md). |
| **macOS App Store** | VM (UTM/virt-manager) | Optional. Requires real Apple ID login. See [MACOS-LAYER.md](MACOS-LAYER.md). |
| **Windows / Microsoft Store** | VM | Optional. See [WINDOWS-LAYER.md](WINDOWS-LAYER.md). |

## CLI (bot / MCP friendly)

`scripts/appctl` — simple commands:

```sh
appctl search <term>          # search Flathub
appctl install <id>           # install Flatpak
appctl list                   # installed apps
appctl remove <id>
appctl android status         # Waydroid status
appctl macos status           # VM layer status
```

Designed so a Grok bot or MCP tool can call it with plain text and parse output.

## UI

- KDE Discover (Fedora Asahi / Plasma) already handles Flatpak
- GNOME Software or Discover on other bases
- Optional simple launcher script that opens the native store UI

## Principles

- Flatpak is the always-available huge library
- Store layers (Play / App Store / Microsoft) are extra and clearly marked
- CLI is the stable interface for automation
- No forced branding
