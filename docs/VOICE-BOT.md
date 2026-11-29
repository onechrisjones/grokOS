# Offline Grok Bot (Voice)

Optional. Fully local. Minimal hardware. Deep OS integration on Apple Silicon.

## Direction

- Offline Siri / Grok-bot style
- OpenClaw-style agent surface (CLI + optional voice)
- On Apple Silicon: prefer **oMLX** (clean, lean, MLX-native, SSD KV cache)
- Fallback: Ollama everywhere else
- Voice: faster-whisper (tiny/base) + Piper
- No forced branding

## Why oMLX on mX Macs

- Native MLX path
- Menu-bar app + OpenAI/Anthropic-compatible API
- SSD-backed KV cache (better for repeated agent context)
- Continuous batching
- macOS 15+ / Apple Silicon only

Install:
```sh
brew tap jundot/omlx https://github.com/jundot/omlx
brew install jundot/omlx/omlx
# or download DMG from GitHub releases
```

Listens on `http://localhost:8000/v1`.

## Install path

```sh
# After base grokOS install
sh scripts/install-voice-bot.sh
```

The script detects Apple Silicon and prefers oMLX. It installs a minimal voice loop and exposes a CLI that agents / MCP can call.

## Usage

```sh
voice-bot          # push-to-talk or simple loop
voice-bot chat     # text mode against local model
```

## Hardware notes

| Machine | Recommended model | Notes |
|---------|-------------------|-------|
| M1/M2 16GB | Phi-4 / Qwen2.5 3B | Tight but usable |
| M2/M3 24–32GB | Qwen2.5 7B or Phi-4 | Comfortable |
| M3/M4 36GB+ | Larger MLX models | oMLX shines |

Everything stays local. Nothing leaves the machine.
