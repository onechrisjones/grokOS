#!/bin/sh
# Optional offline Grok-bot style voice assistant
# Prefers oMLX on Apple Silicon. Falls back to Ollama.
# Minimal. No branding forced.

set -e

echo "=== optional: offline voice bot ==="

# Detect Apple Silicon
ARCH=$(uname -m)
OS=$(uname -s)

if [ "$OS" = "Darwin" ] && [ "$ARCH" = "arm64" ]; then
  echo "Apple Silicon detected. Preferring oMLX."
  if ! command -v omlx >/dev/null 2>&1; then
    echo "oMLX not found. Install with:"
    echo "  brew tap jundot/omlx https://github.com/jundot/omlx"
    echo "  brew install jundot/omlx/omlx"
    echo "Then re-run this script."
  else
    echo "oMLX present. OpenAI-compatible endpoint expected at http://localhost:8000/v1"
  fi
else
  echo "Non-Apple Silicon. Using Ollama if available."
  if ! command -v ollama >/dev/null 2>&1; then
    echo "Install Ollama from https://ollama.com then pull a small model (phi4 or qwen2.5:3b)."
  fi
fi

# Minimal voice loop placeholder (user can replace with faster-whisper + piper)
VOICE_DIR="$HOME/.local/share/grok-voice"
mkdir -p "$VOICE_DIR"

cat > "$HOME/.local/bin/voice-bot" << 'EOF'
#!/bin/sh
# Minimal offline voice/chat bot stub
# Talks to oMLX (port 8000) or Ollama (port 11434)

set -e

ENDPOINT="http://localhost:8000/v1/chat/completions"
MODEL="phi4"

if ! curl -s -o /dev/null -w "%{http_code}" http://localhost:8000/v1/models 2>/dev/null | grep -q 200; then
  ENDPOINT="http://localhost:11434/v1/chat/completions"
fi

if [ "$1" = "chat" ]; then
  shift
  PROMPT="$*"
  if [ -z "$PROMPT" ]; then
    echo "Usage: voice-bot chat <message>"
    exit 1
  fi
  curl -s "$ENDPOINT" \
    -H "Content-Type: application/json" \
    -d "{\"model\":\"$MODEL\",\"messages\":[{\"role\":\"user\",\"content\":\"$PROMPT\"}]}" \
    | grep -o '"content":"[^"]*"' | head -1 || echo "No response (is the model server running?)"
else
  echo "voice-bot"
  echo "  chat <message>   text mode"
  echo "  (voice loop: install faster-whisper + piper and extend this script)"
fi
EOF

mkdir -p "$HOME/.local/bin"
chmod +x "$HOME/.local/bin/voice-bot"

echo ""
echo "voice-bot installed to ~/.local/bin"
echo "On Apple Silicon: start oMLX and load a model."
echo "Elsewhere: start Ollama."
echo "Then: voice-bot chat 'hello'"
echo ""
echo "Full voice (mic + speech) requires faster-whisper + piper. See docs/VOICE-BOT.md"
