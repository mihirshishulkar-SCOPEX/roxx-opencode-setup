#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  ROXX'S SLAVE — MEGA INSTALLER v888 ABYSS                               ║
# ║  NUKE old setup → replenish fresh. One command. Full autonomy.           ║
# ╚══════════════════════════════════════════════════════════════════════════╝
#
# USAGE:
#   bash install.sh                      # nuke old + full fresh install (incl. OmniRoute)
#   bash install.sh --key sk-YOURKEY     # nuke + install, inject key inline
#   bash install.sh --config-only        # skip opencode binary download
#   bash install.sh --no-nuke            # skip wipe (append/overwrite only)
#   bash install.sh --no-omniroute       # skip OmniRoute gateway install
#   bash install.sh --omni-mode local    # force local OmniRoute server (auto|local|bridge)
#   bash install.sh --config-only --key sk-YOURKEY
#
# WHAT IT INSTALLS:
#   ├── opencode binary (v1.19+)         → /usr/local/bin/opencode (or ~/.local/bin)
#   ├── opencode config                  → ~/.config/opencode/opencode.jsonc
#   ├── ROXX theme                       → ~/.config/opencode/themes/roxx.json
#   ├── target-code-automation skill     → ~/.config/opencode/skills/
#   ├── plugin deps (@opencode-ai/plugin)→ ~/.config/opencode/node_modules/
#   ├── omniroute gateway + bridge/pm2   → ~/.omniroute/ + omniroute-bridge + roxx-start
#   ├── brain instructions (5 files)     → ~/.roxx-slave/brain/
#   ├── roxx-banner (boot animation)     → ~/.roxx-slave/scripts/roxx-banner
#   ├── roxx-healer (auto-fix broken tools) → ~/.roxx-slave/scripts/roxx-healer.sh
#   ├── hunt.sh (25-phase engine)        → ~/.roxx-slave/scripts/hunt.sh
#   ├── opencode interceptor wrapper     → /usr/local/bin/opencode (or ~/.local/bin)
#   ├── shell aliases & gateway env      → ~/.bashrc / ~/.zshrc
#   └── findings directory               → ~/findings/{critical,high,medium,recon,chains}
# ═══════════════════════════════════════════════════════════════════════════

set -euo pipefail

# ── Colors ────────────────────────────────────────────────────────────────
R=$'\e[0;31m'; BR=$'\e[1;31m'; G=$'\e[0;32m'; BG=$'\e[1;32m'
Y=$'\e[0;33m'; BY=$'\e[1;33m'; W=$'\e[1;37m'; DM=$'\e[2m'; NC=$'\e[0m'; BD=$'\e[1m'

log()  { printf "${BG}[+]${NC} %s\n" "$*"; }
warn() { printf "${BY}[!]${NC} %s\n" "$*"; }
die()  { printf "${BR}[✗]${NC} %s\n" "$*"; exit 1; }
step() { printf "\n${BD}${BR}══ %s ══${NC}\n" "$*"; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_ONLY=false
API_KEY=""
DO_NUKE=true
INSTALL_OMNIROUTE=true
OMNI_MODE="auto"
OMNI_PORT="20128"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --config-only)  CONFIG_ONLY=true ;;
    --no-nuke)      DO_NUKE=false ;;
    --no-omniroute) INSTALL_OMNIROUTE=false ;;
    --omni-mode)    OMNI_MODE="${2:-auto}"; shift ;;
    --omni-port)    OMNI_PORT="${2:-20128}"; shift ;;
    --key)          API_KEY="${2:-}"; shift ;;
    -h|--help)
      grep '^# ' "$0" | sed 's/^# //' | head -32
      exit 0 ;;
    *) warn "Unknown arg: $1" ;;
  esac
  shift
done

