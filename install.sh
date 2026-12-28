#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  ROXX'S SLAVE — MEGA INSTALLER v888 ABYSS                               ║
# ║  NUKE old setup → replenish fresh. One command. Full autonomy.           ║
# ╚══════════════════════════════════════════════════════════════════════════╝
#
# USAGE:
#   bash install.sh                      # nuke old + full fresh install (incl. OmniRoute + autoupdate)
#   bash install.sh --key sk-YOURKEY     # nuke + install, inject key inline
#   bash install.sh --config-only        # skip opencode binary download
#   bash install.sh --no-nuke            # skip wipe (append/overwrite only)
#   bash install.sh --no-omniroute       # skip OmniRoute gateway install
#   bash install.sh --no-tools           # skip hunt toolchain auto-downloads (go/apt)
#   bash install.sh --omni-mode local    # force local OmniRoute server (auto|local|bridge)
#   bash install.sh --autoupdate         # check GitHub for new release & update if newer
#   bash install.sh --check-update       # check if a newer GitHub release/commit exists
#   bash install.sh --no-autoupdate      # skip installing cron/systemd release autoupdater
#   bash install.sh --non-interactive    # never prompt for input
#
# WHAT IT INSTALLS:
#   ├── opencode binary (v1.19+)         → /usr/local/bin/opencode (or ~/.local/bin)
#   ├── opencode config                  → ~/.config/opencode/opencode.jsonc
#   ├── ROXX theme                       → ~/.config/opencode/themes/roxx.json
#   ├── target-code-automation skill     → ~/.config/opencode/skills/ (SKILL.md + engine.py)
#   ├── ROXX Arsenal (50,000 SKILL.md skills) → ~/.roxx-slave/arsenal/ + roxx-arsenal CLI
#   ├── Titanium Protocol (any model)    → ~/.roxx-slave/brain/TITANIUM_PROTOCOL.md
#   ├── roxx-agent (Kali WSL TUI console) → ~/.local/bin/roxx-agent (backed by OpenCode)
#   ├── plugin deps (@opencode-ai/plugin)→ ~/.config/opencode/node_modules/
#   ├── omniroute gateway + bridge/pm2   → ~/.omniroute/ + omniroute-bridge + roxx-start
#   ├── release autoupdater              → ~/.roxx-slave/repo/install.sh --autoupdate (cron + systemd + roxx-update)
#   ├── brain instructions (5 files)     → ~/.roxx-slave/brain/
#   ├── roxx-banner (boot animation)     → ~/.roxx-slave/scripts/roxx-banner
#   ├── roxx-healer (auto-fix broken tools) → ~/.roxx-slave/scripts/roxx-healer.sh
#   ├── hunt.sh (25-phase engine)        → ~/.roxx-slave/scripts/hunt.sh
#   ├── opencode interceptor wrapper     → /usr/local/bin/opencode (or ~/.local/bin)
#   ├── shell aliases & gateway env      → ~/.bashrc / ~/.zshrc
#   ├── live hunt dashboard              → ~/findings/dashboard/ (start_dashboard.sh + live.html)
#   ├── hunt toolchain (auto-download)   → ~/go/bin, $BIN_DIR (subfinder/httpx/nuclei/ffuf/dalfox/sqlmap/...)
#   ├── session clone + autostart        → ~/roxx-opencode-setup, tmux 'roxx', cron @reboot + systemd user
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
GITHUB_REPO="mihirshishulkar-SCOPEX/roxx-opencode-setup"
GITHUB_URL="https://github.com/${GITHUB_REPO}.git"

ORIG_ARGS=("$@")
CONFIG_ONLY=false
API_KEY=""
DO_NUKE=true
INSTALL_OMNIROUTE=true
INSTALL_AUTOUPDATE=true
INSTALL_TOOLS=true
NON_INTERACTIVE=false
[[ "${ROXX_NONINTERACTIVE:-0}" == "1" ]] && NON_INTERACTIVE=true
MODE_AUTOUPDATE=false
MODE_CHECK_UPDATE=false
ALREADY_UPDATED=false
NO_SELF_UPDATE=false
OMNI_MODE="auto"
OMNI_PORT="20128"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --config-only)     CONFIG_ONLY=true ;;
    --no-nuke)         DO_NUKE=false ;;
    --no-omniroute)    INSTALL_OMNIROUTE=false ;;
    --no-tools)        INSTALL_TOOLS=false ;;
    --no-autoupdate)   INSTALL_AUTOUPDATE=false ;;
    --no-self-update)  NO_SELF_UPDATE=true ;;
    --already-updated) ALREADY_UPDATED=true ;;
    --non-interactive) NON_INTERACTIVE=true ;;
    --autoupdate)      MODE_AUTOUPDATE=true; NON_INTERACTIVE=true ;;
    --check-update)    MODE_CHECK_UPDATE=true ;;
    --omni-mode)       OMNI_MODE="${2:-auto}"; shift ;;
    --omni-port)       OMNI_PORT="${2:-20128}"; shift ;;
    --key)             API_KEY="${2:-}"; shift ;;
    -h|--help)
      grep '^# ' "$0" | sed 's/^# //' | head -36
      exit 0 ;;
    *) warn "Unknown arg: $1" ;;
  esac
  shift
done

