# Optional Windows Layer (Microsoft Store)

**This is an extra layer on top of bare-metal grokOS.**
It is not the OS. It is a clearly separated Windows virtual machine so you can use the Microsoft Store and Windows apps.

## What it is

- A full Windows guest running under virtualization (UTM, virt-manager, or QEMU).
- You sign in with a Microsoft account inside the guest.
- Microsoft Store apps and regular Windows apps install and run inside the guest only.
- The host remains bare-metal Linux.

## What it is not

- Not a native Microsoft Store on Linux.
- Not invisible.
- Not required for anything else in grokOS.
- Wine/Proton can run some Win32 apps, but the full Microsoft Store (especially modern UWP apps) needs a real Windows environment.

## How to add it

### Fedora Asahi Remix or Omarchy
1. Install UTM (easiest) or virt-manager:
   ```sh
   flatpak install flathub com.utmapp.UTM
   # or
   sudo dnf install virt-manager   # Fedora
   sudo pacman -S virt-manager     # Omarchy
   ```
2. Create a Windows VM (Windows 10 or 11).
3. Boot Windows, sign in with a Microsoft account, open the Microsoft Store.

## Status

| Feature | Works? | Notes |
|---------|--------|-------|
| Sign in with Microsoft account | Yes (inside the guest) | |
| Microsoft Store | Yes (inside the guest) | |
| Run Store apps | Yes (inside the guest) | |
| Run regular Win32 apps | Yes (inside the guest) | Wine/Proton also works for many on the host |
| Seamless integration | No | Clearly a VM |
| Required for grokOS | No | Optional layer |

## Notes

- On Apple Silicon, Windows ARM runs well in UTM.
- On x86, normal Windows x64 VMs work.
- Keep the VM obvious (name it “Windows / Microsoft Store”).
- For many desktop Win32 apps you may not need the full VM — Steam + Proton or Bottles often covers them. The VM is for the Store itself and apps that require it.

This is the practical way to get the Microsoft Store while keeping the host bare metal.