# ── Detect environment ────────────────────────────────────────────────────
IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO="";   [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && SUDO="sudo"
BIN_DIR="/usr/local/bin"
[[ $IS_ROOT -eq 0 ]] && BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR" 2>/dev/null || true

# ── Paths (defined early so nuke can use them) ───────────────────────────
OC_CONFIG="$HOME/.config/opencode"
SLAVE_DIR="$HOME/.roxx-slave"
BRAIN_DIR="$SLAVE_DIR/brain"
SCRIPTS_DIR="$SLAVE_DIR/scripts"
FINDINGS_DIR="$HOME/findings"
AGENTS_DIR="$HOME/.agents"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 0 — NUKE OLD SETUP
# ═══════════════════════════════════════════════════════════════════════════
nuke_old() {
  printf "\n${BD}${BR}══ STEP 0 — NUKING OLD SETUP ══${NC}\n"

  # OpenCode config (keep node_modules to avoid re-dl, wipe everything else)
  rm -f  "$OC_CONFIG/opencode.jsonc" \
         "$OC_CONFIG/opencode.jsonc.bak."* \
         "$OC_CONFIG/tui.json" \
         "$OC_CONFIG/package.json" \
         "$OC_CONFIG/package-lock.json"
  rm -rf "$OC_CONFIG/themes" \
         "$OC_CONFIG/skills" \
         "$OC_CONFIG/node_modules"
  printf "${BG}[+]${NC} opencode config wiped\n"

  # Brain
  rm -rf "$BRAIN_DIR"
  printf "${BG}[+]${NC} brain/ wiped\n"

  # Scripts
  rm -f "$SCRIPTS_DIR/roxx-banner" \
        "$SCRIPTS_DIR/roxx-banner.sh" \
        "$SCRIPTS_DIR/roxx-healer.sh" \
        "$SCRIPTS_DIR/hunt.sh" \
        "$SCRIPTS_DIR/iot-hunt.sh" \
        "$SCRIPTS_DIR/opencode-wrapper.sh"
  printf "${BG}[+]${NC} scripts/ wiped\n"

  # Agent skills + rules
  rm -rf "$AGENTS_DIR/skills" "$AGENTS_DIR/rules"
  rm -f  "$AGENTS_DIR/AGENTS.md" "$AGENTS_DIR/skills.json"
  printf "${BG}[+]${NC} ~/.agents/ wiped\n"

  # Home MDs
  rm -f "$HOME/CLAUDE.md" "$HOME/CLAUDE1.md" "$HOME/OC.md" \
        "$HOME/MASTER_PROMPT.md" "$HOME/HUNT_CHECKLIST.md" "$HOME/AGENTS.md"
  printf "${BG}[+]${NC} home MDs wiped\n"

  # Antigravity rule
  rm -f "/root/.gemini/config/rules/roxx-core.md" \
        "$HOME/.config/antigravity/rules/roxx-core.md" 2>/dev/null || true
  printf "${BG}[+]${NC} antigravity rule wiped\n"

  # System-wide banner + old wrappers + roxx-start + omniroute bridge
  rm -f /usr/local/bin/roxx-banner \
        "$HOME/.local/bin/roxx-banner" \
        /usr/local/bin/opencode \
        "$HOME/.local/bin/opencode" \
        /usr/local/bin/roxx-start \
        "$HOME/.local/bin/roxx-start" \
        /usr/local/bin/omniroute-bridge.sh 2>/dev/null || true
  if command -v systemctl &>/dev/null && systemctl list-unit-files omniroute-bridge.service &>/dev/null; then
    $SUDO systemctl stop omniroute-bridge.service 2>/dev/null || true
    $SUDO systemctl disable omniroute-bridge.service 2>/dev/null || true
    $SUDO rm -f /etc/systemd/system/omniroute-bridge.service 2>/dev/null || true
  fi
  printf "${BG}[+]${NC} system binaries + omniroute bridge wiped\n"

  # Custom tools source (keep binaries, only wipe source/scripts)
  rm -f "$HOME/tools/roxxproxy/main.go" \
        "$HOME/tools/roxxproxy/go.mod" \
        "$HOME/tools/roxxproxy/start.sh" \
        "$HOME/tools/account-pool/roxxpool.py" \
        "$HOME/tools/h1_targets.py"
  printf "${BG}[+]${NC} custom tools source wiped\n"

  # Network scripts
  rm -f "$HOME/ip_rotator.sh" \
        "$HOME/tor_rotator_v2.sh" \
        "$HOME/tor_rotate_daemon.sh" \
        "$HOME/tor_rotate.sh"
  printf "${BG}[+]${NC} network scripts wiped\n"

  # Tool configs (non-sensitive only — never wipe provider-config with real keys)
  rm -f "$HOME/.config/nuclei/config.yaml" \
        "$HOME/.config/httpx/config.yaml" \
        "$HOME/.config/katana/config.yaml" \
        "$HOME/.config/katana/field-config.yaml" \
        "$HOME/.config/katana/form-config.yaml"
  printf "${BG}[+]${NC} tool configs wiped\n"

  # Strip old ROXX alias + OmniRoute gateway blocks from shell RCs
  for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
    [[ -f "$RC" ]] || continue
    # Remove everything between our block markers
    sed -i "/# ── ROXX'S SLAVE — aliases/,/# ──────────────────────────/d" "$RC" 2>/dev/null || true
    sed -i "/# ── ROXX OMNIROUTE GATEWAY/,/# ──────────────────────────/d" "$RC" 2>/dev/null || true
    sed -i "/alias hunt=/d; /alias roxx-heal=/d; /alias roxx-banner=/d" "$RC" 2>/dev/null || true
    sed -i "/alias iot-hunt=/d; /alias rotate-ip=/d; /alias tor-rotate=/d; /alias oc=/d" "$RC" 2>/dev/null || true
    sed -i "/export OPENCODE_THEME=roxx/d" "$RC" 2>/dev/null || true
  done
  printf "${BG}[+]${NC} old shell aliases + gateway env stripped\n"

  printf "${BG}[✓]${NC} ${BD}Old setup fully nuked — installing fresh below...${NC}\n"
}

if $DO_NUKE; then
  nuke_old
else
  warn "--no-nuke: skipping wipe, overwriting in place"
fi

# ── Banner ────────────────────────────────────────────────────────────────
clear 2>/dev/null || true
printf "${BR}"
cat << 'BANNER'
 ██████╗  ██████╗ ██╗  ██╗██╗  ██╗
 ██╔══██╗██╔═══██╗╚██╗██╔╝╚██╗██╔╝
 ██████╔╝██║   ██║ ╚███╔╝  ╚███╔╝ 
 ██╔══██╗██║   ██║ ██╔██╗  ██╔██╗ 
 ██║  ██║╚██████╔╝██╔╝ ██╗██╔╝ ██╗
 ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
BANNER
printf "${NC}"
printf "${DM}${W}  ROXX'S SLAVE — OpenCode Mega Installer v888 ABYSS${NC}\n"
printf "${DM}${R}  ─────────────────────────────────────────────────${NC}\n\n"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 1 — DEPENDENCIES (node, npm, curl)
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 1 — Checking dependencies"

_need_node() {
  node --version &>/dev/null && npm --version &>/dev/null && return 0
  warn "Node.js not found — installing..."
  # Try nvm first (cleanest)
  if ! command -v nvm &>/dev/null; then
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash &>/dev/null || true
    export NVM_DIR="$HOME/.nvm"
    # shellcheck disable=SC1090
    [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh" 2>/dev/null || true
  fi
  if command -v nvm &>/dev/null 2>/dev/null; then
    nvm install --lts &>/dev/null && nvm use --lts &>/dev/null
    log "Node.js $(node --version) installed via nvm"
    return 0
  fi
  # Fallback: apt/pkg
  $SUDO apt-get install -y nodejs npm &>/dev/null 2>&1 || \
  $SUDO pacman -S --noconfirm nodejs npm &>/dev/null 2>&1 || \
  $SUDO dnf install -y nodejs npm &>/dev/null 2>&1 || \
  die "Cannot install Node.js — install it manually: https://nodejs.org"
  log "Node.js $(node --version) installed"
}

command -v curl &>/dev/null || { $SUDO apt-get install -y curl 2>/dev/null || die "curl required"; }
_need_node
log "curl  ✓  node $(node --version)  ✓  npm $(npm --version) ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 2 — INSTALL OPENCODE BINARY
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 2 — OpenCode binary"

if $CONFIG_ONLY; then
  warn "--config-only: skipping binary install"
elif command -v opencode &>/dev/null && opencode --version &>/dev/null 2>&1; then
  OC_VER=$(opencode --version 2>/dev/null || echo "?")
  log "opencode already installed (v${OC_VER}) — skipping"
else
  log "Downloading opencode..."
  # Method 1: official installer
  if curl -fsSL --max-time 30 https://opencode.ai/install | bash 2>/dev/null; then
    log "Installed via opencode.ai/install"
  # Method 2: npm global
  elif npm install -g opencode-ai 2>/dev/null; then
    log "Installed via npm"
  else
    die "Could not install opencode binary. Install manually: https://opencode.ai"
  fi
  log "opencode $(opencode --version 2>/dev/null) ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 3 — DIRECTORIES
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 3 — Creating directory structure"

mkdir -p \
  "$OC_CONFIG/themes" \
  "$OC_CONFIG/skills/target-code-automation" \
  "$BRAIN_DIR" \
  "$SCRIPTS_DIR" \
  "$FINDINGS_DIR"/{critical,high,medium,recon,chains,js,params,screenshots}

log "Directories created ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 4 — OPENCODE CONFIG
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 4 — Deploying OpenCode config"

cp "$SCRIPT_DIR/config/tui.json"  "$OC_CONFIG/tui.json"
cp "$SCRIPT_DIR/config/package.json" "$OC_CONFIG/package.json"
log "tui.json + package.json ✓"

# Inject API key into main config
if [[ -n "$API_KEY" ]]; then
  sed "s/YOUR_OMNIROUTE_API_KEY/${API_KEY}/" \
    "$SCRIPT_DIR/config/opencode.jsonc" > "$OC_CONFIG/opencode.jsonc"
  log "opencode.jsonc deployed + API key injected ✓"
else
  cp "$SCRIPT_DIR/config/opencode.jsonc" "$OC_CONFIG/opencode.jsonc"
  log "opencode.jsonc deployed ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 5 — THEME
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 5 — ROXX theme"
cp "$SCRIPT_DIR/themes/roxx.json" "$OC_CONFIG/themes/roxx.json"
log "ROXX dark-red theme deployed ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 6 — SKILLS
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 6 — Skills"
cp "$SCRIPT_DIR/skills/target-code-automation/SKILL.md" \
   "$OC_CONFIG/skills/target-code-automation/SKILL.md"
log "target-code-automation skill deployed ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 7 — BRAIN INSTRUCTIONS
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 7 — Brain instruction files"
cp "$SCRIPT_DIR/brain/AGENTS.md"       "$BRAIN_DIR/AGENTS.md"
cp "$SCRIPT_DIR/brain/OC.md"           "$BRAIN_DIR/OC.md"
cp "$SCRIPT_DIR/brain/CLAUDE.md"       "$BRAIN_DIR/CLAUDE.md"
cp "$SCRIPT_DIR/brain/CLAUDE1.md"      "$BRAIN_DIR/CLAUDE1.md"
cp "$SCRIPT_DIR/brain/MASTER_PROMPT.md" "$BRAIN_DIR/MASTER_PROMPT.md"
log "5 brain files deployed to $BRAIN_DIR ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 8 — SCRIPTS (banner, healer, hunt engine)
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 8 — Scripts (banner, healer, hunt engine)"

cp "$SCRIPT_DIR/scripts/roxx-banner"    "$SCRIPTS_DIR/roxx-banner"
cp "$SCRIPT_DIR/scripts/roxx-healer.sh" "$SCRIPTS_DIR/roxx-healer.sh"
cp "$SCRIPT_DIR/scripts/hunt.sh"        "$SCRIPTS_DIR/hunt.sh"
chmod +x "$SCRIPTS_DIR/roxx-banner" "$SCRIPTS_DIR/roxx-healer.sh" "$SCRIPTS_DIR/hunt.sh"

# Install banner system-wide so opencode wrapper finds it
if [[ $IS_ROOT -eq 1 ]] || { [[ -w /usr/local/bin ]] 2>/dev/null; }; then
  cp "$SCRIPTS_DIR/roxx-banner" /usr/local/bin/roxx-banner
  chmod +x /usr/local/bin/roxx-banner
  log "roxx-banner → /usr/local/bin/roxx-banner ✓"
else
  cp "$SCRIPTS_DIR/roxx-banner" "$HOME/.local/bin/roxx-banner"
  chmod +x "$HOME/.local/bin/roxx-banner"
  log "roxx-banner → $HOME/.local/bin/roxx-banner ✓"
fi

log "hunt.sh (25-phase engine) ✓"
log "roxx-healer.sh (mega auto-healer) ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 9 — OPENCODE INTERCEPTOR WRAPPER
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 9 — OpenCode interceptor wrapper"

# Find the real opencode binary (not a wrapper)
REAL_OC=""
for _c in \
  "$HOME/.opencode/bin/opencode" \
  "/root/.opencode/bin/opencode" \
  "$(which opencode 2>/dev/null || true)"; do
  [[ -f "$_c" && -x "$_c" ]] || continue
  head -1 "$_c" 2>/dev/null | grep -qiE "roxx|interceptor" && continue
  REAL_OC="$_c" && break
done

if [[ -n "$REAL_OC" ]]; then
  WRAPPER_DST="$BIN_DIR/opencode"
  # Backup existing wrapper if it exists
  [[ -f "$WRAPPER_DST" ]] && cp "$WRAPPER_DST" "${WRAPPER_DST}.bak.$(date +%s)" 2>/dev/null || true
  cp "$SCRIPT_DIR/scripts/opencode-wrapper.sh" "$WRAPPER_DST"
  chmod +x "$WRAPPER_DST"
  log "Interceptor wrapper → $WRAPPER_DST ✓"
  log "Real binary → $REAL_OC"
else
  warn "Real opencode binary not found — wrapper skipped (banner won't autoload)"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 10 — PLUGIN DEPENDENCIES
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 10 — Plugin dependencies"
cd "$OC_CONFIG"
npm install --silent 2>/dev/null && log "@opencode-ai/plugin installed ✓" || \
  warn "npm install failed — run manually: cd ~/.config/opencode && npm install"
cd - &>/dev/null

# ═══════════════════════════════════════════════════════════════════════════
# STEP 11 — SHELL ALIASES
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 11 — Shell aliases"

ALIASES_BLOCK="
# ── ROXX'S SLAVE — aliases (auto-added by installer) ──────────────────
alias hunt='bash \$HOME/.roxx-slave/scripts/hunt.sh'
alias roxx-heal='bash \$HOME/.roxx-slave/scripts/roxx-healer.sh'
alias roxx-banner='bash \$HOME/.roxx-slave/scripts/roxx-banner'
export PATH=\"\$PATH:\$HOME/.local/bin:\$HOME/go/bin:/usr/local/go/bin:/root/go/bin\"
export OPENCODE_THEME=roxx
# ──────────────────────────────────────────────────────────────────────"

for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ -f "$RC" ]] || continue
  if ! grep -q "ROXX'S SLAVE — aliases" "$RC" 2>/dev/null; then
    echo "$ALIASES_BLOCK" >> "$RC"
    log "Aliases added to $RC ✓"
  else
    log "$RC already has aliases ✓"
  fi