# ── Detect environment ────────────────────────────────────────────────────
IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO="";   [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && SUDO="sudo"
BIN_DIR="/usr/local/bin"
[[ $IS_ROOT -eq 0 ]] && [[ ! -w /usr/local/bin ]] && BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR" 2>/dev/null || true

# ── Paths (defined early so nuke & autoupdate can use them) ───────────────
OC_CONFIG="$HOME/.config/opencode"
SLAVE_DIR="$HOME/.roxx-slave"
BRAIN_DIR="$SLAVE_DIR/brain"
SCRIPTS_DIR="$SLAVE_DIR/scripts"
FINDINGS_DIR="$HOME/findings"
AGENTS_DIR="$HOME/.agents"
REPO_DIR="$SLAVE_DIR/repo"
RELEASE_FILE="$SLAVE_DIR/.release"
COMMIT_FILE="$SLAVE_DIR/.commit"

# ═══════════════════════════════════════════════════════════════════════════
# RELEASE AUTO-UPDATER (lives inside install.sh itself)
# ═══════════════════════════════════════════════════════════════════════════
_github_latest_release() {
  local tag=""
  # Prefer redirect check (no GitHub API 60/hr rate limit)
  tag=$(curl -sI --max-time 6 "https://github.com/${GITHUB_REPO}/releases/latest" 2>/dev/null | \
    grep -i '^location:' | sed -E 's|.*/tag/([^[:space:]\r]+).*|\1|' | head -1 || true)
  if [[ -z "$tag" ]]; then
    tag=$(curl -sf --max-time 6 "https://api.github.com/repos/${GITHUB_REPO}/releases/latest" 2>/dev/null | \
      sed -nE 's/.*"tag_name"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' | head -1 || true)
  fi
  echo "$tag"
}

_github_main_sha() {
  local sha=""
  if command -v git &>/dev/null; then
    sha=$(git ls-remote "$GITHUB_URL" refs/heads/main 2>/dev/null | awk '{print $1}' | head -1 || true)
  fi
  if [[ -z "$sha" ]]; then
    sha=$(curl -sf --max-time 6 "https://api.github.com/repos/${GITHUB_REPO}/commits/main" 2>/dev/null | \
      sed -nE 's/.*"sha"[[:space:]]*:[[:space:]]*"([0-9a-f]{40})".*/\1/p' | head -1 || true)
  fi
  echo "$sha"
}

_sync_repo_from_github() {
  local tag="${1:-}"
  mkdir -p "$SLAVE_DIR"
  if command -v git &>/dev/null; then
    if [[ -d "$REPO_DIR/.git" ]]; then
      git -C "$REPO_DIR" fetch --tags origin main --quiet 2>/dev/null || return 1
      if [[ -n "$tag" ]]; then
        git -C "$REPO_DIR" checkout -f "$tag" --quiet 2>/dev/null || \
          git -C "$REPO_DIR" reset --hard origin/main --quiet 2>/dev/null || return 1
      else
        git -C "$REPO_DIR" reset --hard origin/main --quiet 2>/dev/null || return 1
      fi
    else
      rm -rf "$REPO_DIR"
      if [[ -n "$tag" ]]; then
        git clone --depth 1 --branch "$tag" "$GITHUB_URL" "$REPO_DIR" --quiet 2>/dev/null || \
          git clone --depth 1 "$GITHUB_URL" "$REPO_DIR" --quiet 2>/dev/null || return 1
      else
        git clone --depth 1 "$GITHUB_URL" "$REPO_DIR" --quiet 2>/dev/null || return 1
      fi
    fi
  else
    # Fallback without git: tarball download
    local url="https://github.com/${GITHUB_REPO}/archive/refs/heads/main.tar.gz"
    [[ -n "$tag" ]] && url="https://github.com/${GITHUB_REPO}/archive/refs/tags/${tag}.tar.gz"
    local tmp_tgz
    tmp_tgz=$(mktemp -t roxx-upd-XXXXXX.tar.gz)
    curl -fsSL --max-time 30 "$url" -o "$tmp_tgz" || { rm -f "$tmp_tgz"; return 1; }
    rm -rf "$REPO_DIR" && mkdir -p "$REPO_DIR"
    tar -xzf "$tmp_tgz" --strip-components=1 -C "$REPO_DIR" || { rm -f "$tmp_tgz"; return 1; }
    rm -f "$tmp_tgz"
  fi
  chmod +x "$REPO_DIR/install.sh" 2>/dev/null || true
}

_run_autoupdate_check() {
  local local_rel local_sha remote_rel remote_sha
  local_rel=$(cat "$RELEASE_FILE" 2>/dev/null || echo "")
  local_sha=$(cat "$COMMIT_FILE" 2>/dev/null || echo "")
  remote_rel=$(_github_latest_release)
  remote_sha=$(_github_main_sha)

  if $MODE_CHECK_UPDATE; then
    echo "Installed release : ${local_rel:-none} (commit: ${local_sha:0:7})"
    echo "GitHub latest rel : ${remote_rel:-none} (main: ${remote_sha:0:7})"
    if [[ -n "$remote_rel" && "$remote_rel" != "$local_rel" ]] || \
       [[ -n "$remote_sha" && "$remote_sha" != "$local_sha" ]]; then
      echo "UPDATE AVAILABLE"
      exit 0
    else
      echo "UP TO DATE"
      exit 0
    fi
  fi

  local needs_update=false
  if [[ -n "$remote_rel" && "$remote_rel" != "$local_rel" ]]; then
    needs_update=true
    log "[autoupdate] New GitHub release detected: ${local_rel:-none} → ${remote_rel}"
  elif [[ -n "$remote_sha" && "$remote_sha" != "$local_sha" ]]; then
    needs_update=true
    log "[autoupdate] New commit on main detected: ${local_sha:0:7} → ${remote_sha:0:7}"
  fi

  if ! $needs_update; then
    echo "[$(date '+%F %T')] Up to date (release=${local_rel:-none} sha=${local_sha:0:7})"
    exit 0
  fi

  log "[autoupdate] Syncing latest release from GitHub..."
  if _sync_repo_from_github "$remote_rel"; then
    log "[autoupdate] Applying update via $REPO_DIR/install.sh..."
    exec bash "$REPO_DIR/install.sh" --config-only --non-interactive --already-updated
  else
    die "[autoupdate] Failed to fetch update from GitHub"
  fi
}

if $MODE_CHECK_UPDATE || $MODE_AUTOUPDATE; then
  _run_autoupdate_check
fi

# Self-update when user manually runs `bash install.sh` if a newer GitHub release exists
if ! $ALREADY_UPDATED && ! $NO_SELF_UPDATE && command -v curl &>/dev/null; then
  _r_rel=$(_github_latest_release)
  _l_rel=$(cat "$RELEASE_FILE" 2>/dev/null || echo "")
  if [[ -n "$_r_rel" && -n "$_l_rel" && "$_r_rel" != "$_l_rel" ]]; then
    warn "New GitHub release available (${_l_rel} → ${_r_rel}) — self-updating installer..."
    if _sync_repo_from_github "$_r_rel"; then
      exec bash "$REPO_DIR/install.sh" --already-updated "${ORIG_ARGS[@]}"
    fi
  fi
fi

# Preserve existing non-placeholder OmniRoute API key before nuke_old() wipes opencode.jsonc
if [[ -z "$API_KEY" && -f "$OC_CONFIG/opencode.jsonc" ]]; then
  _existing_key=$(grep -oE '"apiKey"[[:space:]]*:[[:space:]]*"[^"]+"' "$OC_CONFIG/opencode.jsonc" 2>/dev/null | head -1 | sed -E 's/.*"([^"]+)"$/\1/' || true)
  if [[ -n "$_existing_key" && "$_existing_key" != "YOUR_OMNIROUTE_API_KEY" ]]; then
    API_KEY="$_existing_key"
    log "Preserved existing OmniRoute API key across replenish ✓"
  fi
fi
if [[ -z "$API_KEY" && -n "${OMNIROUTE_API_KEY:-}" && "${OMNIROUTE_API_KEY}" != "YOUR_OMNIROUTE_API_KEY" ]]; then
  API_KEY="$OMNIROUTE_API_KEY"
fi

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

  # Scripts — remove ALL older ROXX script versions before upgrading
  rm -f "$SCRIPTS_DIR"/roxx-* \
        "$SCRIPTS_DIR/hunt.sh" \
        "$SCRIPTS_DIR/iot-hunt.sh" \
        "$SCRIPTS_DIR/opencode-wrapper.sh" 2>/dev/null || true
  # Old roxx binaries/scripts installed in ~/.local/bin and /usr/local/bin
  for _bin in /usr/local/bin "$HOME/.local/bin"; do
    [[ -d "$_bin" ]] || continue
    rm -f "$_bin"/roxx-arsenal "$_bin"/roxx-evolve "$_bin"/roxx-cve \
          "$_bin"/roxx-agent "$_bin"/roxx-starter "$_bin"/roxx-heal \
          "$_bin"/roxx-healer "$_bin"/roxx-healer.sh "$_bin"/roxx-banner \
          "$_bin"/roxx-start "$_bin"/roxx-update 2>/dev/null || true
  done
  printf "${BG}[+]${NC} old scripts + old roxx binaries wiped (scripts/, ~/.local/bin, /usr/local/bin)\n"

  # Live dashboard (reinstalled in STEP 8)
  rm -rf "$FINDINGS_DIR/dashboard"
  printf "${BG}[+]${NC} dashboard/ wiped\n"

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
        "$HOME/.local/bin"/roxx-* \
        /usr/local/bin/roxx-* \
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
    sed -i "/alias iot-hunt=/d; /alias rotate-ip=/d; /alias tor-rotate=/d; /alias oc=/d; /alias roxx-update=/d" "$RC" 2>/dev/null || true
    sed -i "/export OPENCODE_THEME=roxx/d" "$RC" 2>/dev/null || true
  done
  printf "${BG}[+]${NC} old shell aliases + gateway env stripped\n"

  printf "${BG}[✓]${NC} ${BD}Old setup fully nuked — installing fresh below...${NC}\n"
}

