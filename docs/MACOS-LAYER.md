# Optional macOS Layer (App Store)

**This is an extra layer on top of bare-metal grokOS.**
It is not the OS. It is a clearly separated virtual machine that runs real macOS so you can use the Mac App Store.

## What it is

- A full macOS guest running under virtualization (UTM / QEMU / libvirt).
- You sign in with a real Apple ID inside the guest.
- App Store apps install and run inside the guest only.
- The host remains bare-metal Linux (Fedora Asahi or Omarchy).

## What it is not

- Not a native App Store on Linux.
- Not invisible.
- Not required for anything else in grokOS.

## How to add it

### Fedora Asahi Remix (recommended for Apple Silicon)
1. Install UTM from Flathub:
   ```sh
   flatpak install flathub com.utmapp.UTM
   ```
2. Download a macOS IPSW or use UTM’s macOS VM wizard.
3. Create a VM, boot macOS, sign in with your Apple ID, open the App Store.

### Omarchy / x86
- Same idea: install UTM or use virt-manager + QEMU.
- On Apple Silicon the performance is better; on x86 it is a normal macOS VM.

## Status

| Feature | Works? |
|---------|--------|
| Sign in with real Apple ID | Yes (inside the guest) |
| Install App Store apps | Yes (inside the guest) |
| Run those apps | Yes (inside the guest) |
| Seamless integration with host | No |
| Required for grokOS | No |

## Notes

- Apple Silicon Macs can run macOS VMs with good performance (UTM uses the Hypervisor framework / Virtualization.framework equivalents).
- Keep the VM obvious: name it “macOS App Store” or similar so it never looks like the main OS.
- This layer is optional. The bare-metal LCD (Wayland + Steam + Flatpak) stays the primary path.

This is the only practical way to get real App Store apps while keeping grokOS bare metal.