done

# ═══════════════════════════════════════════════════════════════════════════
# STEP 12 — API KEY (interactive prompt if not set)
# ═══════════════════════════════════════════════════════════════════════════
if grep -q "YOUR_OMNIROUTE_API_KEY" "$OC_CONFIG/opencode.jsonc" 2>/dev/null; then
  step "STEP 12 — OmniRoute API Key"
  printf "\n  ${BY}Your OmniRoute API key is needed for the ROXX model provider.${NC}\n"
  printf "  Get it from your OmniRoute dashboard.\n\n"
  read -rp "  Paste API key (or press Enter to skip + edit manually later): " USER_KEY
  if [[ -n "${USER_KEY:-}" ]]; then
    API_KEY="$USER_KEY"
    sed -i "s/YOUR_OMNIROUTE_API_KEY/${USER_KEY}/" "$OC_CONFIG/opencode.jsonc"
    log "API key injected ✓"
  else
    warn "Skipped — edit manually: nano ~/.config/opencode/opencode.jsonc"
  fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP A — ANTIGRAVITY AGENT SKILLS (~/.agents/)
# ═══════════════════════════════════════════════════════════════════════════
if [[ -d "$SCRIPT_DIR/agents" ]]; then
  step "BONUS A — Antigravity agent skills + rules"
  AGENTS_DIR="$HOME/.agents"
  mkdir -p "$AGENTS_DIR/skills/devil-core" \
           "$AGENTS_DIR/skills/report-writer" \
           "$AGENTS_DIR/skills/script-writer" \
           "$AGENTS_DIR/skills/caveman" \
           "$AGENTS_DIR/rules"

  cp "$SCRIPT_DIR/agents/AGENTS.md"                              "$AGENTS_DIR/AGENTS.md"
  cp "$SCRIPT_DIR/agents/skills.json"                            "$AGENTS_DIR/skills.json"
  cp "$SCRIPT_DIR/agents/rules/roxx-workspace.md"                "$AGENTS_DIR/rules/roxx-workspace.md"
  cp "$SCRIPT_DIR/agents/skills/devil-core/SKILL.md"             "$AGENTS_DIR/skills/devil-core/SKILL.md"
  cp "$SCRIPT_DIR/agents/skills/report-writer/SKILL.md"          "$AGENTS_DIR/skills/report-writer/SKILL.md"
  cp "$SCRIPT_DIR/agents/skills/script-writer/SKILL.md"          "$AGENTS_DIR/skills/script-writer/SKILL.md"
  cp "$SCRIPT_DIR/agents/skills/caveman/SKILL.md"                "$AGENTS_DIR/skills/caveman/SKILL.md"
  cp "$SCRIPT_DIR/agents/skills/devil-modules/"* "$AGENTS_DIR/skills/" 2>/dev/null || true
  log "Agent skills deployed to $AGENTS_DIR ✓"

  # Antigravity global rule
  if [[ -d "$SCRIPT_DIR/antigravity/rules" ]]; then
    AGY_RULES_DIR="$HOME/.config/antigravity/rules" # fallback path
    command -v antigravity &>/dev/null && AGY_RULES_DIR="/root/.gemini/config/rules"
    mkdir -p "$AGY_RULES_DIR"
    cp "$SCRIPT_DIR/antigravity/rules/roxx-core.md" "$AGY_RULES_DIR/roxx-core.md"
    log "Antigravity rule deployed → $AGY_RULES_DIR/roxx-core.md ✓"
  fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP B — HOME MDs (CLAUDE.md, HUNT_CHECKLIST, etc.)