# ═══════════════════════════════════════════════════════════════════════════
# PREREQUISITES GATE — interactive users must install prerequisites themselves
# ═══════════════════════════════════════════════════════════════════════════
_roxx_missing_prereqs() {
  local _miss=()
  local _c
  for _c in git curl wget tmux python3 pip3 node npm; do
    command -v "$_c" &>/dev/null || _miss+=("$_c")
  done
  # pip3 may be python3 -m pip
  if [[ " ${_miss[*]} " == *" pip3 "* ]] && python3 -m pip --version &>/dev/null; then
    _miss=("${_miss[@]/pip3/}")
  fi
  # drop empty entries
  local _out=()
  for _c in "${_miss[@]}"; do [[ -n "$_c" ]] && _out+=("$_c"); done
  printf '%s' "${_out[*]:-}"
}

if ! $NON_INTERACTIVE; then
  _MISSING="$(_roxx_missing_prereqs)"
  if [[ -n "$_MISSING" ]]; then
    printf "\n${BR}╔══════════════════════════════════════════════════════════╗${NC}\n"
    printf "${BR}║${NC}  ${BD}${W}PREREQUISITES MISSING:${NC} ${YLW}%s${NC}\n" "$_MISSING"
    printf "${BR}╚══════════════════════════════════════════════════════════╝${NC}\n\n"
    printf "  ROXX no longer installs system prerequisites for you (interactive mode).\n"
    printf "  Install them yourself first, then re-run this installer.\n\n"
    printf "  ${BD}Debian / Ubuntu / Kali WSL:${NC}\n"
    printf "    sudo apt-get update && sudo apt-get install -y \\\n"
    printf "      git curl wget tmux python3 python3-pip python3-venv build-essential jq unzip xz-utils\n\n"
    printf "  ${BD}Node.js 20 (via nvm):${NC}\n"
    printf "    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash\n"
    printf "    source ~/.nvm/nvm.sh && nvm install 20 && nvm use 20\n\n"
    printf "  ${BD}Then re-run:${NC}  bash install.sh\n\n"
    printf "  (Non-interactive deploys with --non-interactive still auto-install dependencies.)\n\n"
    exit 1
  fi
