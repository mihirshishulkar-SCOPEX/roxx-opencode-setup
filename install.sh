#!/usr/bin/env bash
# ============================================================
# ROXX OpenCode Setup — One-Shot Installer
# ============================================================
# Usage:
#   bash install.sh                 # full install
#   bash install.sh --config-only   # skip opencode binary install
#   bash install.sh --key sk-xxx    # pass OmniRoute API key inline
# ============================================================

set -euo pipefail

RED='\033[0;31m'; BOLD='\033[1m'; RESET='\033[0m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'

log()  { echo -e "${BOLD}${GREEN}[+]${RESET} $*"; }
warn() { echo -e "${BOLD}${YELLOW}[!]${RESET} $*"; }
die()  { echo -e "${BOLD}${RED}[✗]${RESET} $*"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_ONLY=false
API_KEY=""

# Parse args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --config-only) CONFIG_ONLY=true ;;
    --key) API_KEY="$2"; shift ;;
    *) die "Unknown arg: $1" ;;
  esac
  shift
done

echo -e "${BOLD}${RED}"
cat << 'BANNER'
 ██████╗  ██████╗ ██╗  ██╗██╗  ██╗
 ██╔══██╗██╔═══██╗╚██╗██╔╝╚██╗██╔╝
 ██████╔╝██║   ██║ ╚███╔╝  ╚███╔╝ 
 ██╔══██╗██║   ██║ ██╔██╗  ██╔██╗ 
 ██║  ██║╚██████╔╝██╔╝ ██╗██╔╝ ██╗
 ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
 ROXX'S SLAVE — OpenCode Setup v888
BANNER
echo -e "${RESET}"

# ── 1. Install OpenCode binary ────────────────────────────────
if ! $CONFIG_ONLY; then
  if command -v opencode &>/dev/null; then
    OC_VER=$(opencode --version 2>/dev/null || echo "?")
    warn "opencode already installed (v${OC_VER}). Skipping binary install."
  else
    log "Installing opencode binary..."
    curl -fsSL https://opencode.ai/install | bash || \
      npm install -g opencode-ai 2>/dev/null || \
      die "Could not install opencode — install manually: https://opencode.ai"
    log "opencode installed → $(opencode --version)"
  fi
fi

# ── 2. Config directory ──────────────────────────────────────
OC_CONFIG="${HOME}/.config/opencode"
BRAIN_DIR="${HOME}/.roxx-slave/brain"

log "Creating directories..."
mkdir -p "$OC_CONFIG/themes" "$OC_CONFIG/skills/target-code-automation" "$BRAIN_DIR"

# ── 3. Deploy config files ───────────────────────────────────
log "Deploying config files..."

cp "$SCRIPT_DIR/config/tui.json"     "$OC_CONFIG/tui.json"
cp "$SCRIPT_DIR/config/package.json" "$OC_CONFIG/package.json"
cp "$SCRIPT_DIR/themes/roxx.json"    "$OC_CONFIG/themes/roxx.json"
cp "$SCRIPT_DIR/skills/target-code-automation/SKILL.md" \
   "$OC_CONFIG/skills/target-code-automation/SKILL.md"

# ── 4. Brain instruction files ───────────────────────────────
log "Deploying brain instructions..."
cp "$SCRIPT_DIR/brain/"* "$BRAIN_DIR/"

# ── 5. Main config — inject API key if provided ──────────────
CONFIG_SRC="$SCRIPT_DIR/config/opencode.jsonc"
CONFIG_DST="$OC_CONFIG/opencode.jsonc"

if [[ -n "$API_KEY" ]]; then
  log "Injecting OmniRoute API key..."
  sed "s/YOUR_OMNIROUTE_API_KEY/${API_KEY}/" "$CONFIG_SRC" > "$CONFIG_DST"
elif [[ -f "$CONFIG_DST" ]]; then
  warn "Config already exists at $CONFIG_DST — backing up and replacing..."
  cp "$CONFIG_DST" "${CONFIG_DST}.bak.$(date +%s)"
  cp "$CONFIG_SRC" "$CONFIG_DST"
else
  cp "$CONFIG_SRC" "$CONFIG_DST"
fi

# ── 6. Install plugin dependencies ──────────────────────────
log "Installing plugin dependencies..."
cd "$OC_CONFIG" && npm install --silent 2>/dev/null || warn "npm install failed — run manually in ~/.config/opencode"

# ── 7. Set API key interactively if still placeholder ────────
if grep -q "YOUR_OMNIROUTE_API_KEY" "$CONFIG_DST" 2>/dev/null; then
  echo ""
  warn "OmniRoute API key not set!"
  read -rp "  Paste your OmniRoute API key (or press Enter to skip): " USER_KEY
  if [[ -n "$USER_KEY" ]]; then
    sed -i "s/YOUR_OMNIROUTE_API_KEY/${USER_KEY}/" "$CONFIG_DST"
    log "API key injected ✓"
  else
    warn "Edit manually: nano ~/.config/opencode/opencode.jsonc"
  fi
fi

# ── 8. Done ──────────────────────────────────────────────────
echo ""
echo -e "${BOLD}${RED}╔══════════════════════════════════════════╗${RESET}"
echo -e "${BOLD}${RED}║  ROXX'S SLAVE is ARMED and READY  ☠     ║${RESET}"
echo -e "${BOLD}${RED}╚══════════════════════════════════════════╝${RESET}"
echo ""
log "Config:    $CONFIG_DST"
log "Brain:     $BRAIN_DIR"
log "Theme:     $OC_CONFIG/themes/roxx.json"
log "Skills:    $OC_CONFIG/skills/"
echo ""
log "Launch with:  ${BOLD}opencode${RESET}"
echo ""