# ═══════════════════════════════════════════════════════════════════════════
if [[ -d "$SCRIPT_DIR/home-mds" ]]; then
  step "BONUS B — Home markdown context files"
  cp "$SCRIPT_DIR/home-mds/CLAUDE.md"         "$HOME/CLAUDE.md"
  cp "$SCRIPT_DIR/home-mds/CLAUDE1.md"        "$HOME/CLAUDE1.md"
  cp "$SCRIPT_DIR/home-mds/OC.md"             "$HOME/OC.md"
  cp "$SCRIPT_DIR/home-mds/MASTER_PROMPT.md"  "$HOME/MASTER_PROMPT.md"
  cp "$SCRIPT_DIR/home-mds/HUNT_CHECKLIST.md" "$HOME/HUNT_CHECKLIST.md"
  cp "$SCRIPT_DIR/home-mds/AGENTS_home.md"    "$HOME/AGENTS.md"
  log "Home MDs deployed to ~ ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP C — TOOL CONFIGS (nuclei, subfinder, httpx, katana)
# ═══════════════════════════════════════════════════════════════════════════
if [[ -d "$SCRIPT_DIR/tool-configs" ]]; then
  step "BONUS C — Tool configs (nuclei, subfinder, httpx, katana)"
  for tool in nuclei subfinder httpx katana; do
    src="$SCRIPT_DIR/tool-configs/$tool/config.yaml"
    dst_dir="$HOME/.config/$tool"
    [[ -f "$src" ]] || continue
    mkdir -p "$dst_dir"
    cp "$src" "$dst_dir/config.yaml"
    log "$tool config → $dst_dir/config.yaml ✓"
  done
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP D — CUSTOM TOOLS (roxxproxy, account-pool, h1-targets)
# ═══════════════════════════════════════════════════════════════════════════
if [[ -d "$SCRIPT_DIR/tools" ]]; then
  step "BONUS D — Custom tools"
  TOOLS_DIR="$HOME/tools"
  mkdir -p "$TOOLS_DIR/roxxproxy" "$TOOLS_DIR/account-pool"

  # roxxproxy — build from source if Go available
  if [[ -d "$SCRIPT_DIR/tools/roxxproxy" ]]; then
    cp "$SCRIPT_DIR/tools/roxxproxy/"* "$TOOLS_DIR/roxxproxy/"
    chmod +x "$TOOLS_DIR/roxxproxy/start.sh"
    if command -v go &>/dev/null; then
      log "Building roxxproxy..."
      cd "$TOOLS_DIR/roxxproxy" && go build -o roxxproxy . 2>/dev/null && \
        log "roxxproxy binary built ✓" || warn "roxxproxy build failed — run: cd ~/tools/roxxproxy && go build"
      cd - &>/dev/null
    else
      warn "Go not found — roxxproxy source copied but not built"
    fi
  fi

  # account-pool / roxxpool
  [[ -f "$SCRIPT_DIR/tools/account-pool/roxxpool.py" ]] && \
    cp "$SCRIPT_DIR/tools/account-pool/roxxpool.py" "$TOOLS_DIR/account-pool/roxxpool.py" && \
    log "roxxpool.py deployed ✓"

  # h1 fetcher
  mkdir -p "$TOOLS_DIR"
  [[ -f "$SCRIPT_DIR/tools/h1/h1_targets.py" ]] && \
    cp "$SCRIPT_DIR/tools/h1/h1_targets.py" "$TOOLS_DIR/h1_targets.py" && \
    log "h1_targets.py deployed ✓"

  # h1 config
  mkdir -p "$HOME/.config/h1"
  if [[ ! -f "$HOME/.config/h1/config.json" ]]; then
    cp "$SCRIPT_DIR/tool-configs/h1/config.json.template" "$HOME/.config/h1/config.json"
    warn "Edit H1 credentials: nano ~/.config/h1/config.json"
  fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP E — NETWORK / IP ROTATION SCRIPTS
