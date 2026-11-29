# grokOS Install

Normie-friendly. Three clear paths.

## 1. Native Apple Silicon (MacBook / iMac / Studio)

From **macOS Terminal**:

```bash
curl https://alx.sh | sh
```

This installs **Fedora Asahi Remix** (KDE Plasma, Wayland-only).  
Reboot into Linux, then:

```bash
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
bash scripts/install.sh
```

## 2. Omarchy (x86 bare metal or recommended for VMs)

Download the ISO from https://omarchy.org and install.  
Or on a fresh Arch install:

```bash
wget -qO- https://omarchy.org/install | bash
```

Then clone and run the grokOS script above.

## 3. Virtual machine (Parallels, VMware, UTM, etc.)

- Create a Linux VM (Omarchy or Fedora recommended).
- Boot into the desktop.
- Clone and run `bash scripts/install.sh`.

**Note:** Local AI is slower in a VM. The free cloud fallback or official Grok Bot works well.

## What the script does

1. Detects hardware / VM.
2. Offers base-OS guidance if needed.
3. Installs solid-dark theme scaffold.
4. Installs `appctl` (Flatpak search/install/remove).
5. Installs `sysagent` (terminal interface) and `grokchat`.
6. Installs the System Agent slot (OpenClaw local-first → free cloud → Grok Bot).
7. Optionally installs the voice bot.

## After install

```bash
sysagent                 # terminal interface for the System Agent
grok-agent launch        # launch the active slot
appctl search firefox    # search Flatpak apps
```

Or use the **System Agent** desktop entry.

The System Agent can control everyday settings (WiFi, Bluetooth, display, audio, power, apps, storage, updates). See `docs/SYSTEM-CONTROLS.md`.

The chatbot is a primary interface. Everything that can be done with tools, shell, or files can be done through it.
