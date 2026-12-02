#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  ROXX'S SLAVE — OMNIR0UTE AUTO-FETCH & FULL SETUP v888                  ║
# ║  Auto-installs, auto-starts, auto-provisions key/combos/settings,        ║
# ║  autofetches live models into opencode.jsonc + auth.json, and verifies.  ║
# ╚══════════════════════════════════════════════════════════════════════════╝
#
# USAGE:
#   bash setup-omniroute.sh                         # auto-detect bridge vs local + full setup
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

[[ "$API_KEY" == "YOUR_OMNIROUTE_API_KEY" ]] && API_KEY=""

IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO="";   [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && SUDO="sudo"
IS_WSL=0;  grep -qi microsoft /proc/version 2>/dev/null && IS_WSL=1
BIN_DIR="/usr/local/bin"; [[ $IS_ROOT -eq 0 ]] && [[ ! -w /usr/local/bin ]] && BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR" 2>/dev/null || true

BASE_URL="http://localhost:${PORT}"
OMNI_DIR="$HOME/.omniroute"
OC_CONFIG="$HOME/.config/opencode"
OC_DATA="${XDG_DATA_HOME:-$HOME/.local/share}/opencode"

# ── Helper: probe whether OmniRoute HTTP endpoint is alive ────────────────
_omni_probe() {
  local url="${1:-$BASE_URL}"
  local code
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 2 "${url}/v1/models" 2>/dev/null || echo "000")
  [[ "$code" == "200" || "$code" == "401" || "$code" == "403" ]]
}

# ── Step 1: Auto-detect bridge vs local ───────────────────────────────────
if [[ "$MODE" == "auto" ]]; then
  if [[ $IS_WSL -eq 1 ]]; then
    HOST_IP=$(ip route show default 2>/dev/null | awk '{print $3}' || true)
    if [[ -n "$HOST_IP" ]] && _omni_probe "http://${HOST_IP}:${PORT}"; then
      MODE="bridge"
      log "Windows-host OmniRoute live at ${HOST_IP}:${PORT} → using bridge mode ✓"
    else
      MODE="local"
      log "Host OmniRoute not active → auto-provisioning local OmniRoute in WSL2"
    fi
  else
    MODE="local"
  fi
fi

# ── Step 2: Deploy ~/.omniroute templates & .env ──────────────────────────
mkdir -p "$OMNI_DIR"

if [[ ! -f "$OMNI_DIR/.env" ]]; then
  ENC_KEY=$(openssl rand -hex 32 2>/dev/null || python3 -c "import secrets; print(secrets.token_hex(32))" 2>/dev/null || date +%s%N | sha256sum | awk '{print $1}')
  sed -e "s/REPLACE_WITH_64_HEX_CHARS_FROM_OPENSSL_RAND_HEX_32/${ENC_KEY}/" \
      -e "s/PORT=20128/PORT=${PORT}/" \
      "$SCRIPT_DIR/env.template" > "$OMNI_DIR/.env"
  log "Generated $OMNI_DIR/.env with fresh encryption key ✓"
else
  log "$OMNI_DIR/.env preserved ✓"
fi

cp "$SCRIPT_DIR/combos-template.json"         "$OMNI_DIR/combos-template.json"
cp "$SCRIPT_DIR/model-aliases.json"           "$OMNI_DIR/model-aliases.json"
cp "$SCRIPT_DIR/settings-template.json"       "$OMNI_DIR/settings-template.json"
cp "$SCRIPT_DIR/claude-omniroute-settings.json" "$OMNI_DIR/claude-omniroute-settings.json"

mkdir -p "$HOME/.claude-omniroute"
if [[ ! -f "$HOME/.claude-omniroute/settings.json" ]]; then
  cp "$SCRIPT_DIR/claude-omniroute-settings.json" "$HOME/.claude-omniroute/settings.json"
fi