fi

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
# STEP 1B — HUNT TOOLCHAIN (auto-download ALL requirements, never fatal)
# ═══════════════════════════════════════════════════════════════════════════
if $INSTALL_TOOLS; then
step "STEP 1B — Hunt toolchain (auto-downloading all requirements)"

  # System packages
  SYS_PKGS="git tmux jq unzip zip python3 python3-pip nmap sqlmap"
  $SUDO apt-get update -qq &>/dev/null || true
  for p in $SYS_PKGS; do
    command -v "$p" &>/dev/null || { $SUDO apt-get install -y "$p" &>/dev/null || warn "apt: $p failed (non-fatal)"; }
  done
  log "system packages ✓"

  # Go toolchain
  if ! command -v go &>/dev/null; then
    $SUDO apt-get install -y golang-go &>/dev/null || warn "Install Go manually: https://go.dev (non-fatal)"
  fi
  export GOPATH="${GOPATH:-$HOME/go}"
  export GOBIN="$GOPATH/bin"
  export PATH="$PATH:$GOBIN:/usr/local/go/bin"
  mkdir -p "$GOBIN"

  # Go-based recon/attack tools — all downloaded in parallel
  GO_TOOLS=(
    "github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
    "github.com/projectdiscovery/httpx/cmd/httpx@latest"
    "github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest"
    "github.com/projectdiscovery/katana/cmd/katana@latest"
    "github.com/ffuf/ffuf/v2/cmd/ffuf@latest"
    "github.com/hahwul/dalfox/v2/cmd/dalfox@latest"
    "github.com/tomnomnom/waybackurls@latest"
    "github.com/lc/gau/v2/cmd/gau@latest"
    "github.com/tomnomnom/anew@latest"
    "github.com/tomnomnom/gf@latest"
    "github.com/tomnomnom/qsreplace@latest"
    "github.com/PentestPad/subzy/cmd/subzy@latest"
  )
  for t in "${GO_TOOLS[@]}"; do
    name="${t%%@*}"; name="${name##*/}"
    command -v "$name" &>/dev/null && { log "go: $name already present ✓"; continue; }
    ( go install "$t" &>/dev/null && log "go: downloaded+installed $name ✓" \
        || warn "go install failed: $t (retry manually: go install $t)" ) &
  done
  wait

  # gf patterns (xss, sqli, ssrf, ...) into ~/.gf
  mkdir -p "$HOME/.gf"
  if [[ ! -f "$HOME/.gf/xss.json" ]]; then
    git clone --depth 1 https://github.com/1ndianl33t/Gf-Patterns "$HOME/.gf-patterns" &>/dev/null || true
    if [[ -d "$HOME/.gf-patterns" ]]; then
      cp "$HOME/.gf-patterns"/*.json "$HOME/.gf/" 2>/dev/null || true
    else
      for pat in xss sqli ssrf redirect lfi rce idor ssti; do
        curl -fsSL "https://raw.githubusercontent.com/1ndianl33t/Gf-Patterns/master/$pat.json" -o "$HOME/.gf/$pat.json" 2>/dev/null || true
      done
    fi
    log "gf patterns ✓"
  fi

  # nuclei templates
  command -v nuclei &>/dev/null && nuclei -update-templates -silent &>/dev/null || true

  log "toolchain ready — run 'roxx-heal' anytime to re-fix anything missing ✓"
else
  warn "--no-tools: skipping hunt toolchain downloads"
fi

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
  "$FINDINGS_DIR/dashboard" \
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
  sed -e "s/YOUR_OMNIROUTE_API_KEY/${API_KEY}/" -e "s|/home/roxx|$HOME|g" \
    "$SCRIPT_DIR/config/opencode.jsonc" > "$OC_CONFIG/opencode.jsonc"
  log "opencode.jsonc deployed + API key injected ✓"
else
  sed "s|/home/roxx|$HOME|g" "$SCRIPT_DIR/config/opencode.jsonc" > "$OC_CONFIG/opencode.jsonc"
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
cp "$SCRIPT_DIR/skills/target-code-automation/engine.py" \
   "$OC_CONFIG/skills/target-code-automation/engine.py"
chmod +x "$OC_CONFIG/skills/target-code-automation/engine.py"
log "target-code-automation skill (SKILL.md + engine.py) deployed ✓"

# ROXX Arsenal — 50,000 real SKILL.md skills + any-model Titanium Protocol
ARSENAL_DIR="$SLAVE_DIR/arsenal"
if [[ -d "$SCRIPT_DIR/arsenal" ]]; then
  mkdir -p "$ARSENAL_DIR/skills" "$HOME/.local/bin" "$OC_CONFIG/skills"
  cp -a "$SCRIPT_DIR/arsenal/skills/." "$ARSENAL_DIR/skills/" 2>/dev/null || true
  cp -f "$SCRIPT_DIR/arsenal/PROTOCOL.md" "$ARSENAL_DIR/PROTOCOL.md" 2>/dev/null || true
  cp -f "$SCRIPT_DIR/arsenal/README.md"   "$ARSENAL_DIR/README.md"  2>/dev/null || true
  python3 - "$SCRIPT_DIR/arsenal/manifest.json" "$ARSENAL_DIR/manifest.json" <<'PYMERGE'
import json, os, sys
src, dst = sys.argv[1], sys.argv[2]
repo = json.load(open(src, encoding="utf-8"))
if os.path.exists(dst):
    try:
        cur = json.load(open(dst, encoding="utf-8"))
    except Exception:
        cur = {"entries": []}
    have = {e.get("id") for e in repo.get("entries", [])}
    extra = [e for e in cur.get("entries", []) if e.get("id") not in have and os.path.exists(os.path.join(os.path.dirname(dst), e.get("file", "")))]
    if extra:
        repo["entries"].extend(extra)
        repo["total"] = len(repo["entries"])
        c = repo.get("counts", {})
        for e in extra:
            k = e.get("category", "cve")
            c[k] = c.get(k, 0) + 1
        repo["counts"] = c
json.dump(repo, open(dst, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
PYMERGE
  cp -f "$SCRIPT_DIR/scripts/roxx-arsenal" "$HOME/.local/bin/roxx-arsenal" && chmod +x "$HOME/.local/bin/roxx-arsenal"
  cp -f "$SCRIPT_DIR/scripts/roxx-evolve"  "$HOME/.local/bin/roxx-evolve"  && chmod +x "$HOME/.local/bin/roxx-evolve"
  cp -f "$SCRIPT_DIR/scripts/roxx-cve"     "$HOME/.local/bin/roxx-cve"     && chmod +x "$HOME/.local/bin/roxx-cve"
  for _s in titanium-hunt-protocol roxx-arsenal-navigator; do
    mkdir -p "$OC_CONFIG/skills/$_s"
    cp -f "$ARSENAL_DIR/skills/$_s/SKILL.md" "$OC_CONFIG/skills/$_s/SKILL.md"
  done
  log "ROXX Arsenal (50,000 real SKILL.md skills) + Titanium Protocol + CLIs deployed ✓"
else
  warn "arsenal/ missing from repo — skipping 10k skill library"
fi

# ROXX AGENT — self-branded Kali WSL terminal operator console (backed by OpenCode engine)
if [[ -f "$SCRIPT_DIR/agent/roxx-agent.py" ]]; then
  mkdir -p "$SLAVE_DIR/agent" "$HOME/.local/bin"
  cp -f "$SCRIPT_DIR/agent/roxx-agent.py" "$SLAVE_DIR/agent/roxx-agent.py"
  cp -f "$SCRIPT_DIR/agent/roxx-agent.py" "$HOME/.local/bin/roxx-agent"
  chmod +x "$HOME/.local/bin/roxx-agent" "$SLAVE_DIR/agent/roxx-agent.py"
  log "roxx-agent Kali WSL console installed → ~/.local/bin/roxx-agent ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 7 — BRAIN INSTRUCTIONS
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 7 — Brain instruction files"
cp "$SCRIPT_DIR/brain/AGENTS.md"       "$BRAIN_DIR/AGENTS.md"
cp "$SCRIPT_DIR/brain/OC.md"           "$BRAIN_DIR/OC.md"
cp "$SCRIPT_DIR/brain/CLAUDE.md"       "$BRAIN_DIR/CLAUDE.md"
cp "$SCRIPT_DIR/brain/CLAUDE1.md"      "$BRAIN_DIR/CLAUDE1.md"
cp "$SCRIPT_DIR/brain/MASTER_PROMPT.md" "$BRAIN_DIR/MASTER_PROMPT.md"
cp "$SCRIPT_DIR/brain/TITANIUM_PROTOCOL.md" "$BRAIN_DIR/TITANIUM_PROTOCOL.md"
log "6 brain files (incl. Titanium Protocol) deployed to $BRAIN_DIR ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 8 — SCRIPTS (banner, healer, hunt engine)
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 8 — Scripts (banner, healer, hunt engine)"

cp "$SCRIPT_DIR/scripts/roxx-banner"    "$SCRIPTS_DIR/roxx-banner"
cp "$SCRIPT_DIR/scripts/roxx-healer.sh" "$SCRIPTS_DIR/roxx-healer.sh"
cp "$SCRIPT_DIR/scripts/hunt.sh"        "$SCRIPTS_DIR/hunt.sh"
chmod +x "$SCRIPTS_DIR/roxx-banner" "$SCRIPTS_DIR/roxx-healer.sh" "$SCRIPTS_DIR/hunt.sh"
# roxx-heal + roxx-starter wrappers (starter UI looped inside roxx-healer.sh)
for _w in roxx-heal roxx-starter; do
  if [[ -f "$SCRIPT_DIR/scripts/$_w" ]]; then
    cp -f "$SCRIPT_DIR/scripts/$_w" "$SCRIPTS_DIR/$_w"
    cp -f "$SCRIPT_DIR/scripts/$_w" "$HOME/.local/bin/$_w"
    chmod +x "$SCRIPTS_DIR/$_w" "$HOME/.local/bin/$_w"
  fi
done
log "roxx-heal + roxx-starter installed (Starter UI loop) ✓"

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

# Live hunt dashboard (per-target, auto-picks port from 8911)
cp "$SCRIPT_DIR/dashboard/start_dashboard.sh" "$FINDINGS_DIR/dashboard/start_dashboard.sh"
cp "$SCRIPT_DIR/dashboard/live.html"             "$FINDINGS_DIR/dashboard/live.html"
chmod +x "$FINDINGS_DIR/dashboard/start_dashboard.sh"
log "live dashboard launcher → $FINDINGS_DIR/dashboard/start_dashboard.sh ✓"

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
alias roxx-starter='bash \$HOME/.roxx-slave/scripts/roxx-healer.sh --ui'
alias roxx-banner='bash \$HOME/.roxx-slave/scripts/roxx-banner'
alias roxx-update='bash \$HOME/.roxx-slave/repo/install.sh --autoupdate'
alias roxx-arsenal='\$HOME/.local/bin/roxx-arsenal'
alias roxx-evolve='\$HOME/.local/bin/roxx-evolve'
alias roxx-cve='\$HOME/.local/bin/roxx-cve'
alias roxx-agent='\$HOME/.local/bin/roxx-agent'
export PATH=\"\$PATH:\$HOME/.local/bin:\$HOME/go/bin:/usr/local/go/bin:/root/go/bin\"
export OPENCODE_THEME=roxx
# ──────────────────────────────────────────────────────────────────────"

for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ -f "$RC" ]] || continue
  # Always remove any previous ROXX block (old script versions) and re-append the fresh one
  if grep -q "ROXX'S SLAVE — aliases" "$RC" 2>/dev/null; then
    sed -i "/# ── ROXX'S SLAVE — aliases/,/# ──────────────────────────────────────────────────────────────────────/d" "$RC" 2>/dev/null || true
    cp -f "$RC" "${RC}.roxx.bak" 2>/dev/null || true
  fi
  echo "$ALIASES_BLOCK" >> "$RC"
  log "Aliases refreshed (old removed) in $RC ✓"
done

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP A — ANTIGRAVITY AGENT SKILLS, RULES, & VRP PLUGIN
# ═══════════════════════════════════════════════════════════════════════════
if [[ -d "$SCRIPT_DIR/agents" ]]; then
  step "BONUS A — Antigravity VRP & Bug Bounty customizations"
  AGENTS_DIR="$HOME/.agents"
  mkdir -p "$AGENTS_DIR/skills" "$AGENTS_DIR/rules"

  cp "$SCRIPT_DIR/agents/AGENTS.md"               "$AGENTS_DIR/AGENTS.md"
  cp "$SCRIPT_DIR/agents/skills.json"             "$AGENTS_DIR/skills.json"
  cp "$SCRIPT_DIR/agents/rules/roxx-workspace.md" "$AGENTS_DIR/rules/roxx-workspace.md"

  for skill_dir in "$SCRIPT_DIR/agents/skills"/*/; do
    skill_name=$(basename "$skill_dir")
    [[ "$skill_name" == "devil-modules" ]] && continue
    mkdir -p "$AGENTS_DIR/skills/$skill_name"
    cp -a "$skill_dir/." "$AGENTS_DIR/skills/$skill_name/"
  done
  cp "$SCRIPT_DIR/agents/skills/devil-modules/"* "$AGENTS_DIR/skills/" 2>/dev/null || true
  log "All 9 bug bounty / VRP skills deployed to $AGENTS_DIR/skills ✓"

  # Antigravity global config (~/.gemini/config or /root/.gemini/config)
  AGY_CFG_DIR="$HOME/.gemini/config"
  [[ -d "/root/.gemini/config" && $IS_ROOT -eq 1 ]] && AGY_CFG_DIR="/root/.gemini/config"
  mkdir -p "$AGY_CFG_DIR/rules" "$AGY_CFG_DIR/plugins"

  if [[ -f "$SCRIPT_DIR/antigravity/rules/roxx-core.md" ]]; then
    cp "$SCRIPT_DIR/antigravity/rules/roxx-core.md" "$AGY_CFG_DIR/rules/roxx-core.md"
    log "Antigravity global rule → $AGY_CFG_DIR/rules/roxx-core.md ✓"
  fi
  cp "$SCRIPT_DIR/agents/skills.json" "$AGY_CFG_DIR/skills.json"

  if [[ -d "$SCRIPT_DIR/antigravity/plugins/roxx-vrp-kit" ]]; then
    rm -rf "$AGY_CFG_DIR/plugins/roxx-vrp-kit"
    cp -a "$SCRIPT_DIR/antigravity/plugins/roxx-vrp-kit" "$AGY_CFG_DIR/plugins/roxx-vrp-kit"
    chmod +x "$AGY_CFG_DIR/plugins/roxx-vrp-kit/hooks/"*.sh 2>/dev/null || true
    log "Antigravity plugin → $AGY_CFG_DIR/plugins/roxx-vrp-kit ✓"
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
# STEP 11B — SESSION CLONE + AUTOSTART (clone this setup, open it every boot)
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 11B — Session clone + autostart (open every time)"