# ═══════════════════════════════════════════════════════════════════════════
if [[ -d "$SCRIPT_DIR/network" ]]; then
  step "BONUS E — Network / Tor IP rotation scripts"
  cp "$SCRIPT_DIR/network/"*.sh "$HOME/" 2>/dev/null || true
  chmod +x "$HOME"/ip_rotator.sh "$HOME"/tor_rotator*.sh "$HOME"/tor_rotate_daemon.sh 2>/dev/null || true
  log "IP rotation scripts → ~/ ✓"

  # Add shell alias
  for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
    [[ -f "$RC" ]] || continue
    grep -q "ip_rotator" "$RC" 2>/dev/null && continue
    echo "alias rotate-ip='bash \$HOME/ip_rotator.sh'" >> "$RC"
    echo "alias tor-rotate='bash \$HOME/tor_rotator_v2.sh'" >> "$RC"
  done
  log "rotate-ip + tor-rotate aliases added ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP F — IoT HUNT SCRIPT
# ═══════════════════════════════════════════════════════════════════════════
if [[ -f "$SCRIPT_DIR/scripts/iot-hunt.sh" ]]; then
  cp "$SCRIPT_DIR/scripts/iot-hunt.sh" "$HOME/.roxx-slave/scripts/iot-hunt.sh"
  chmod +x "$HOME/.roxx-slave/scripts/iot-hunt.sh"
  for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
    [[ -f "$RC" ]] || continue
    grep -q "iot-hunt" "$RC" 2>/dev/null && continue
    echo "alias iot-hunt='bash \$HOME/.roxx-slave/scripts/iot-hunt.sh'" >> "$RC"
  done
  log "iot-hunt deployed + alias added ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP G — EXTENDED TOOL CONFIGS (katana field/form, subfinder providers)
