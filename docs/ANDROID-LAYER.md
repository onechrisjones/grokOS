# Optional Android Layer (Play Store)

**This is an extra layer on top of bare-metal grokOS.**
It is not the OS. It is a clearly separated Android environment so you can run Android apps and the Play Store.

## What it is

- Waydroid (containerized Android) or a full Android VM.
- You can sign in with a Google account and use the Play Store inside the Android layer.
- Android apps run in their own environment, not as native Linux apps.
- The host remains bare-metal Linux.

## What it is not

- Not a native Play Store on Linux.
- Not invisible.
- Not required for anything else in grokOS.

## Recommended path: Waydroid

Waydroid is the cleanest option, especially on Apple Silicon (native ARM).

### Fedora Asahi Remix
```sh
# Install Waydroid (may need extra repos or manual setup)
sudo dnf install waydroid
sudo waydroid init
waydroid session start
```

Then follow Waydroid docs to install the Play Store / GApps image if you want the full store.

### Omarchy / Arch
```sh
sudo pacman -S waydroid
sudo waydroid init
waydroid session start
```

## Alternative: Android VM

- Use UTM or virt-manager to run Android-x86 or an official Android image.
- Heavier than Waydroid but more isolated.

## Status

| Feature | Works? | Notes |
|---------|--------|-------|
| Run Android apps | Yes | Via Waydroid or VM |
| Google Play Store | Yes (with setup) | Needs GApps image or manual Play Store install |
| Sign in with Google account | Yes (inside Android) | |
| Seamless host integration | Partial | Waydroid is better than a full VM |
| Required for grokOS | No | Optional layer |

## Notes

- On Apple Silicon, Waydroid runs ARM Android natively — better performance than x86 translation.
- On x86, both Waydroid and Android-x86 VMs work.
- Keep the layer obvious (name the session or VM “Android / Play Store”).
- Play Store setup usually requires a specific Waydroid image or Magisk/GApps steps. Document the exact current method in the hardware guides as it changes.

This is the practical way to get Android apps and the Play Store while keeping the host bare metal.
