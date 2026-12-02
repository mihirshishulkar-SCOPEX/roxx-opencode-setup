#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  ROXX'S SLAVE — OMNIR0UTE SETUP & GATEWAY INSTALLER v888                ║
# ║  Installs OmniRoute + PM2 / WSL2 socat bridge + CLI gateway routing      ║
# ╚══════════════════════════════════════════════════════════════════════════╝
#
# USAGE:
#   bash setup-omniroute.sh                         # auto-detect WSL bridge vs local
#   bash setup-omniroute.sh --mode local            # install & run omniroute locally via pm2
#   bash setup-omniroute.sh --mode bridge           # install WSL2 -> Windows socat bridge
#   bash setup-omniroute.sh --key sk-YOUR_KEY       # inject OmniRoute API key
#   bash setup-omniroute.sh --port 20128            # custom port (default: 20128)
# ═══════════════════════════════════════════════════════════════════════════

set -euo pipefail

R=$'\e[0;31m'; BR=$'\e[1;31m'; G=$'\e[0;32m'; BG=$'\e[1;32m'
Y=$'\e[0;33m'; BY=$'\e[1;33m'; W=$'\e[1;37m'; DM=$'\e[2m'; NC=$'\e[0m'; BD=$'\e[1m'

log()  { printf "${BG}[+]${NC} %s\n" "$*"; }
warn() { printf "${BY}[!]${NC} %s\n" "$*"; }
die()  { printf "${BR}[✗]${NC} %s\n" "$*"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="auto"
PORT="20128"
API_KEY="${OMNIROUTE_API_KEY:-}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode) MODE="${2:-auto}"; shift ;;
    --port) PORT="${2:-20128}"; shift ;;
    --key)  API_KEY="${2:-}"; shift ;;
    *) warn "Unknown arg: $1" ;;
  esac
  shift
done

IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO="";   [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && SUDO="sudo"
IS_WSL=0;  grep -qi microsoft /proc/version 2>/dev/null && IS_WSL=1
BIN_DIR="/usr/local/bin"; [[ $IS_ROOT -eq 0 ]] && [[ ! -w /usr/local/bin ]] && BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR" 2>/dev/null || true

# ── Detect mode automatically if auto ─────────────────────────────────────
if [[ "$MODE" == "auto" ]]; then
  if [[ $IS_WSL -eq 1 ]]; then
    HOST_IP=$(ip route show default 2>/dev/null | awk '{print $3}' || true)
    if [[ -n "$HOST_IP" ]] && curl -sf --max-time 2 "http://${HOST_IP}:${PORT}/v1/models" >/dev/null 2>&1; then
      MODE="bridge"
      log "Detected Windows-host OmniRoute on ${HOST_IP}:${PORT} → using bridge mode"
    else
      MODE="local"
      log "WSL2 detected but no host OmniRoute reachable → installing local OmniRoute"
    fi
  else
    MODE="local"
  fi
fi

# ── Step 1: Deploy OmniRoute config dir & templates ───────────────────────
OMNI_DIR="$HOME/.omniroute"
mkdir -p "$OMNI_DIR"

if [[ ! -f "$OMNI_DIR/.env" ]]; then
  ENC_KEY=$(openssl rand -hex 32 2>/dev/null || python3 -c "import secrets; print(secrets.token_hex(32))" 2>/dev/null || date +%s%N | sha256sum | awk '{print $1}')
  sed -e "s/REPLACE_WITH_64_HEX_CHARS_FROM_OPENSSL_RAND_HEX_32/${ENC_KEY}/" \
      -e "s/PORT=20128/PORT=${PORT}/" \
      "$SCRIPT_DIR/env.template" > "$OMNI_DIR/.env"
  log "Generated $OMNI_DIR/.env with fresh encryption key ✓"
else
  log "$OMNI_DIR/.env already exists — preserved ✓"
fi

# Copy sanitized reference templates
cp "$SCRIPT_DIR/combos-template.json"         "$OMNI_DIR/combos-template.json"
cp "$SCRIPT_DIR/model-aliases.json"           "$OMNI_DIR/model-aliases.json"
cp "$SCRIPT_DIR/settings-template.json"       "$OMNI_DIR/settings-template.json"
cp "$SCRIPT_DIR/claude-omniroute-settings.json" "$OMNI_DIR/claude-omniroute-settings.json"
log "OmniRoute templates (combos, aliases, settings, claude profile) → $OMNI_DIR/ ✓"

# Deploy Claude-via-OmniRoute profile if missing
mkdir -p "$HOME/.claude-omniroute"
if [[ ! -f "$HOME/.claude-omniroute/settings.json" ]]; then
  cp "$SCRIPT_DIR/claude-omniroute-settings.json" "$HOME/.claude-omniroute/settings.json"
  log "Claude OmniRoute settings → ~/.claude-omniroute/settings.json ✓"
fi

# ── Step 2: Bridge mode OR Local server mode ──────────────────────────────
if [[ "$MODE" == "bridge" ]]; then
  log "Setting up WSL2 → Windows OmniRoute socat bridge on :${PORT}..."
  command -v socat &>/dev/null || {
    $SUDO apt-get update -qq 2>/dev/null || true
    $SUDO apt-get install -y socat 2>/dev/null || warn "Install socat manually: sudo apt-get install -y socat"
  }

  $SUDO cp "$SCRIPT_DIR/bridge/omniroute-bridge.sh" /usr/local/bin/omniroute-bridge.sh 2>/dev/null || \
    cp "$SCRIPT_DIR/bridge/omniroute-bridge.sh" "$BIN_DIR/omniroute-bridge.sh"
  $SUDO chmod +x /usr/local/bin/omniroute-bridge.sh 2>/dev/null || chmod +x "$BIN_DIR/omniroute-bridge.sh"
  if [[ "$PORT" != "20128" ]]; then
    $SUDO sed -i "s/20128/${PORT}/g" /usr/local/bin/omniroute-bridge.sh 2>/dev/null || true
  fi

  if command -v systemctl &>/dev/null && pidof systemd >/dev/null 2>&1; then
    $SUDO cp "$SCRIPT_DIR/bridge/omniroute-bridge.service" /etc/systemd/system/omniroute-bridge.service
    $SUDO systemctl daemon-reload
    $SUDO systemctl enable --now omniroute-bridge.service
    log "systemd omniroute-bridge.service enabled & started ✓"
  else
    warn "systemd not active — start bridge manually: nohup /usr/local/bin/omniroute-bridge.sh &"
  fi

  # Point opencode.jsonc omniroute baseURL to localhost when bridged, or Windows HOST_IP
  HOST_IP=$(ip route show default 2>/dev/null | awk '{print $3}' || echo "127.0.0.1")
  log "Bridge forwards localhost:${PORT} ↔ ${HOST_IP}:${PORT} ✓"
else
  log "Installing OmniRoute + PM2 locally..."
  if ! command -v npm &>/dev/null; then
    warn "npm not found — skipping npm install -g omniroute pm2"
  else
    command -v omniroute &>/dev/null || npm install -g omniroute@latest 2>/dev/null || \
      $SUDO npm install -g omniroute@latest 2>/dev/null || warn "Failed to install omniroute globally"
    command -v pm2 &>/dev/null || npm install -g pm2 2>/dev/null || \
      $SUDO npm install -g pm2 2>/dev/null || warn "Failed to install pm2 globally"

    if command -v omniroute &>/dev/null; then
      log "omniroute installed → $(command -v omniroute) ✓"
      if command -v pm2 &>/dev/null; then
        pm2 delete omniroute 2>/dev/null || true
        pm2 start "omniroute serve --port ${PORT} --no-open" --name omniroute 2>/dev/null || true
        pm2 save 2>/dev/null || true
        log "OmniRoute started under PM2 on :${PORT} ✓"
      fi
    fi
  fi
fi

# ── Step 3: Deploy roxx-start launcher ────────────────────────────────────
$SUDO cp "$SCRIPT_DIR/roxx-start" "$BIN_DIR/roxx-start" 2>/dev/null || cp "$SCRIPT_DIR/roxx-start" "$BIN_DIR/roxx-start"
$SUDO chmod +x "$BIN_DIR/roxx-start" 2>/dev/null || chmod +x "$BIN_DIR/roxx-start"
log "roxx-start launcher → $BIN_DIR/roxx-start ✓"

# ── Step 4: Configure shell gateway environment ───────────────────────────
GATEWAY_KEY="${API_KEY:-YOUR_OMNIROUTE_API_KEY}"
GATEWAY_BLOCK="
# ── ROXX OMNIROUTE GATEWAY (auto-added by setup-omniroute.sh) ────────
export OMNIROUTE_API_KEY=\"${GATEWAY_KEY}\"
export OPENAI_API_KEY=\"${GATEWAY_KEY}\"
export OPENAI_BASE_URL=\"http://localhost:${PORT}/v1\"
export GEMINI_BASE_URL=\"http://localhost:${PORT}/v1\"
export MISTRAL_BASE_URL=\"http://localhost:${PORT}/v1\"
export COHERE_BASE_URL=\"http://localhost:${PORT}/v1\"
export AIDER_OPENAI_API_BASE=\"http://localhost:${PORT}/v1\"
export AIDER_OPENAI_API_KEY=\"${GATEWAY_KEY}\"
export OPENAI_DEFAULT_MODEL=\"ROXX\"
alias oc='opencode'
# ──────────────────────────────────────────────────────────────────────"

for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ -f "$RC" ]] || continue
  sed -i "/# ── ROXX OMNIROUTE GATEWAY/,/# ──────────────────────────/d" "$RC" 2>/dev/null || true
  echo "$GATEWAY_BLOCK" >> "$RC"
  log "Gateway env exports → $RC ✓"
done

log "OmniRoute setup complete (mode: ${MODE}, port: ${PORT}, dashboard: http://localhost:${PORT}) ✓"
