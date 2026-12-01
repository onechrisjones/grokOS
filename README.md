# grokOS

Chatbot-first Linux LCD.  
Solid dark. No branding. Wayland. Agent integral.

## Quick start

```bash
git clone https://github.com/onechrisjones/grokOS.git
cd grokOS
bash scripts/install.sh
```

The script detects your environment and guides you.

### Paths

- **Ryoku (recommended)** → Install Ryoku (Arch or CachyOS edition), then run `bash scripts/unbrand-ryoku.sh` followed by `bash scripts/install.sh`.
- **Native Apple Silicon** → Fedora Asahi Remix (`curl https://alx.sh | sh` from macOS), then this script.
- **x86 / Omarchy** → Install Omarchy first, then this script.
- **VM (Parallels / VMware)** → Install Ryoku or Omarchy in the VM, then this script. Cloud agent recommended.

## What you get

- System Agent slot (OpenClaw-based)
  - Local LLM first
  - Free cloud fallback
  - Official Grok Bot or other AI app can take the slot
- `sysagent` — terminal interface for the System Agent (capacity bar, full tool surface)
- `appctl` for Flatpak app management
- Dark theme scaffold
- Optional offline voice bot

## After install

```bash
sysagent
grok-agent launch
appctl search firefox
```

The System Agent is a primary way to operate the machine. It can control WiFi, Bluetooth, display, audio, power, apps, and more. See `docs/SYSTEM-CONTROLS.md`.

## Docs

- [Install](docs/INSTALL.md)
- [Ryoku unbrand](docs/RYOKU-UNBRAND.md)
- [System Agent](docs/SYSTEM-AGENT.md)
- [System Controls](docs/SYSTEM-CONTROLS.md)
- [Agent core](docs/AGENT.md)
- [Grok Bot seamless](docs/GROKBOT-SEAMLESS.md)
- [Voice bot](docs/VOICE-BOT.md)