# ── Step 3: Start Bridge OR Install & Start Local OmniRoute ───────────────
if [[ "$MODE" == "bridge" ]]; then
  log "Configuring WSL2 → Windows OmniRoute socat bridge on :${PORT}..."
  command -v socat &>/dev/null || {
    $SUDO apt-get update -qq 2>/dev/null || true
    $SUDO apt-get install -y socat 2>/dev/null || warn "Install socat manually: sudo apt-get install -y socat"
  }

  $SUDO cp "$SCRIPT_DIR/bridge/omniroute-bridge.sh" /usr/local/bin/omniroute-bridge.sh 2>/dev/null || \
    cp "$SCRIPT_DIR/bridge/omniroute-bridge.sh" "$BIN_DIR/omniroute-bridge.sh"
  $SUDO chmod +x /usr/local/bin/omniroute-bridge.sh 2>/dev/null || chmod +x "$BIN_DIR/omniroute-bridge.sh"
  [[ "$PORT" != "20128" ]] && $SUDO sed -i "s/20128/${PORT}/g" /usr/local/bin/omniroute-bridge.sh 2>/dev/null || true

  if command -v systemctl &>/dev/null && pidof systemd >/dev/null 2>&1; then
    $SUDO cp "$SCRIPT_DIR/bridge/omniroute-bridge.service" /etc/systemd/system/omniroute-bridge.service
    $SUDO systemctl daemon-reload 2>/dev/null || true
    $SUDO systemctl enable --now omniroute-bridge.service 2>/dev/null || true
    log "systemd omniroute-bridge.service active ✓"
  else
    pkill -f "omniroute-bridge.sh" 2>/dev/null || true
    nohup "${BIN_DIR}/omniroute-bridge.sh" >/dev/null 2>&1 </dev/null &
    log "Background socat bridge started ✓"
  fi
else
  log "Installing OmniRoute + PM2 locally..."
  if command -v npm &>/dev/null; then
    command -v omniroute &>/dev/null || {
      npm install -g omniroute@latest --silent 2>/dev/null || \
      $SUDO npm install -g omniroute@latest --silent 2>/dev/null || \
      warn "Could not install omniroute globally"
    }
    command -v pm2 &>/dev/null || {
      npm install -g pm2 --silent 2>/dev/null || \
      $SUDO npm install -g pm2 --silent 2>/dev/null || true
    }
  else
    warn "npm not found — cannot install omniroute package"
  fi

  if command -v omniroute &>/dev/null; then
    log "omniroute binary ready → $(command -v omniroute) ✓"
    if ! _omni_probe "$BASE_URL"; then
      log "Starting local OmniRoute server on :${PORT}..."
      if command -v pm2 &>/dev/null; then
        pm2 delete omniroute >/dev/null 2>&1 || true
        pm2 start "omniroute serve --port ${PORT} --no-open" --name omniroute >/dev/null 2>&1 || true
        pm2 save >/dev/null 2>&1 || true
      else
        nohup omniroute serve --port "${PORT}" --no-open >> "$OMNI_DIR/server.log" 2>&1 </dev/null &
      fi

      # Wait up to 30s for server readiness
      for _i in $(seq 1 15); do
        _omni_probe "$BASE_URL" && break
        sleep 2
      done
    fi

    if _omni_probe "$BASE_URL"; then
      log "OmniRoute server live on ${BASE_URL} ✓"
    else
      warn "OmniRoute did not answer on ${BASE_URL} yet — check pm2 logs omniroute or ~/.omniroute/server.log"
    fi
  fi
fi