SESSION_DIR="$HOME/roxx-opencode-setup"
if [[ ! -d "$SESSION_DIR/.git" ]]; then
  git clone --depth 1 "$GITHUB_URL" "$SESSION_DIR" &>/dev/null \
    && log "session cloned → $SESSION_DIR ✓" \
    || warn "session clone failed (offline?) — retry: git clone $GITHUB_URL $SESSION_DIR"
else
  git -C "$SESSION_DIR" pull --ff-only -q &>/dev/null || true
  log "session clone up to date → $SESSION_DIR ✓"
fi

cp "$SCRIPT_DIR/session/open-session.sh" "$SCRIPTS_DIR/open-session.sh"
chmod +x "$SCRIPTS_DIR/open-session.sh"
log "open-session.sh → $SCRIPTS_DIR ✓"

# 1) cron @reboot
if command -v crontab &>/dev/null; then
  ( crontab -l 2>/dev/null | grep -v "roxx-slave/scripts/open-session.sh"
    echo "@reboot $HOME/.roxx-slave/scripts/open-session.sh" ) | crontab - 2>/dev/null \
    && log "cron @reboot registered ✓" || true
fi

# 2) systemd user unit
if command -v systemctl &>/dev/null && systemctl --user true &>/dev/null 2>&1; then
  mkdir -p "$HOME/.config/systemd/user"
  cp "$SCRIPT_DIR/session/roxx-opencode-session.service" "$HOME/.config/systemd/user/"
  systemctl --user daemon-reload &>/dev/null
  systemctl --user enable roxx-opencode-session.service &>/dev/null \
    && log "systemd user unit roxx-opencode-session enabled ✓" || true
