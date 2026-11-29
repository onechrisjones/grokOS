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

- **Native Apple Silicon** → Fedora Asahi Remix (`curl https://alx.sh | sh` from macOS), then this script.
- **x86 / Omarchy** → Install Omarchy first, then this script.
- **VM (Parallels / VMware)** → Install Omarchy or Fedora in the VM, then this script. Cloud agent recommended.

## What you get

- System Agent slot (OpenClaw-based)
  - Local LLM first
  - Free cloud fallback
  - Official Grok Bot or other AI app can take the slot
- `appctl` for Flatpak app management
- Dark theme scaffold
- Optional offline voice bot

## After install

```bash
grok-agent launch
```

The chatbot is a primary way to operate the machine.

## Docs

- [Install](docs/INSTALL.md)
- [System Agent](docs/SYSTEM-AGENT.md)
- [Agent core](docs/AGENT.md)
- [Grok Bot seamless](docs/GROKBOT-SEAMLESS.md)
- [Voice bot](docs/VOICE-BOT.md)