# ═══════════════════════════════════════════════════════════════════════════
for extra in "katana/field-config.yaml" "katana/form-config.yaml" "subfinder/provider-config.yaml"; do
  tool=$(dirname "$extra"); file=$(basename "$extra")
  src="$SCRIPT_DIR/tool-configs/$extra"
  [[ -f "$src" ]] || continue
  mkdir -p "$HOME/.config/$tool"
  cp "$src" "$HOME/.config/$tool/$file"
  log "$tool/$file → ~/.config/$tool/ ✓"
done

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP H — OMNIROUTE GATEWAY (Local PM2 Server or WSL2 Host Bridge)
# ═══════════════════════════════════════════════════════════════════════════
if $INSTALL_OMNIROUTE && [[ -f "$SCRIPT_DIR/omniroute/setup-omniroute.sh" ]]; then
  step "BONUS H — OmniRoute AI Gateway + roxx-start"
  OMNI_ARGS=(--mode "$OMNI_MODE" --port "$OMNI_PORT")
  [[ -n "${API_KEY:-}" ]] && OMNI_ARGS+=(--key "$API_KEY")
  bash "$SCRIPT_DIR/omniroute/setup-omniroute.sh" "${OMNI_ARGS[@]}"
else
  warn "OmniRoute setup skipped (--no-omniroute)"