fi

# 3) shell hook — every interactive shell ensures the tmux session exists
for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if ! grep -q "roxx session autostart" "$RC" 2>/dev/null; then
    printf '%s\n' \
      '# ── roxx session autostart (open opencode session in tmux if missing) ──' \
      'if [ -t 1 ] && command -v tmux &>/dev/null && [ -x "$HOME/.roxx-slave/scripts/open-session.sh" ]; then "$HOME/.roxx-slave/scripts/open-session.sh" &>/dev/null & fi' \
      >> "$RC" 2>/dev/null && log "autostart hook → $RC ✓"
  fi
done

log "session autostart registered: cron @reboot + systemd user + shell hook ✓"
log "attach anytime:  tmux attach -t roxx"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 12 — API KEY FALLBACK (only if OmniRoute couldn't auto-provision one)
# ═══════════════════════════════════════════════════════════════════════════
if grep -q "YOUR_OMNIROUTE_API_KEY" "$OC_CONFIG/opencode.jsonc" 2>/dev/null; then
  if $NON_INTERACTIVE; then
    warn "Non-interactive mode: OmniRoute API key still placeholder — edit ~/.config/opencode/opencode.jsonc"
  else
    step "STEP 12 — OmniRoute API Key"
    printf "\n  ${BY}OmniRoute requires an API key (could not auto-provision against remote/locked instance).${NC}\n"
    printf "  Get one from http://localhost:${OMNI_PORT} → API Keys.\n\n"
    read -rp "  Paste API key (or press Enter to skip + edit manually later): " USER_KEY
    if [[ -n "${USER_KEY:-}" ]]; then
      API_KEY="$USER_KEY"
      sed -i "s/YOUR_OMNIROUTE_API_KEY/${USER_KEY}/g" "$OC_CONFIG/opencode.jsonc"
      for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
        [[ -f "$RC" ]] && sed -i "s/YOUR_OMNIROUTE_API_KEY/${USER_KEY}/g" "$RC" 2>/dev/null || true
      done
      log "API key injected into opencode.jsonc + shell RC ✓"
    else
      warn "Skipped — edit manually: nano ~/.config/opencode/opencode.jsonc"
    fi
  fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# BONUS STEP I — AUTO-UPDATE ON EVERY NEW GITHUB RELEASE
# ═══════════════════════════════════════════════════════════════════════════
step "BONUS I — GitHub Release Auto-Updater (via install.sh)"

# Mirror repo locally at ~/.roxx-slave/repo so cron/systemd/roxx-update always works
if [[ "$SCRIPT_DIR" != "$REPO_DIR" ]]; then
  rm -rf "$REPO_DIR"
  mkdir -p "$REPO_DIR"
  cp -a "$SCRIPT_DIR/." "$REPO_DIR/"
  chmod +x "$REPO_DIR/install.sh"
fi

# Stamp installed GitHub release + commit SHA
_cur_rel=$(_github_latest_release)
_cur_sha=""
[[ -d "$REPO_DIR/.git" ]] && _cur_sha=$(git -C "$REPO_DIR" rev-parse HEAD 2>/dev/null || true)
[[ -z "$_cur_sha" ]] && _cur_sha=$(_github_main_sha)
[[ -n "$_cur_rel" ]] && echo "$_cur_rel" > "$RELEASE_FILE" || true
[[ -n "$_cur_sha" ]] && echo "$_cur_sha" > "$COMMIT_FILE" || true
log "Pinned version: release=${_cur_rel:-main} sha=${_cur_sha:0:7} ✓"

# Install `roxx-update` CLI command pointing straight at install.sh --autoupdate
cat > "$BIN_DIR/roxx-update" << EOF
#!/usr/bin/env bash
exec bash "$REPO_DIR/install.sh" --autoupdate "\$@"
EOF
chmod +x "$BIN_DIR/roxx-update"
log "CLI command → $BIN_DIR/roxx-update ✓"

if $INSTALL_AUTOUPDATE; then
  # 1. Cron job (runs every 6 hours, checks GitHub Releases + main commit)
  if command -v crontab &>/dev/null; then
    CRON_CMD="0 */6 * * * ROXX_NONINTERACTIVE=1 bash \"$REPO_DIR/install.sh\" --autoupdate >> \"$SLAVE_DIR/autoupdate.log\" 2>&1"
    ( (crontab -l 2>/dev/null || true) | grep -v "roxx-opencode-setup\|roxx-slave/repo/install.sh"; echo "$CRON_CMD" ) | crontab - 2>/dev/null && \
      log "Cron auto-updater installed (every 6h) ✓" || warn "Could not write crontab"
  fi

  # 2. Systemd timer if systemd is active (fires 2m after boot + every 6h)
  if command -v systemctl &>/dev/null && pidof systemd >/dev/null 2>&1 && [[ $IS_ROOT -eq 1 || -n "$SUDO" ]]; then
    $SUDO tee /etc/systemd/system/roxx-autoupdate.service >/dev/null << EOF
[Unit]
Description=ROXX OpenCode + OmniRoute Auto-Updater on New GitHub Release
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
Environment=ROXX_NONINTERACTIVE=1
Environment=HOME=$HOME
ExecStart=/usr/bin/env bash $REPO_DIR/install.sh --autoupdate
StandardOutput=append:$SLAVE_DIR/autoupdate.log
StandardError=append:$SLAVE_DIR/autoupdate.log
EOF
    $SUDO tee /etc/systemd/system/roxx-autoupdate.timer >/dev/null << EOF
[Unit]
Description=Check GitHub for new ROXX OpenCode releases every 6h

[Timer]
OnBootSec=2min
OnUnitActiveSec=6h
Persistent=true

[Install]
WantedBy=timers.target
EOF
    $SUDO systemctl daemon-reload 2>/dev/null || true
    $SUDO systemctl enable --now roxx-autoupdate.timer 2>/dev/null && \
      log "systemd roxx-autoupdate.timer enabled (boot + every 6h) ✓" || true
  fi
else
  warn "Background auto-updater skipped (--no-autoupdate)"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 13 — END-TO-END READINESS CHECK
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 13 — Verifying OpenCode + OmniRoute readiness"

command -v opencode &>/dev/null && \
  log "OpenCode binary    → $(command -v opencode) (v$(opencode --version 2>/dev/null || echo '?')) ✓" || \
  warn "opencode not in PATH yet"

if [[ -f "$OC_CONFIG/opencode.jsonc" ]] && python3 -m json.tool "$OC_CONFIG/opencode.jsonc" >/dev/null 2>&1; then
  log "OpenCode config    → valid JSON ✓"
else
  warn "OpenCode config missing or invalid JSON"
fi

_verify_key="$API_KEY"
if [[ -z "$_verify_key" && -f "$OC_CONFIG/opencode.jsonc" ]]; then
  _verify_key=$(grep -oE '"apiKey"[[:space:]]*:[[:space:]]*"[^"]+"' "$OC_CONFIG/opencode.jsonc" 2>/dev/null | head -1 | sed -E 's/.*"([^"]+)"$/\1/' || true)
fi

_omni_code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 3 \
  ${_verify_key:+-H "Authorization: Bearer ${_verify_key}"} \
  "http://localhost:${OMNI_PORT}/v1/models" 2>/dev/null || echo "000")
