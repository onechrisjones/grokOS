#!/usr/bin/env bash
# grokOS install-system-agent.sh
# Special System Agent slot — first-class, integral OS component.
# Based on OpenClaw (local-first agent runtime).
# Priority: local LLM → free cloud LLM → official Grok Bot / other AI app.

set -euo pipefail

GROKOS_BIN="${HOME}/.local/bin"
GROKOS_CONFIG="${HOME}/.config/grokos"
CONFIG="${GROKOS_CONFIG}/system-agent.conf"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

mkdir -p "${GROKOS_BIN}" "${GROKOS_CONFIG}"

echo "=== grokOS System Agent Slot ==="
echo "Integral OpenClaw-based agent. Local LLM first."
echo "Free cloud fallback optional. Official Grok Bot or other apps can take the slot."
echo

# Hardware
RAM_GB=$(awk '/MemTotal/ {printf "%.0f", $2/1024/1024}' /proc/meminfo 2>/dev/null || echo 4)
IS_APPLE_SILICON=0
if uname -m | grep -q aarch64 && (grep -qi apple /proc/cpuinfo 2>/dev/null || [[ -d /sys/firmware/devicetree ]] || command -v mlx-omarchy-info >/dev/null 2>&1); then
  IS_APPLE_SILICON=1
  echo "[+] Apple Silicon — preferring omarchy-mlx / MLX local path"
fi
echo "[i] RAM: ~${RAM_GB} GB"

echo
echo "System Agent options:"
echo "  1) Local-first OpenClaw (recommended)"
echo "  2) Lightweight local grokchat only (very weak hardware)"
echo "  3) Install official Grok Bot into the slot"
echo "  4) Free cloud LLM only (no local)"
read -r -p "Choice [1/2/3/4]: " CHOICE
CHOICE=${CHOICE:-1}

LOCAL_MODEL=""
LOCAL_URL=""
CLOUD_URL=""
CLOUD_KEY=""
CLOUD_MODEL=""
SLOT="local"

case "$CHOICE" in
  1)
    SLOT="local-openclaw"
    if [[ ${IS_APPLE_SILICON} -eq 1 ]]; then
      LOCAL_MODEL="mlx-community/Qwen3-4B-Instruct-2507-4bit"
      LOCAL_URL="http://127.0.0.1:8000/v1"
      echo "[+] Will use MLX model: ${LOCAL_MODEL}"
      echo "[i] Ensure omarchy-mlx / mlx-lm is installed for GPU path."
    else
      LOCAL_MODEL="qwen2.5:3b-instruct"
      LOCAL_URL="http://127.0.0.1:11434/v1"
      echo "[+] Will use Ollama model: ${LOCAL_MODEL}"
      if ! command -v ollama >/dev/null 2>&1; then
        echo "[i] Installing Ollama..."
        curl -fsSL https://ollama.com/install.sh | sh || true
      fi
    fi
    echo "[i] Installing OpenClaw..."
    curl -fsSL https://openclaw.ai/install.sh | bash || echo "[!] OpenClaw install failed — finish manually later."
    ;;
  2)
    SLOT="local-grokchat"
    echo "[i] Using lightweight grokchat. Run scripts/install-agent.sh if needed."
    ;;
  3)
    SLOT="grokbot"
    echo "[+] Installing official Grok Bot into the slot..."
    bash "${SCRIPT_DIR}/install-grokbot.sh" || true
    ;;
  4)
    SLOT="cloud"
    ;;
esac

# Optional free cloud fallback
echo
read -r -p "Add a free cloud LLM as fallback? (Groq / OpenRouter) [y/N]: " ADD_CLOUD
if [[ "${ADD_CLOUD,,}" == "y" ]]; then
  echo "  1) Groq (fast, no card, https://api.groq.com/openai/v1)"
  echo "  2) OpenRouter free models (https://openrouter.ai/api/v1)"
  read -r -p "Provider [1/2]: " CLOUD_CHOICE
  if [[ "${CLOUD_CHOICE}" == "2" ]]; then
    CLOUD_URL="https://openrouter.ai/api/v1"
    CLOUD_MODEL="openrouter/auto"
  else
    CLOUD_URL="https://api.groq.com/openai/v1"
    CLOUD_MODEL="openai/gpt-oss-120b"
  fi
  read -r -s -p "API key: " CLOUD_KEY
  echo
  echo "[+] Free cloud provider configured as fallback."
fi

# Write config
cat > "${CONFIG}" <<EOF
# grokOS System Agent Slot
SLOT=${SLOT}
IS_APPLE_SILICON=${IS_APPLE_SILICON}
LOCAL_MODEL=${LOCAL_MODEL}
LOCAL_URL=${LOCAL_URL}
CLOUD_URL=${CLOUD_URL}
CLOUD_MODEL=${CLOUD_MODEL}
CLOUD_KEY=${CLOUD_KEY}
# Priority: local first, then free cloud, then external app
PRIORITY=local,cloud,external
EOF

