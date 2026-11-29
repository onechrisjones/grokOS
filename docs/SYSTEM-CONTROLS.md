# grokOS System Agent — Controllable Surface

The System Agent is expected to control the same everyday settings a person would find in macOS System Settings or a standard Linux control panel. It should do the action, not describe how.

## Connectivity
- WiFi on / off
- Bluetooth on / off
- List available networks
- Connect to a network
- Forget a network
- List paired Bluetooth devices

## Display
- List connected monitors
- Mirror or extend displays
- Change resolution
- Change scaling
- Brightness
- Night light / blue light filter
- Screenshot
- Screen recording (basic)

## Audio
- Volume up / down / set
- Mute / unmute
- List output devices
- Switch default output

## Power & Session
- Battery status
- Power profile (performance / balanced / power-saver)
- Lock screen
- Logout
- Suspend
- Empty trash

## Input
- Keyboard layout / input source
- Touchpad on / off
- Natural scrolling
- Mouse speed

## Appearance
- Set wallpaper (solid dark is the default)
- Theme (dark)
- Font size
- Night light

## Storage & Maintenance
- Disk usage
- List mounts
- Eject / unmount drive
- Check for system updates
- Check for Flatpak updates
- Apply updates
- View recent logs (`journalctl` user / system)

## Apps & Desktop
- Launch application
- Close application
- Switch workspace
- Move window
- Change timezone
- Install / remove / search apps (`appctl`)

## How the agent reaches these

| Area | Primary tools | Fallback |
|------|---------------|----------|
| Connectivity | `nmcli`, `bluetoothctl` | shell |
| Display | `hyprctl`, `wlr-randr`, `brightnessctl` | shell |
| Audio | `wpctl` / `pactl` | shell |
| Power / session | `loginctl`, `systemctl`, `upower` | shell |
| Input | `hyprctl`, `gsettings` (when available) | shell |
| Appearance | `hyprctl`, wallpaper tools | shell |
| Storage | `df`, `lsblk`, `udisksctl` | shell |
| Updates | `dnf` / `apt`, `flatpak` | shell |
| Apps | `appctl` | shell |
| Logs | `journalctl` | shell |

## Capacity and fallback

Both `grok-build` (terminal) and `grokchat` show a live capacity bar. When the local model (e.g. Phi-4-mini) is near its limit, the UI suggests switching to free cloud or the official Grok Bot in the same slot.

## Interfaces

```bash
grok-build          # terminal interface for the System Agent
grokchat            # lighter chat client
grok-agent launch   # launch the active slot (OpenClaw / grokchat / Grok Bot)
```

All three share the same tool surface and the same System Agent slot.