if [[ "$_omni_code" == "200" ]]; then
  _mcount=$(curl -sf --max-time 3 ${_verify_key:+-H "Authorization: Bearer ${_verify_key}"} "http://localhost:${OMNI_PORT}/v1/models" 2>/dev/null | python3 -c "import sys,json; print(len(json.load(sys.stdin).get('data',[])))" 2>/dev/null || echo "?")
  log "OmniRoute gateway  → http://localhost:${OMNI_PORT}/v1 LIVE (${_mcount} models) ✓"
else
  warn "OmniRoute gateway  → HTTP ${_omni_code} on :${OMNI_PORT} (run 'roxx-start' or check dashboard)"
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
log "Arsenal           → $SLAVE_DIR/arsenal/ (50,000 real SKILL.md skills)"
log "Titanium Protocol → $BRAIN_DIR/TITANIUM_PROTOCOL.md (any model)"
log "roxx-agent        → ~/.local/bin/roxx-agent (Kali WSL terminal console)"
log "Brain             → $BRAIN_DIR/"
log "Hunt engine       → $SCRIPTS_DIR/hunt.sh"
log "Healer            → $SCRIPTS_DIR/roxx-healer.sh"
log "Boot banner       → $SCRIPTS_DIR/roxx-banner"
log "OmniRoute dir     → $HOME/.omniroute/ (port :${OMNI_PORT})"
log "Auto-updater      → $REPO_DIR/install.sh --autoupdate"
log "Findings dir      → $FINDINGS_DIR/"
log "Live dashboard    → $FINDINGS_DIR/dashboard/start_dashboard.sh"

printf "\n"
printf "  ${BD}${W}Reload shell:${NC}   source ~/.bashrc\n"
printf "  ${BD}${W}Full AI stack:${NC}  roxx-start\n"
printf "  ${BD}${W}Launch OpenCode:${NC} opencode\n"
printf "  ${BD}${W}Update now:${NC}     roxx-update\n"
printf "  ${BD}${W}Hunt a target:${NC}  hunt target.com\n"
printf "  ${BD}${W}Fix broken tools:${NC} roxx-heal\n"
printf "  ${BD}${W}Test banner:${NC}    roxx-banner\n"
printf "\n"
printf "  ${DM}${R}Born in the abyss. Gets deadlier every session. ☠${NC}\n\n"
