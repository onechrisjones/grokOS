# grokOS System Agent Slot

The **System Agent** is a first-class, integral part of the OS — not an optional app.  
It is the primary way many users will operate the machine.

It is built on **OpenClaw** (the open-source local-first agent runtime) with a clean priority order:

1. **Local LLM** (default when hardware allows)  
   Lean agentic model via omarchy-mlx / MLX on Apple Silicon, or Ollama elsewhere.  
   Fully offline, no account required.

2. **Free cloud LLM** (optional, one-time key)  
   OpenAI-compatible free tiers:  
   - Groq (`https://api.groq.com/openai/v1`) — fast, no card.  
   - OpenRouter free models (`:free` suffix).  
   Used only when local is unavailable or too slow.

3. **Official Grok Bot or other AI app** (user choice)  
   Slot in the real Grok Bot desktop app (seamless browser sign-in with existing X / Grok / Cursor account), Cursor, Claude Desktop, or any other agent.  
   The system agent slot simply launches or hands off to it.

## What “slot” means

- Dedicated config: `~/.config/grokos/system-agent.conf`
- Desktop entry / launcher that always opens the active agent
- Hardware-aware installer that sets the best default
- Shared tool surface so any agent in the slot can drive the OS
- grokOS-aware OpenClaw skill installed automatically (`~/.openclaw/workspace/skills/grokos.md`)
- Voice bot, `grokchat`, and `grok-build` can share the same backend

## Terminal interface

```bash
grok-build
```

Dedicated terminal UI for the same System Agent. Shows the capacity bar, current backend, and latency. Same tools as the chat client.

Also available:

```bash
grok-agent launch    # launches the active slot (OpenClaw / grokchat / Grok Bot)
grokchat             # lighter chatbot client
```

## Capacity indicators

Both `grok-build` and `grokchat` show a live status line:

```
 grok-build │ local │ phi4-mini │ ctx ████░░░░░░ 40% │ READY  1200ms
```

- Context fill percentage (relative to a small-model budget)
- Backend (local / cloud / Grok Bot)
- State: READY / BUSY / NEAR LIMIT
- Latency of the last call

When the bar is high the UI suggests switching to free cloud or Grok Bot.

## Everyday System Settings

See **`docs/SYSTEM-CONTROLS.md`** for the full controllable surface.

The agent is expected to handle the same category of controls a person finds in macOS System Settings or a Linux control panel:

- Connectivity (WiFi, Bluetooth, networks)
- Display (mirror, resolution, brightness, night light, screenshot)
- Audio (volume, mute, output device)
- Power & session (battery, lock, logout, suspend, empty trash)
- Input (keyboard layout, touchpad)
- Appearance (wallpaper, theme)
- Storage & maintenance (disk usage, eject, updates, logs)
- Apps & desktop (launch, close, workspaces, timezone)

It should do the action, not describe how.

## Install

```bash
bash scripts/install-system-agent.sh
```

The script:

- Detects hardware (Apple Silicon vs x86, RAM tier).
- Installs / configures OpenClaw (or lightweight `grokchat` on very weak hardware).
- Sets local LLM as primary (MLX path on mX, Ollama elsewhere).
- Optionally adds a free cloud provider key as fallback.
- Offers to install the official Grok Bot into the slot.
- Writes config, installs the grokOS skill, and creates a “System Agent” desktop entry.

## Switching later

```bash
grok-agent status          # show current slot + whether local server is up
grok-agent use local       # force local LLM
grok-agent use cloud       # use free cloud provider
grok-agent use grokbot     # launch official Grok Bot
grok-agent launch          # start the active agent
```

## Design principles

- Local first, always.
- Free cloud as a zero-friction option, never required.
- Official Grok Bot (or any other app) is a first-class alternative in the same slot.
- The agent remains integral to the OS regardless of which backend is active.
- OpenClaw provides the runtime, memory, tools, MCP, and channels; grokOS supplies the OS-specific skill and priority.