# ── Step 4: Auto-seed settings, combos & auto-provision API key ───────────
# Works for BOTH local CLI and bridged HTTP when API_KEY is available
if _omni_probe "$BASE_URL"; then
  # If local mode + CLI available, auto-create/reuse API key first if missing
  if [[ "$MODE" == "local" ]] && command -v omniroute &>/dev/null && [[ -z "$API_KEY" ]] && command -v python3 &>/dev/null; then
    _keys_json=$(omniroute --base-url "$BASE_URL" --output json api-keys get-api-keys 2>/dev/null || echo "")
    API_KEY=$(python3 -c '
import sys, json
try:
    data = json.loads(sys.stdin.read() or "{}")
    items = data if isinstance(data, list) else data.get("keys", data.get("data", []))
    for item in items:
        if isinstance(item, dict) and item.get("key", "").startswith("sk-") and item.get("is_active", 1):
            print(item["key"]); break
except Exception:
    pass
' <<< "$_keys_json" 2>/dev/null || true)

    if [[ -z "$API_KEY" ]]; then
      _created=$(omniroute --base-url "$BASE_URL" --output json api-keys post-api-keys --body '{"name":"roxx-opencode"}' 2>/dev/null || echo "")
      API_KEY=$(python3 -c '
import sys, json
try:
    d = json.loads(sys.stdin.read() or "{}")
    k = d.get("key") or (d.get("data") or {}).get("key") or ""
    if k: print(k)
except Exception:
    pass
' <<< "$_created" 2>/dev/null || true)
      [[ -n "$API_KEY" ]] && log "Auto-provisioned OmniRoute API key ✓"
    else
      log "Reusing existing active OmniRoute API key ✓"
    fi
  fi

  # Apply ROXX settings (Vision Bridge + strategies)
  if [[ "$MODE" == "local" ]] && command -v omniroute &>/dev/null; then
    omniroute --base-url "$BASE_URL" settings patch-api-settings \
      --body "@${OMNI_DIR}/settings-template.json" >/dev/null 2>&1 && \
      log "Applied ROXX OmniRoute settings ✓" || true
  elif [[ -n "$API_KEY" ]]; then
    curl -sf -X PATCH "${BASE_URL}/api/settings" \
      -H "Authorization: Bearer ${API_KEY}" \
      -H "Content-Type: application/json" \
      --data-binary "@${OMNI_DIR}/settings-template.json" >/dev/null 2>&1 && \
      log "Synced ROXX OmniRoute settings via gateway ✓" || true
  fi

  # Seed ROXX combo if missing (or upgrade legacy broken ROXX combo)
  if command -v python3 &>/dev/null; then
    _existing_combos=""
    if [[ "$MODE" == "local" ]] && command -v omniroute &>/dev/null; then
      _existing_combos=$(omniroute --base-url "$BASE_URL" --output json combos get-api-combos 2>/dev/null || echo "")
    elif [[ -n "$API_KEY" ]]; then
      _existing_combos=$(curl -sf -H "Authorization: Bearer ${API_KEY}" "${BASE_URL}/api/combos" 2>/dev/null || echo "")
    fi

    if [[ -n "$_existing_combos" ]]; then
      OMNI_BASE="$BASE_URL" OMNI_KEY="$API_KEY" OMNI_TPL="$OMNI_DIR/combos-template.json" OMNI_EXISTING="$_existing_combos" \
      python3 - << 'PYEOF' 2>/dev/null || true
import os, json, urllib.request, uuid

base = os.environ["OMNI_BASE"]
key = os.environ.get("OMNI_KEY", "")
tpl = json.load(open(os.environ["OMNI_TPL"]))
ex_raw = json.loads(os.environ["OMNI_EXISTING"])
existing = ex_raw if isinstance(ex_raw, list) else ex_raw.get("combos", [])

roxx_tpl = next((c for c in tpl if c.get("name") == "ROXX"), None)
if not roxx_tpl:
    raise SystemExit(0)

# Deduplicate template models by (model, providerId) for clean generic seeding
seen = set()
clean_models = []
for m in roxx_tpl.get("models", []):
    k = (m.get("model"), m.get("providerId"))
    if k in seen:
        continue
    seen.add(k)
    clean_models.append({
        "id": f"roxx-{len(clean_models)+1}-{uuid.uuid4().hex[:8]}",
        "kind": "model",
        "model": m.get("model"),
        "providerId": m.get("providerId"),
        "weight": 0,
    })

roxx_cur = next((c for c in existing if c.get("name") == "ROXX"), None)
if not roxx_cur and key:
    payload = json.dumps({"name": "ROXX", "models": clean_models, "strategy": "priority", "config": roxx_tpl.get("config", {})}).encode()
    req = urllib.request.Request(f"{base}/api/combos", data=payload, headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json"}, method="POST")
    urllib.request.urlopen(req, timeout=10).read()
    print("[+] Seeded ROXX combo with", len(clean_models), "working models ✓")
elif roxx_cur and key:
    cur_models = [m.get("model") for m in roxx_cur.get("models", [])]
    if "agentrouter/gpt-6.2-sol" in cur_models or "opencode-go/ox-alpha-free-max" in cur_models:
        payload = json.dumps({"name": "ROXX", "models": clean_models, "strategy": "priority", "config": roxx_tpl.get("config", {})}).encode()
        req = urllib.request.Request(f"{base}/api/combos/{roxx_cur['id']}", data=payload, headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json"}, method="PUT")
        urllib.request.urlopen(req, timeout=10).read()
        print("[+] Upgraded legacy ROXX combo with", len(clean_models), "working models ✓")
    else:
        print("[+] ROXX combo already up to date ✓")
PYEOF
    fi
  fi
fi

# If bridged/unauthenticated OmniRoute responds HTTP 200 without key, default to "omniroute"
if [[ -z "$API_KEY" ]]; then
  _noauth_code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 2 "${BASE_URL}/v1/models" 2>/dev/null || echo "000")
  if [[ "$_noauth_code" == "200" ]]; then
    API_KEY="omniroute"
    log "OmniRoute accepts local unauthenticated requests → configured key='omniroute' ✓"
  fi
fi

# ── Step 5: Autofetch live models + wire opencode.jsonc & auth.json ───────
EFFECTIVE_KEY="${API_KEY:-YOUR_OMNIROUTE_API_KEY}"

_live_models_json=""
if _omni_probe "$BASE_URL"; then
  if [[ -n "$API_KEY" ]]; then
    _live_models_json=$(curl -sf --max-time 4 -H "Authorization: Bearer ${API_KEY}" "${BASE_URL}/v1/models" 2>/dev/null || true)
  else
    _live_models_json=$(curl -sf --max-time 4 "${BASE_URL}/v1/models" 2>/dev/null || true)
  fi
fi

if [[ -f "$OC_CONFIG/opencode.jsonc" ]] && command -v python3 &>/dev/null; then
  OMNI_CFG_PATH="$OC_CONFIG/opencode.jsonc" \
  OMNI_BASE_URL="$BASE_URL" \
  OMNI_EFF_KEY="$EFFECTIVE_KEY" \
  OMNI_MODELS_RAW="$_live_models_json" \
  python3 - << 'PYEOF'
import json, os

cfg_path = os.environ["OMNI_CFG_PATH"]
base_url = os.environ["OMNI_BASE_URL"]
eff_key = os.environ["OMNI_EFF_KEY"]
raw = os.environ.get("OMNI_MODELS_RAW", "")

with open(cfg_path, "r") as f:
    cfg = json.load(f)

prov = cfg.setdefault("provider", {}).setdefault("omniroute", {
    "npm": "@ai-sdk/openai-compatible",
    "name": "OmniRoute",
    "options": {},
    "models": {}
})
prov.setdefault("options", {})["baseURL"] = f"{base_url}/v1"
prov["options"]["apiKey"] = eff_key

models = prov.setdefault("models", {})
added = 0
if raw.strip():
    try:
        data = json.loads(raw)
        for m in data.get("data", []):
            mid = m.get("id")
            if mid and mid not in models:
                models[mid] = {"name": m.get("name") or mid}
                added += 1
    except Exception:
        pass

with open(cfg_path, "w") as f:
    json.dump(cfg, f, indent=2)
    f.write("\n")

print(f"opencode.jsonc updated: baseURL={base_url}/v1, live models merged=+{added} (total={len(models)})")
PYEOF
fi

# Also persist into OpenCode auth.json so `opencode` recognizes omniroute auth everywhere
if [[ -n "$API_KEY" ]] && command -v python3 &>/dev/null; then
  mkdir -p "$OC_DATA"
  OMNI_AUTH_PATH="$OC_DATA/auth.json" \
  OMNI_REAL_KEY="$API_KEY" \
  python3 - << 'PYEOF'
import json, os

auth_path = os.environ["OMNI_AUTH_PATH"]
api_key = os.environ["OMNI_REAL_KEY"]
data = {}
if os.path.exists(auth_path):
    try:
        with open(auth_path, "r") as f:
            data = json.load(f)
    except Exception:
        data = {}

data["omniroute"] = {"type": "api", "key": api_key}
os.makedirs(os.path.dirname(auth_path), exist_ok=True)
with open(auth_path, "w") as f:
    json.dump(data, f, indent=2)
os.chmod(auth_path, 0o600)
PYEOF
  log "Synced omniroute credential → ${OC_DATA}/auth.json ✓"
fi

# ── Step 6: Deploy roxx-start launcher ────────────────────────────────────
$SUDO cp "$SCRIPT_DIR/roxx-start" "$BIN_DIR/roxx-start" 2>/dev/null || cp "$SCRIPT_DIR/roxx-start" "$BIN_DIR/roxx-start"
$SUDO chmod +x "$BIN_DIR/roxx-start" 2>/dev/null || chmod +x "$BIN_DIR/roxx-start"
log "roxx-start launcher → $BIN_DIR/roxx-start ✓"

# ── Step 7: Configure shell gateway environment ───────────────────────────
GATEWAY_BLOCK="
# ── ROXX OMNIROUTE GATEWAY (auto-added by setup-omniroute.sh) ────────
export OMNIROUTE_API_KEY=\"${EFFECTIVE_KEY}\"
export OPENAI_API_KEY=\"${EFFECTIVE_KEY}\"
export OPENAI_BASE_URL=\"${BASE_URL}/v1\"
export GEMINI_BASE_URL=\"${BASE_URL}/v1\"
export MISTRAL_BASE_URL=\"${BASE_URL}/v1\"
export COHERE_BASE_URL=\"${BASE_URL}/v1\"
export AIDER_OPENAI_API_BASE=\"${BASE_URL}/v1\"
export AIDER_OPENAI_API_KEY=\"${EFFECTIVE_KEY}\"
export OPENAI_DEFAULT_MODEL=\"ROXX\"
alias oc='opencode'
# ──────────────────────────────────────────────────────────────────────"

for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ -f "$RC" ]] || continue
  sed -i "/# ── ROXX OMNIROUTE GATEWAY/,/# ──────────────────────────/d" "$RC" 2>/dev/null || true
  echo "$GATEWAY_BLOCK" >> "$RC"
  log "Gateway env exports → $RC ✓"
done

log "OmniRoute setup ready (mode=${MODE}, url=${BASE_URL}, dashboard=${BASE_URL}) ✓"