fi

# ═══════════════════════════════════════════════════════════════════════════
# DONE
# ═══════════════════════════════════════════════════════════════════════════
printf "\n"
printf "${BR}╔══════════════════════════════════════════════════════════╗${NC}\n"
printf "${BR}║${NC}  ${BD}${W}ROXX'S SLAVE IS ARMED AND READY  ☠                   ${NC}${BR}║${NC}\n"
printf "${BR}╚══════════════════════════════════════════════════════════╝${NC}\n\n"

log "OpenCode config   → $OC_CONFIG/opencode.jsonc"
log "Theme             → $OC_CONFIG/themes/roxx.json"
log "Skills            → $OC_CONFIG/skills/"
log "Brain             → $BRAIN_DIR/"
log "Hunt engine       → $SCRIPTS_DIR/hunt.sh"
log "Healer            → $SCRIPTS_DIR/roxx-healer.sh"
log "Boot banner       → $SCRIPTS_DIR/roxx-banner"
log "OmniRoute dir     → $HOME/.omniroute/ (port :${OMNI_PORT})"
log "Findings dir      → $FINDINGS_DIR/"

printf "\n"
printf "  ${BD}${W}Reload shell:${NC}   source ~/.bashrc\n"
printf "  ${BD}${W}Full AI stack:${NC}  roxx-start\n"
printf "  ${BD}${W}Launch OpenCode:${NC} opencode\n"
printf "  ${BD}${W}Hunt a target:${NC}  hunt target.com\n"
printf "  ${BD}${W}Fix broken tools:${NC} roxx-heal\n"
printf "  ${BD}${W}Test banner:${NC}    roxx-banner\n"
printf "\n"
printf "  ${DM}${R}Born in the abyss. Gets deadlier every session. ☠${NC}\n\n"
