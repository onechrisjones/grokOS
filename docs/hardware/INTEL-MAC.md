# Intel MacBooks

Old Intel MacBooks (roughly 2012–2019) are excellent targets for GhostBSD / grokOS tonight.

## Known good patterns

- Most 2012–2017 MacBook Pros / Airs boot and install cleanly.
- Graphics (Intel HD) usually just work.
- Keyboard and trackpad work out of the box (usbhid).
- Wi-Fi often works with common Broadcom / Intel cards (may need firmware package).
- ZFS install is recommended.

## Boot tips

1. Insert the USB stick.
2. Hold **Option (Alt)** at boot.
3. Select the orange EFI USB icon.
4. If it fails, try holding **Command + R** or reset NVRAM (Command + Option + P + R).

## Common post-install

```sh
# Update the system
sudo pkg update && sudo pkg upgrade -y

# Useful packages
sudo pkg install -y firefox vim git

# If Wi-Fi needs help
sudo pkg install -y wifi-firmware
```

Trackpad gestures and backlight are usually fine. Suspend/resume is hit-or-miss on some models — test and report.

## Report back

Use the template in `TESTING.md` and note the exact model year + Wi-Fi chip if known.