echo "[+] Config written: ${CONFIG}"

# Install grokOS skill into OpenClaw workspace
OPENCLAW_WS="${HOME}/.openclaw/workspace"
mkdir -p "${OPENCLAW_WS}/skills" 2>/dev/null || true
if [[ -f "${REPO_ROOT}/config/grokos-system-skill.md" ]]; then
  cp "${REPO_ROOT}/config/grokos-system-skill.md" "${OPENCLAW_WS}/skills/grokos.md"
  echo "[+] grokOS skill installed to OpenClaw workspace"
fi

# Install terminal interface and appctl
if [[ -f "${REPO_ROOT}/bin/sysagent" ]]; then
  cp "${REPO_ROOT}/bin/sysagent" "${GROKOS_BIN}/sysagent"
  chmod +x "${GROKOS_BIN}/sysagent"
  echo "[+] sysagent → ~/.local/bin/sysagent"
fi
if [[ -f "${REPO_ROOT}/bin/appctl" ]]; then
  cp "${REPO_ROOT}/bin/appctl" "${GROKOS_BIN}/appctl"
  chmod +x "${GROKOS_BIN}/appctl"
  echo "[+] appctl → ~/.local/bin/appctl"
fi
if [[ -f "${REPO_ROOT}/bin/grokchat" ]]; then
  cp "${REPO_ROOT}/bin/grokchat" "${GROKOS_BIN}/grokchat"
  chmod +x "${GROKOS_BIN}/grokchat"
  echo "[+] grokchat → ~/.local/bin/grokchat"
fi

# Helper CLI
cat > "${GROKOS_BIN}/grok-agent" << 'EOF'
#!/usr/bin/env bash
# grokOS System Agent slot controller
CONFIG="${HOME}/.config/grokos/system-agent.conf"
source "${CONFIG}" 2>/dev/null || true

local_up() {
  local url="${LOCAL_URL:-http://127.0.0.1:11434/v1}"
  curl -sf --max-time 2 "${url}/models" >/dev/null 2>&1
}

case "${1:-status}" in
  status)
    echo "Slot:        ${SLOT:-unknown}"
    echo "Local model: ${LOCAL_MODEL:-none}"
    echo "Local URL:   ${LOCAL_URL:-none}"
    echo "Cloud:       ${CLOUD_URL:-none}"
    if local_up; then echo "Local server: up"; else echo "Local server: down"; fi
    ;;
  use)
    case "${2}" in
      local)   sed -i 's/^SLOT=.*/SLOT=local/' "${CONFIG}" 2>/dev/null || echo "SLOT=local" >> "${CONFIG}"; echo "Switched to local" ;;
      cloud)   sed -i 's/^SLOT=.*/SLOT=cloud/' "${CONFIG}" 2>/dev/null || echo "SLOT=cloud" >> "${CONFIG}"; echo "Switched to cloud" ;;
      grokbot) sed -i 's/^SLOT=.*/SLOT=grokbot/' "${CONFIG}" 2>/dev/null || echo "SLOT=grokbot" >> "${CONFIG}"; echo "Switched to Grok Bot" ;;
      *) echo "Usage: grok-agent use {local|cloud|grokbot}" ;;
    esac
    ;;
  launch|start|"")
    case "${SLOT}" in
      grokbot) command -v grok-bot && exec grok-bot || echo "Grok Bot not installed" ;;
      *) command -v sysagent && exec sysagent || command -v openclaw && exec openclaw || command -v grokchat && exec grokchat || echo "No local agent found" ;;
    esac
    ;;
  *) echo "Usage: grok-agent {status|use|launch}" ;;
esac
EOF
chmod +x "${GROKOS_BIN}/grok-agent"

# Desktop entry
mkdir -p "${HOME}/.local/share/applications"
cat > "${HOME}/.local/share/applications/grokos-system-agent.desktop" <<EOF
[Desktop Entry]
Name=System Agent
Comment=grokOS integral agent — local LLM first
Exec=${GROKOS_BIN}/sysagent
Terminal=true
Type=Application
Categories=System;Utility;
Keywords=agent;grok;chat;ai;sysagent;
EOF

echo
echo "=== System Agent slot ready ==="
echo "Launch:  sysagent"
echo "         grok-agent launch"
echo "Status:  grok-agent status"
echo "Switch:  grok-agent use local|cloud|grokbot"
echo
echo "Priority: local LLM → free cloud → Grok Bot / other AI app"
echo "The agent is now a first-class part of the OS."
