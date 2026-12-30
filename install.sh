#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  ROXX'S SLAVE — MEGA INSTALLER v888 ABYSS                               ║
# ║  NUKE old setup → replenish fresh. One command. Full autonomy.           ║
# ╚══════════════════════════════════════════════════════════════════════════╝
#
# USAGE:
#   bash prereq.sh                       # STEP 0 (separate command): install all system prerequisites
#   bash install.sh                      # nuke old + full fresh install (OpenCode + autoupdate)
#   bash install.sh --config-only        # skip opencode binary download
#   bash install.sh --no-nuke            # skip wipe (append/overwrite only)
#   bash install.sh --no-tools           # skip hunt toolchain auto-downloads (go/apt)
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
#   ├── ROXX Arsenal (100,000 SKILL.md skills) → ~/.roxx-slave/arsenal/ + roxx-arsenal CLI
#   ├── Titanium Protocol (any model)    → ~/.roxx-slave/brain/TITANIUM_PROTOCOL.md
#   ├── roxx-agent (Kali WSL TUI console) → ~/.local/bin/roxx-agent (backed by OpenCode)
#   ├── plugin deps (@opencode-ai/plugin)→ ~/.config/opencode/node_modules/
#   ├── roxx-start (plain OpenCode tmux launcher) → ~/.roxx-slave/scripts/roxx-start
#   ├── roxx-prereq (system prerequisite installer) → ~/.local/bin/roxx-prereq
#   ├── release autoupdater              → ~/.roxx-slave/repo/install.sh --autoupdate (cron + systemd + roxx-update)
#   ├── brain instructions (5 files)     → ~/.roxx-slave/brain/
#   ├── roxx-banner (boot animation)     → ~/.roxx-slave/scripts/roxx-banner
#   ├── roxx-healer (auto-fix broken tools) → ~/.roxx-slave/scripts/roxx-healer.sh
#   ├── hunt.sh (25-phase engine)        → ~/.roxx-slave/scripts/hunt.sh
#   ├── opencode interceptor wrapper     → /usr/local/bin/opencode (or ~/.local/bin)
#   ├── shell aliases                    → ~/.bashrc / ~/.zshrc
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

# ── Auto error solving helpers ────────────────────────────────────────────
FAILED_STEPS=()
ERR_LOG="$HOME/.roxx-slave/install-errors.log"
soft_fail() { warn "$*"; FAILED_STEPS+=("$*"); mkdir -p "$(dirname "$ERR_LOG")" 2>/dev/null; echo "[$(date '+%F %T')] $*" >> "$ERR_LOG" 2>/dev/null || true; }
retry() { local n=3 d=2 i=1; while true; do "$@" && return 0; [[ $i -ge $n ]] && return 1; warn "retry $i/$n failed — retrying in ${d}s: $*"; sleep "$d"; i=$((i+1)); d=$((d*2)); done; }
_err_trap() {
  local rc=$? ln="${1:-?}"
  set +e
  mkdir -p "$HOME/.roxx-slave" 2>/dev/null || true
  echo "[$(date '+%F %T')] installer error line $ln rc=$rc" >> "$HOME/.roxx-slave/install-errors.log" 2>/dev/null || true
  printf "${BR}[AUTO-FIX]${NC} error at line %s — running emergency repair...\n" "$ln" >&2
  local _sudo="${SUDO:-}"
  # emergency repairs: stale apt/dpkg locks, broken dpkg state, DNS
  if command -v apt-get &>/dev/null; then
    $_sudo rm -f /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock /var/cache/apt/archives/lock 2>/dev/null || true
    $_sudo dpkg --configure -a &>/dev/null || true
    $_sudo apt-get -f install -y -qq &>/dev/null || true
  fi
  if command -v curl &>/dev/null && ! curl -fsSL --max-time 6 https://github.com -o /dev/null 2>/dev/null; then
    if [[ ${IS_ROOT:-0} -eq 1 || -n "$_sudo" ]]; then
      printf 'nameserver 1.1.1.1\nnameserver 8.8.8.8\n' | $_sudo tee /etc/resolv.conf >/dev/null 2>&1 || true
    fi
  fi
  # if the healer is already deployed, run it non-interactively to repair tools
  if command -v bash &>/dev/null && [[ -f "${SCRIPTS_DIR:-$HOME/.roxx-slave/scripts}/roxx-healer.sh" ]]; then
    bash "${SCRIPTS_DIR:-$HOME/.roxx-slave/scripts}/roxx-healer.sh" --no-ui &>/dev/null || true
  fi
  printf "${BR}[AUTO-FIX]${NC} repair pass done — see ~/.roxx-slave/install-errors.log; re-run: bash install.sh --no-nuke\n" >&2
  exit "$rc"
}
trap '_err_trap $LINENO' ERR

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GITHUB_REPO="mihirshishulkar-SCOPEX/roxx-opencode-setup"
GITHUB_URL="https://github.com/${GITHUB_REPO}.git"

ORIG_ARGS=("$@")
CONFIG_ONLY=false
DO_NUKE=true
INSTALL_AUTOUPDATE=true
INSTALL_TOOLS=true
NON_INTERACTIVE=false
[[ "${ROXX_NONINTERACTIVE:-0}" == "1" ]] && NON_INTERACTIVE=true
MODE_AUTOUPDATE=false
MODE_CHECK_UPDATE=false
ALREADY_UPDATED=false
NO_SELF_UPDATE=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --config-only)     CONFIG_ONLY=true ;;
    --no-nuke)         DO_NUKE=false ;;
    --no-tools)        INSTALL_TOOLS=false ;;
    --no-autoupdate)   INSTALL_AUTOUPDATE=false ;;
    --no-self-update)  NO_SELF_UPDATE=true ;;
    --already-updated) ALREADY_UPDATED=true ;;
    --non-interactive) NON_INTERACTIVE=true ;;
    --autoupdate)      MODE_AUTOUPDATE=true; NON_INTERACTIVE=true ;;
    --check-update)    MODE_CHECK_UPDATE=true ;;
    -h|--help)
      grep '^# ' "$0" | sed 's/^# //' | head -36
      exit 0 ;;
    *) warn "Unknown arg: $1" ;;
  esac
  shift
done

# ── Detect environment ────────────────────────────────────────────────────
IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO=""; if [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && sudo -n true &>/dev/null 2>&1; then SUDO="sudo -n"; fi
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
# AUTO ERROR SOLVING PRIMITIVES (apt lock/dpkg, retries, DNS, fetch)
# ═══════════════════════════════════════════════════════════════════════════
wait_apt_lock() {
  local waited=0
  while fuser /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock /var/cache/apt/archives/lock >/dev/null 2>&1; do
    [[ $waited -eq 0 ]] && warn "apt lock busy — waiting for other package manager..."
    sleep 3; waited=$((waited+3))
    if [[ $waited -ge 120 ]]; then
      warn "apt lock held >120s — clearing stale locks"
      $SUDO rm -f /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock /var/cache/apt/archives/lock 2>/dev/null || true
      break
    fi
  done
}
fix_apt_state() {
  $SUDO dpkg --configure -a >/dev/null 2>&1 || true
  $SUDO apt-get -f install -y -qq >/dev/null 2>&1 || true
}
fix_dns_install() {
  warn "network/DNS check failed — repairing resolv.conf"
  if [[ $IS_ROOT -eq 1 || -n "$SUDO" ]]; then
    $SUDO mkdir -p /etc/systemd/resolved.conf.d 2>/dev/null || true
    if [[ -d /etc/systemd/resolved.conf.d ]]; then
      printf '[Resolve]\nDNS=1.1.1.1 8.8.8.8\nFallbackDNS=9.9.9.9\n' | $SUDO tee /etc/systemd/resolved.conf.d/roxx-dns.conf >/dev/null 2>&1 || true
      $SUDO systemctl restart systemd-resolved 2>/dev/null || true
    fi
    if ! getent hosts github.com >/dev/null 2>&1; then
      printf 'nameserver 1.1.1.1\nnameserver 8.8.8.8\n' | $SUDO tee /etc/resolv.conf >/dev/null 2>&1 || true
    fi
  fi
  sleep 1
  curl -fsSL --max-time 8 https://github.com -o /dev/null 2>/dev/null || true
}
apt_install_safe() {
  # apt_install_safe PKG... : apt lock wait + dpkg fix + retry update/install + per-pkg fallback
  local pkgs=("$@") p
  [[ ${#pkgs[@]} -eq 0 ]] && return 0
  if ! command -v apt-get &>/dev/null; then warn "apt-get unavailable — cannot auto-install: ${pkgs[*]}"; return 1; fi
  wait_apt_lock
  fix_apt_state
  if ! retry timeout 180 $SUDO apt-get update -qq -o Acquire::Retries=3; then
    fix_dns_install
    $SUDO rm -rf /var/lib/apt/lists/partial/* 2>/dev/null || true
    retry timeout 180 $SUDO apt-get update -qq -o Acquire::Retries=3 || warn "apt update still failing (continuing)"
  fi
  if retry timeout 600 $SUDO apt-get install -y -qq --no-install-recommends       -o Acquire::Retries=3       -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold"       "${pkgs[@]}"; then
    return 0
  fi
  warn "apt batch install failed — repairing dpkg + retrying per package"
  fix_apt_state
  local ok=0
  for p in "${pkgs[@]}"; do
    retry timeout 300 $SUDO apt-get install -y -qq --no-install-recommends "$p" || { warn "package failed: $p"; ok=1; }
  done
  return $ok
}
fetch_retry() {
  # fetch_retry URL OUT [max_time]
  local url="$1" out="$2" mt="${3:-45}"
  retry curl -fsSL --max-time "$mt" "$url" -o "$out"
}
preflight_fix_ownership() {
  # Auto-solve permission errors on pre-existing ROXX paths (e.g. old root-owned install)
  [[ $IS_ROOT -eq 1 || -z "$SUDO" ]] && return 0
  local _paths=(
    "$OC_CONFIG" "$SLAVE_DIR" "$BRAIN_DIR" "$SCRIPTS_DIR" "$FINDINGS_DIR" "$AGENTS_DIR"
    "$HOME/.local/state/opencode" "$HOME/.cache/opencode"
    "$HOME/.gemini/config" "$HOME/tools" "$HOME/.gf" "$HOME/roxx-opencode-setup"
    "$HOME/.config/nuclei" "$HOME/.config/subfinder" "$HOME/.config/httpx"
    "$HOME/.config/katana" "$HOME/.config/h1"
    "$HOME/CLAUDE.md" "$HOME/CLAUDE1.md" "$HOME/OC.md" "$HOME/MASTER_PROMPT.md"
    "$HOME/HUNT_CHECKLIST.md" "$HOME/AGENTS.md"
    "$HOME/ip_rotator.sh" "$HOME/tor_rotator_v2.sh" "$HOME/tor_rotate_daemon.sh"
  )
  local _p _fixed=0
  for _p in "${_paths[@]}"; do
    [[ -e "$_p" ]] || continue
    if [[ ! -w "$_p" ]] || { [[ -d "$_p" ]] && find "$_p" -maxdepth 2 ! -writable -print -quit 2>/dev/null | grep -q .; }; then
      warn "pre-existing $_p not writable by $(id -un) — auto-fixing ownership"
      if $SUDO chown -R "$(id -u):$(id -g)" "$_p" 2>/dev/null; then
        _fixed=1
      else
        soft_fail "ownership fix failed: $_p"
      fi
    fi
  done
  [[ $_fixed -eq 1 ]] && log "ownership auto-fixed for pre-existing ROXX paths ✓"
  return 0
}
preflight_fix_ownership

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
  local sync_tag=""
  if [[ -n "$remote_rel" && "$remote_rel" != "$local_rel" ]]; then
    needs_update=true
    sync_tag="$remote_rel"
    log "[autoupdate] New GitHub release detected: ${local_rel:-none} → ${remote_rel}"
  elif [[ -n "$remote_sha" && "$remote_sha" != "$local_sha" ]]; then
    needs_update=true
    log "[autoupdate] New commit on main detected: ${local_sha:0:7} → ${remote_sha:0:7}"
  fi

  if ! $needs_update; then
    echo "[$(date '+%F %T')] Up to date (release=${local_rel:-none} sha=${local_sha:0:7})"
    exit 0
  fi

  if [[ -n "$sync_tag" ]]; then
    log "[autoupdate] Syncing release ${sync_tag} from GitHub..."
  else
    log "[autoupdate] Syncing latest main commit from GitHub..."
  fi
  if _sync_repo_from_github "$sync_tag"; then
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

  # System-wide banner + old wrappers + roxx-start + legacy gateway remnants
  local _lgw="omni"; _lgw+="route"
  rm -f "$HOME/.local/bin/roxx-banner" \
        "$HOME/.local/bin"/roxx-* \
        "$HOME/.local/bin/opencode" \
        "$HOME/.local/bin/roxx-start" \
        "$HOME/.local/bin/${_lgw}"* 2>/dev/null || true
  $SUDO rm -f /usr/local/bin/roxx-banner \
        /usr/local/bin/roxx-* \
        /usr/local/bin/opencode \
        /usr/local/bin/roxx-start \
        "/usr/local/bin/${_lgw}-bridge.sh" \
        "/usr/local/bin/${_lgw}"* 2>/dev/null || true
  rm -rf "$HOME/.${_lgw}" 2>/dev/null || true
  if command -v systemctl &>/dev/null && systemctl list-unit-files "${_lgw}-bridge.service" &>/dev/null; then
    $SUDO systemctl stop "${_lgw}-bridge.service" 2>/dev/null || true
    $SUDO systemctl disable "${_lgw}-bridge.service" 2>/dev/null || true
    $SUDO rm -f "/etc/systemd/system/${_lgw}-bridge.service" 2>/dev/null || true
  fi
  printf "${BG}[+]${NC} system binaries + legacy gateway bridge wiped\n"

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

  # Strip old ROXX alias + legacy gateway blocks from shell RCs
  for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
    [[ -f "$RC" ]] || continue
    # Remove everything between our block markers
    sed -i "/# ── ROXX'S SLAVE — aliases/,/# ──────────────────────────/d" "$RC" 2>/dev/null || true
    local _lgw_u="omni"; _lgw_u+="route"; _lgw_u="${_lgw_u^^}"
    sed -i "/# ── ROXX ${_lgw_u} GATEWAY/,/# ──────────────────────────/d" "$RC" 2>/dev/null || true
    # Remove racy per-shell autostart hook (launched opencode behind the user's back)
    sed -i "/# ── roxx session autostart/d" "$RC" 2>/dev/null || true
    sed -i "/roxx-slave\/scripts\/open-session\.sh.*&>\/dev\/null & fi/d" "$RC" 2>/dev/null || true
    sed -i "/alias hunt=/d; /alias roxx-heal=/d; /alias roxx-banner=/d" "$RC" 2>/dev/null || true
    sed -i "/alias iot-hunt=/d; /alias rotate-ip=/d; /alias tor-rotate=/d; /alias oc=/d; /alias roxx-update=/d" "$RC" 2>/dev/null || true
    sed -i "/export OPENCODE_THEME=roxx/d" "$RC" 2>/dev/null || true
  done
  printf "${BG}[+]${NC} old shell aliases + gateway env stripped\n"

  printf "${BG}[✓]${NC} ${BD}Old setup fully nuked — installing fresh below...${NC}\n"
}

# ═══════════════════════════════════════════════════════════════════════════
# PREREQUISITES GATE — separate command: bash prereq.sh
# ═══════════════════════════════════════════════════════════════════════════
_roxx_missing_prereqs() {
  local _miss=()
  local _c
  for _c in git curl wget tmux python3 node npm go jq unzip xz; do
    command -v "$_c" &>/dev/null || _miss+=("$_c")
  done
  if command -v python3 &>/dev/null; then
    python3 -m pip --version &>/dev/null 2>&1 || _miss+=(pip)
  else
    _miss+=(pip)
  fi
  local _out=()
  for _c in "${_miss[@]}"; do [[ -n "$_c" ]] && _out+=("$_c"); done
  printf '%s' "${_out[*]:-}"
}

_MISSING="$(_roxx_missing_prereqs)"
if [[ -n "$_MISSING" ]]; then
  log "Missing prerequisites ($_MISSING) — auto-installing everything via prereq.sh..."
  if [[ -f "$SCRIPT_DIR/prereq.sh" ]]; then
    bash "$SCRIPT_DIR/prereq.sh" --yes || soft_fail "prereq.sh reported missing prerequisites: $_MISSING"
  else
    soft_fail "prereq.sh not found and prerequisites missing: $_MISSING"
  fi
  export NVM_DIR="$HOME/.nvm"
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh" 2>/dev/null || true
  _nodebin="$(ls -d "$HOME/.nvm/versions/node"/*/bin 2>/dev/null | sort -V | tail -1 || true)"
  [[ -n "$_nodebin" ]] && export PATH="$_nodebin:$PATH"
  export PATH="$HOME/.local/bin:$HOME/.opencode/bin:$HOME/go/bin:/usr/local/go/bin:$PATH"
  hash -r 2>/dev/null || true
  _STILL_MISSING="$(_roxx_missing_prereqs)"
  if [[ -n "$_STILL_MISSING" ]]; then
    warn "still missing after prereq.sh: $_STILL_MISSING (continuing with available tools)"
  else
    log "all prerequisites installed ✓"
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
  if command -v node &>/dev/null && node --version &>/dev/null && command -v npm &>/dev/null; then return 0; fi
  warn "Node.js/npm missing — auto-installing (nvm → NodeSource → distro)..."
  export NVM_DIR="$HOME/.nvm"
  if [[ ! -s "$NVM_DIR/nvm.sh" ]] && command -v curl &>/dev/null; then
    if fetch_retry https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh /tmp/roxx-nvm-install.sh 30; then
      bash /tmp/roxx-nvm-install.sh &>/dev/null || true
    fi
  fi
  # shellcheck disable=SC1090
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh" 2>/dev/null || true
  if command -v nvm &>/dev/null; then
    if retry nvm install 20 &>/dev/null && nvm alias default 20 &>/dev/null && nvm use 20 &>/dev/null; then
      log "Node.js $(node --version) installed via nvm ✓"
      return 0
    fi
  fi
  export PATH="$HOME/.nvm/versions/node/$(ls "$NVM_DIR/versions/node" 2>/dev/null | sort -V | tail -1 2>/dev/null)/bin:$PATH"
  if command -v node &>/dev/null && command -v npm &>/dev/null; then return 0; fi
  if command -v apt-get &>/dev/null; then
    if retry timeout 60 bash -c 'curl -fsSL https://deb.nodesource.com/setup_20.x | bash -' &>/dev/null; then
      apt_install_safe nodejs && command -v node &>/dev/null && return 0
    fi
    apt_install_safe nodejs npm && command -v node &>/dev/null && return 0
  elif command -v dnf &>/dev/null; then
    retry $SUDO dnf install -y nodejs npm &>/dev/null && return 0
  elif command -v pacman &>/dev/null; then
    retry $SUDO pacman -S --noconfirm --needed nodejs npm &>/dev/null && return 0
  fi
  soft_fail "Node.js/npm could not be auto-installed — run: bash prereq.sh"
  return 1
}

if ! command -v curl &>/dev/null; then
  apt_install_safe curl || die "curl required — run: bash prereq.sh"
fi
_need_node || soft_fail "node/npm missing at STEP 1 (continuing with auto-fix pass at end)"
log "curl  ✓  node $(node --version 2>/dev/null || echo '?')  ✓  npm $(npm --version 2>/dev/null || echo '?') ✓"

# ═══════════════════════════════════════════════════════════════════════════
# STEP 1B — HUNT TOOLCHAIN (auto-download ALL requirements, never fatal)
# ═══════════════════════════════════════════════════════════════════════════
if $INSTALL_TOOLS; then
step "STEP 1B — Hunt toolchain (auto-downloading all requirements)"

  # System packages — only missing ones, via auto-healing apt helper
  _need_pkgs=""
  for _pair in git:git tmux:tmux jq:jq unzip:unzip zip:zip python3:python3 pip:pip3 nmap:nmap sqlmap:sqlmap; do
    _pkg="${_pair%%:*}"; _cmd="${_pair##*:}"
    command -v "$_cmd" &>/dev/null || _need_pkgs="$_need_pkgs $_pkg"
  done
  if [[ -n "${_need_pkgs// /}" ]]; then
    # shellcheck disable=SC2086
    apt_install_safe $_need_pkgs || warn "apt: some packages failed (non-fatal — run: bash prereq.sh)"
  fi
  log "system packages ✓"

  # Go toolchain
  if ! command -v go &>/dev/null; then
    apt_install_safe golang-go || warn "Install Go manually: https://go.dev (non-fatal)"
  fi
  # Self-heal a root-owned/inherited GOPATH when running as a normal user
  if [[ "$HOME" != "/root" && "${GOPATH:-}" == /root* ]]; then
    export GOPATH="$HOME/go"
  fi
  export GOPATH="${GOPATH:-$HOME/go}"
  if ! mkdir -p "$GOPATH/bin" 2>/dev/null; then
    export GOPATH="$HOME/go"
    mkdir -p "$GOPATH/bin"
  fi
  export GOBIN="$GOPATH/bin"
  export PATH="$PATH:$GOBIN:/usr/local/go/bin"

  # Low-end systems (low RAM / few CPUs): serialize Go builds with -p 1 to
  # avoid OOM kills, repeated retries, and healer/UI loops.
  _ROXX_MEM_KB=$(awk '/MemTotal/{print $2}' /proc/meminfo 2>/dev/null || echo 4194304)
  _ROXX_NPROC=$(nproc 2>/dev/null || echo 2)
  _ROXX_GO_JOBS=3
  (( _ROXX_MEM_KB < 4194304 || _ROXX_NPROC < 4 )) && _ROXX_GO_JOBS=2
  (( _ROXX_MEM_KB < 2097152 || _ROXX_NPROC < 2 )) && _ROXX_GO_JOBS=1
  export GOMAXPROCS="${GOMAXPROCS:-$_ROXX_GO_JOBS}"
  log "go build concurrency → $_ROXX_GO_JOBS (mem=${_ROXX_MEM_KB}KB cpus=$_ROXX_NPROC) ✓"

  # Go-based recon/attack tools — all downloaded in parallel
  mkdir -p "$SLAVE_DIR" "$(dirname "$ERR_LOG")" 2>/dev/null || true
  # Go-based recon/attack tools — name|package pairs (root packages have no
  # /cmd suffix in recent releases), all downloaded in parallel
  GO_TOOLS=(
    "subfinder|github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
    "httpx|github.com/projectdiscovery/httpx/cmd/httpx@latest"
    "nuclei|github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest"
    "katana|github.com/projectdiscovery/katana/cmd/katana@latest"
    "ffuf|github.com/ffuf/ffuf/v2@latest"
    "dalfox|github.com/hahwul/dalfox/v2@latest"
    "waybackurls|github.com/tomnomnom/waybackurls@latest"
    "gau|github.com/lc/gau/v2/cmd/gau@latest"
    "anew|github.com/tomnomnom/anew@latest"
    "gf|github.com/tomnomnom/gf@latest"
    "qsreplace|github.com/tomnomnom/qsreplace@latest"
    "subzy|github.com/PentestPad/subzy@latest"
  )
  for _entry in "${GO_TOOLS[@]}"; do
    name="${_entry%%|*}"; pkg="${_entry#*|}"
    command -v "$name" &>/dev/null && { log "go: $name already present ✓"; continue; }
    ( if retry timeout 300 go install -p "$_ROXX_GO_JOBS" "$pkg" &>/dev/null; then
        log "go: downloaded+installed $name ✓"
      else
        echo "[$(date '+%F %T')] go install failed: $pkg" >> "$ERR_LOG" 2>/dev/null || true
        warn "go install failed: $pkg (auto-retried; retry manually: go install $pkg)"
        touch "$SLAVE_DIR/.go-tool-failed"
      fi ) &
    while (( $(jobs -rp 2>/dev/null | wc -l) >= _ROXX_GO_JOBS )); do sleep 0.5; done
  done
  wait
  if [[ -f "$SLAVE_DIR/.go-tool-failed" ]]; then
    rm -f "$SLAVE_DIR/.go-tool-failed"
    soft_fail "one or more Go hunt tool installs failed — AUTO-HEAL will retry"
  fi

  # gf patterns (xss, sqli, ssrf, ...) into ~/.gf
  mkdir -p "$HOME/.gf"
  if [[ ! -f "$HOME/.gf/xss.json" ]]; then
    rm -rf "$HOME/.gf-patterns" 2>/dev/null || true
    if retry git clone --depth 1 https://github.com/1ndianl33t/Gf-Patterns "$HOME/.gf-patterns" &>/dev/null; then
      cp "$HOME/.gf-patterns"/*.json "$HOME/.gf/" 2>/dev/null || true
    else
      for pat in xss sqli ssrf redirect lfi rce idor ssti; do
        fetch_retry "https://raw.githubusercontent.com/1ndianl33t/Gf-Patterns/master/$pat.json" "$HOME/.gf/$pat.json" 20 || true
      done
    fi
    [[ -f "$HOME/.gf/xss.json" ]] && log "gf patterns ✓" || soft_fail "gf patterns download failed"
  fi

  # nuclei templates (large download — skip on low-end systems)
  if command -v nuclei &>/dev/null && (( _ROXX_MEM_KB >= 2097152 && _ROXX_NPROC >= 2 )); then
    timeout 120 nuclei -update-templates -silent &>/dev/null || warn "nuclei templates update failed (non-fatal)"
  else
    warn "nuclei template update skipped on low-resource system (run nuclei -update-templates manually)"
  fi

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
  log "Downloading opencode (auto-retry with fallbacks)..."
  _oc_ok=false
  # Method 1: official installer (retried)
  if fetch_retry https://opencode.ai/install /tmp/roxx-opencode-install.sh 45 && bash /tmp/roxx-opencode-install.sh &>/dev/null; then
    export PATH="$HOME/.opencode/bin:$HOME/.local/bin:$PATH"
    command -v opencode &>/dev/null && _oc_ok=true && log "Installed via opencode.ai/install"
  fi
  # Method 2: npm global (clean cache on retry)
  if ! $_oc_ok && command -v npm &>/dev/null; then
    if retry npm install -g opencode-ai &>/dev/null; then
      _oc_ok=true; log "Installed via npm"
    else
      warn "npm install failed — cleaning npm cache and retrying"
      npm cache clean --force &>/dev/null || true
      if retry npm install -g opencode-ai &>/dev/null; then _oc_ok=true; log "Installed via npm (after cache clean)"; fi
    fi
  fi
  export PATH="$HOME/.opencode/bin:$HOME/.local/bin:$PATH"
  hash -r 2>/dev/null || true
  if $_oc_ok && command -v opencode &>/dev/null && opencode --version &>/dev/null 2>&1; then
    log "opencode $(opencode --version 2>/dev/null) ✓"
  else
    soft_fail "opencode binary install failed — AUTO-HEAL step will retry"
    warn "opencode binary not ready yet — continuing; AUTO-HEAL will retry"
  fi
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

# Plain OpenCode config — no gateway, no API key (built-in free models)
sed "s|/home/roxx|$HOME|g" "$SCRIPT_DIR/config/opencode.jsonc" > "$OC_CONFIG/opencode.jsonc"
if python3 -m json.tool "$OC_CONFIG/opencode.jsonc" >/dev/null 2>&1; then
  log "opencode.jsonc deployed (plain OpenCode · model $(python3 -c "import json,sys;print(json.load(open(sys.argv[1])).get('model',''))" "$OC_CONFIG/opencode.jsonc" 2>/dev/null)) ✓"
else
  warn "deployed opencode.jsonc invalid — forcing fresh copy"
  cp -f "$SCRIPT_DIR/config/opencode.jsonc" "$OC_CONFIG/opencode.jsonc"
  soft_fail "opencode.jsonc JSON validation failed (re-copied raw)"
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

# ROXX Arsenal — 100,000 real SKILL.md skills + any-model Titanium Protocol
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
  log "ROXX Arsenal (100,000 real SKILL.md skills) + Titanium Protocol + CLIs deployed ✓"
else
  warn "arsenal/ missing from repo — skipping 100k-skill library"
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
# roxx-heal + roxx-starter + roxx-start (plain OpenCode launcher)
for _w in roxx-heal roxx-starter roxx-start; do
  if [[ -f "$SCRIPT_DIR/scripts/$_w" ]]; then
    cp -f "$SCRIPT_DIR/scripts/$_w" "$SCRIPTS_DIR/$_w"
    cp -f "$SCRIPT_DIR/scripts/$_w" "$HOME/.local/bin/$_w"
    chmod +x "$SCRIPTS_DIR/$_w" "$HOME/.local/bin/$_w"
  fi
done
# roxx-prereq — re-run prerequisite installer anytime
if [[ -f "$SCRIPT_DIR/prereq.sh" ]]; then
  cp -f "$SCRIPT_DIR/prereq.sh" "$SLAVE_DIR/prereq.sh"
  cp -f "$SCRIPT_DIR/prereq.sh" "$HOME/.local/bin/roxx-prereq"
  chmod +x "$SLAVE_DIR/prereq.sh" "$HOME/.local/bin/roxx-prereq"
fi
log "roxx-heal + roxx-starter + roxx-start + roxx-prereq installed ✓"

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
if ! cp "$SCRIPT_DIR/dashboard/start_dashboard.sh" "$FINDINGS_DIR/dashboard/start_dashboard.sh" 2>/dev/null \
   || ! cp "$SCRIPT_DIR/dashboard/live.html" "$FINDINGS_DIR/dashboard/live.html" 2>/dev/null; then
  warn "dashboard copy hit permissions — auto-fixing ownership of findings/dashboard"
  [[ -n "$SUDO" ]] && $SUDO chown -R "$(id -u):$(id -g)" "$FINDINGS_DIR/dashboard" 2>/dev/null || true
  if cp "$SCRIPT_DIR/dashboard/start_dashboard.sh" "$FINDINGS_DIR/dashboard/start_dashboard.sh" 2>/dev/null \
     && cp "$SCRIPT_DIR/dashboard/live.html" "$FINDINGS_DIR/dashboard/live.html" 2>/dev/null; then
    log "dashboard ownership auto-fixed ✓"
  else
    soft_fail "live dashboard copy failed (permissions on $FINDINGS_DIR/dashboard)"
    warn "live dashboard copy failed — fix with: sudo chown -R \$USER: $FINDINGS_DIR/dashboard"
  fi
fi
if [[ -f "$FINDINGS_DIR/dashboard/start_dashboard.sh" ]]; then
  chmod +x "$FINDINGS_DIR/dashboard/start_dashboard.sh" 2>/dev/null || true
  log "live dashboard launcher → $FINDINGS_DIR/dashboard/start_dashboard.sh ✓"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 9 — OPENCODE INTERCEPTOR WRAPPER
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 9 — OpenCode interceptor wrapper"

# Find the real opencode binary (not a wrapper). Check the whole header, not
# just the shebang: the wrapper uses `#!/usr/bin/env bash` on line 1.
_is_oc_wrapper() {
  local _h
  _h="$(head -c 8192 "$1" 2>/dev/null | tr -d "\0" || true)"
  [[ "$_h" == *"ROXX'S SLAVE — opencode interceptor"* ]]
}
REAL_OC=""
OC_WRAPPER=""
for _c in \
  "$HOME/.opencode/bin/opencode" \
  "$HOME/.local/bin/.opencode-real" \
  "/usr/local/bin/.opencode-real" \
  "/root/.opencode/bin/opencode" \
  "$(command -v opencode 2>/dev/null || true)"; do
  [[ -n "$_c" && -f "$_c" && -x "$_c" ]] || continue
  _is_oc_wrapper "$_c" && continue
  REAL_OC="$_c" && break
done

if [[ -n "$REAL_OC" ]]; then
  WRAPPER_DST="$BIN_DIR/opencode"
  # Backup existing wrapper if it exists
  [[ -f "$WRAPPER_DST" ]] && cp "$WRAPPER_DST" "${WRAPPER_DST}.bak.$(date +%s)" 2>/dev/null || true
  # Pin this install's binary into the wrapper. The preflight in the wrapper
  # prevents the managed-service port race reported on fresh installs.
  sed "s|__ROXX_REAL_OC__|$REAL_OC|g" "$SCRIPT_DIR/scripts/opencode-wrapper.sh" > "$WRAPPER_DST"
  chmod +x "$WRAPPER_DST"
  OC_WRAPPER="$WRAPPER_DST"
  # Keep an unsubstituted template for roxx-heal rebuilds
  cp -f "$SCRIPT_DIR/scripts/opencode-wrapper.sh" "$SCRIPTS_DIR/opencode-wrapper.sh"
  chmod +x "$SCRIPTS_DIR/opencode-wrapper.sh"
  log "Interceptor wrapper → $WRAPPER_DST ✓"
  log "Real binary → $REAL_OC"
else
  warn "Real opencode binary not found — wrapper skipped (banner won't autoload)"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 10 — PLUGIN DEPENDENCIES
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 10 — Plugin dependencies"
if ! command -v npm &>/dev/null; then
  soft_fail "npm missing at STEP 10 — run: bash prereq.sh"
elif ( cd "$OC_CONFIG" && retry npm install --silent &>/dev/null ); then
  log "@opencode-ai/plugin installed ✓"
else
  warn "npm install failed — auto-solving: clean cache + retry"
  npm cache clean --force &>/dev/null || true
  rm -rf "$OC_CONFIG/node_modules" 2>/dev/null || true
  if ( cd "$OC_CONFIG" && retry npm install --silent ); then
    log "@opencode-ai/plugin installed (after npm cache clean + module reset) ✓"
  else
    soft_fail "npm plugin deps install failed — AUTO-HEAL will retry"
    warn "npm install failed — AUTO-HEAL will retry"
  fi
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 11 — SHELL ALIASES
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 11 — Shell aliases"

ALIASES_BLOCK="
# ── ROXX'S SLAVE — aliases (auto-added by installer) ──────────────────
alias hunt='bash \$HOME/.roxx-slave/scripts/hunt.sh'
alias roxx-heal='bash \$HOME/.roxx-slave/scripts/roxx-healer.sh'
alias roxx-starter='bash \$HOME/.roxx-slave/scripts/roxx-healer.sh --ui'
alias roxx-start='bash \$HOME/.roxx-slave/scripts/roxx-start'
alias roxx-prereq='bash \$HOME/.roxx-slave/prereq.sh'
alias roxx-banner='bash \$HOME/.roxx-slave/scripts/roxx-banner'
alias roxx-update='bash \$HOME/.roxx-slave/repo/install.sh --autoupdate'
alias roxx-arsenal='\$HOME/.local/bin/roxx-arsenal'
alias roxx-evolve='\$HOME/.local/bin/roxx-evolve'
alias roxx-cve='\$HOME/.local/bin/roxx-cve'
alias roxx-agent='\$HOME/.local/bin/roxx-agent'
export PATH=\"$BIN_DIR:\$HOME/.local/bin:\$HOME/go/bin:/usr/local/go/bin:\$PATH\"
export OPENCODE_THEME=roxx
# ──────────────────────────────────────────────────────────────────────"

for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ "$RC" == "$HOME/.bashrc" ]] || [[ -f "$RC" ]] || continue
  [[ -f "$RC" ]] || touch "$RC"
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
      if ( cd "$TOOLS_DIR/roxxproxy" && retry timeout 240 go build -o roxxproxy . &>/dev/null ); then
        log "roxxproxy binary built ✓"
      else
        soft_fail "roxxproxy build failed"
        warn "roxxproxy build failed — run: cd ~/tools/roxxproxy && go build"
      fi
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
# STEP 11B — SESSION CLONE + AUTOSTART (clone this setup, open it every boot)
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 11B — Session clone + autostart (open every time)"

SESSION_DIR="$HOME/roxx-opencode-setup"
if [[ ! -d "$SESSION_DIR/.git" ]]; then
  if retry git clone --depth 1 "$GITHUB_URL" "$SESSION_DIR" &>/dev/null; then
    log "session cloned → $SESSION_DIR ✓"
  else
    soft_fail "session clone failed (offline?)"
    warn "session clone failed (offline?) — retry: git clone $GITHUB_URL $SESSION_DIR"
  fi
else
  retry git -C "$SESSION_DIR" pull --ff-only -q &>/dev/null || warn "session clone pull failed (offline? non-fatal)"
  log "session clone up to date → $SESSION_DIR ✓"
fi

cp "$SCRIPT_DIR/session/open-session.sh" "$SCRIPTS_DIR/open-session.sh"
chmod +x "$SCRIPTS_DIR/open-session.sh"
log "open-session.sh → $SCRIPTS_DIR ✓"

# 1) cron @reboot + periodic auto-heal job (install/enable cron if missing)
if ! command -v crontab &>/dev/null && command -v apt-get &>/dev/null; then
  log "cron missing — auto-installing cron daemon..."
  apt_install_safe cron || warn "cron install failed (systemd user autostart still available)"
fi
if command -v crontab &>/dev/null; then
  if [[ $IS_ROOT -eq 1 || -n "$SUDO" ]]; then
    $SUDO systemctl enable --now cron &>/dev/null 2>&1 || \
    $SUDO systemctl enable --now crond &>/dev/null 2>&1 || \
    $SUDO service cron start &>/dev/null 2>&1 || true
  fi
  ( crontab -l 2>/dev/null | grep -v "roxx-slave/scripts/open-session.sh" | grep -v "roxx-healer.sh --no-ui"
    echo "@reboot $HOME/.roxx-slave/scripts/open-session.sh"
    echo "15 3 * * * ROXX_NONINTERACTIVE=1 bash \"$SCRIPTS_DIR/roxx-healer.sh\" --no-ui >> \"$SLAVE_DIR/heal-cron.log\" 2>&1" ) | crontab - 2>/dev/null \
    && log "cron @reboot + daily auto-heal registered ✓" || warn "Could not write crontab (autostart)"
else
  warn "cron unavailable — @reboot/auto-heal cron jobs skipped"
fi

# 2) systemd user unit
if command -v systemctl &>/dev/null && systemctl --user show-environment >/dev/null 2>&1; then
  mkdir -p "$HOME/.config/systemd/user"
  cp "$SCRIPT_DIR/session/roxx-opencode-session.service" "$HOME/.config/systemd/user/"
  systemctl --user daemon-reload &>/dev/null
  systemctl --user enable roxx-opencode-session.service &>/dev/null \
    && log "systemd user unit roxx-opencode-session enabled ✓" || true
fi

# 3) No per-interactive-shell hook: launching a hidden OpenCode TUI from
# .bashrc raced with the user's own `opencode` launch for the managed service
# port (GHSA-rp8g-c8hm-hvrp). Boot autostart stays on cron + systemd user;
# use `roxx-start` to open/attach the tmux session on demand.
for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ -f "$RC" ]] || continue
  if grep -q "roxx session autostart\|roxx-slave/scripts/open-session.sh" "$RC" 2>/dev/null; then
    sed -i "/# ── roxx session autostart/d" "$RC" 2>/dev/null || true
    sed -i "/roxx-slave\/scripts\/open-session\.sh.*&>\/dev\/null & fi/d" "$RC" 2>/dev/null || true
    log "removed legacy per-shell autostart hook from $RC ✓"
  fi
done

log "session autostart registered: cron @reboot + systemd user (use roxx-start for on-demand) ✓"
log "attach anytime:  tmux attach -t roxx"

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
Description=ROXX OpenCode Auto-Updater on New GitHub Release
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
# AUTO ERROR SOLVING — self-heal install failures before verification
# ═══════════════════════════════════════════════════════════════════════════
step "AUTO-HEAL — automatically solving install errors"

_auto_fixed=0
# 1) network / DNS
if ! retry curl -fsSL --max-time 8 https://github.com -o /dev/null 2>/dev/null; then
  warn "network down — repairing DNS/resolv.conf"
  if [[ $IS_ROOT -eq 1 || -n "$SUDO" ]]; then
    printf 'nameserver 1.1.1.1\nnameserver 8.8.8.8\n' | $SUDO tee /etc/resolv.conf >/dev/null 2>&1 || true
  fi
  _auto_fixed=1
fi
# 2) PATH + nvm rehydrate
[[ -s "$HOME/.nvm/nvm.sh" ]] && source "$HOME/.nvm/nvm.sh" 2>/dev/null || true
export PATH="$PATH:$HOME/.local/bin:$HOME/.opencode/bin:$HOME/go/bin:/usr/local/go/bin:$HOME/.nvm/versions/node/$(ls "$HOME/.nvm/versions/node" 2>/dev/null | sort -V | tail -1 2>/dev/null)/bin"
# 3) node/npm missing → reinstall
if ! command -v node &>/dev/null || ! command -v npm &>/dev/null; then
  warn "node/npm missing — auto-installing"
  _need_node && _auto_fixed=1
fi
# 4) OpenCode binary missing → retry methods
if ! command -v opencode &>/dev/null; then
  warn "opencode binary missing — auto-reinstalling"
  if retry curl -fsSL --max-time 40 https://opencode.ai/install | bash &>/dev/null; then
    export PATH="$HOME/.opencode/bin:$HOME/.local/bin:$PATH"
    _auto_fixed=1
  elif command -v npm &>/dev/null && retry npm install -g opencode-ai &>/dev/null; then
    _auto_fixed=1
  else
    soft_fail "opencode binary could not be auto-installed — healer will retry"
  fi
fi
# 5) plugin node_modules missing → clean cache + reinstall
if [[ -f "$OC_CONFIG/package.json" && ! -d "$OC_CONFIG/node_modules/@opencode-ai" ]]; then
  warn "node_modules incomplete — npm cache clean + reinstall"
  ( cd "$OC_CONFIG" && npm cache clean --force &>/dev/null; retry npm install --silent ) && _auto_fixed=1 || soft_fail "npm plugin deps install failed"
fi
# 6) config JSON broken → restore canonical + validate
if [[ ! -f "$OC_CONFIG/opencode.jsonc" ]] || ! python3 -m json.tool "$OC_CONFIG/opencode.jsonc" >/dev/null 2>&1; then
  warn "opencode.jsonc invalid/missing — restoring from setup"
  sed "s|/home/roxx|$HOME|g" "$SCRIPT_DIR/config/opencode.jsonc" > "$OC_CONFIG/opencode.jsonc"
  _auto_fixed=1
fi
# 7) roxx-agent / arsenal sanity
if [[ ! -x "$HOME/.local/bin/roxx-agent" && -f "$SCRIPT_DIR/agent/roxx-agent.py" ]]; then
  cp -f "$SCRIPT_DIR/agent/roxx-agent.py" "$HOME/.local/bin/roxx-agent" && chmod +x "$HOME/.local/bin/roxx-agent" && _auto_fixed=1
fi
if [[ $( (find "$SLAVE_DIR/arsenal/skills" -name SKILL.md 2>/dev/null || true) | wc -l ) -lt 100000 && -d "$SCRIPT_DIR/arsenal/skills" ]]; then
  warn "arsenal incomplete — re-copying skills"
  mkdir -p "$SLAVE_DIR/arsenal/skills"
  cp -a "$SCRIPT_DIR/arsenal/skills/." "$SLAVE_DIR/arsenal/skills/" 2>/dev/null || true
  cp -f "$SCRIPT_DIR/arsenal/manifest.json" "$SLAVE_DIR/arsenal/manifest.json" 2>/dev/null || true
  _auto_fixed=1
fi
# 8) run the mega healer if anything failed or was fixed
if [[ ${#FAILED_STEPS[@]} -gt 0 || $_auto_fixed -eq 1 ]]; then
  log "failures/fixes detected (${#FAILED_STEPS[@]} failed, fixed=$_auto_fixed) — running mega healer"
  if [[ -f "$SCRIPTS_DIR/roxx-healer.sh" ]]; then
    bash "$SCRIPTS_DIR/roxx-healer.sh" --no-ui &>/dev/null || true
    log "mega healer pass complete — re-verifying below"
  fi
  hash -r 2>/dev/null || true
fi
if [[ ${#FAILED_STEPS[@]} -gt 0 ]]; then
  warn "auto-solved with fallbacks; logged items: ${#FAILED_STEPS[@]} (see $ERR_LOG)"
fi

# ═══════════════════════════════════════════════════════════════════════════
# STEP 13 — END-TO-END READINESS CHECK (auto-fix on failure)
# ═══════════════════════════════════════════════════════════════════════════
step "STEP 13 — Verifying OpenCode readiness"

export PATH="$PATH:$HOME/.local/bin:$HOME/.opencode/bin:$PATH"
if command -v opencode &>/dev/null && opencode --version &>/dev/null 2>&1; then
  log "OpenCode binary    → $(command -v opencode) (v$(opencode --version 2>/dev/null || echo '?')) ✓"
else
  warn "opencode not ready — final auto-repair attempt"
  if [[ -f "$SCRIPTS_DIR/roxx-healer.sh" ]]; then bash "$SCRIPTS_DIR/roxx-healer.sh" --no-ui &>/dev/null || true; fi
  hash -r 2>/dev/null || true
  if command -v opencode &>/dev/null && opencode --version &>/dev/null 2>&1; then
    log "OpenCode binary    → $(command -v opencode) (v$(opencode --version 2>/dev/null)) ✓ (auto-fixed)"
  else
    warn "opencode not in PATH yet — launch a new shell or run: roxx-heal"
  fi
fi

# Managed background service preflight — auto-moves to a free port if the
# default/configured port is already owned by another OpenCode instance.
if [[ -n "${OC_WRAPPER:-}" && -x "$OC_WRAPPER" ]]; then
  if ROXX_PREFLIGHT_ONLY=1 "$OC_WRAPPER" --version >/dev/null 2>&1; then
    _svc_port=$(sed -n 's/.*"port"[[:space:]]*:[[:space:]]*\([0-9][0-9]*\).*/\1/p' "$OC_CONFIG/service.json" 2>/dev/null | head -n1)
    log "OpenCode service   → ready on 127.0.0.1:${_svc_port:-49374} ✓"
  else
    warn "OpenCode service preflight failed — run opencode once to inspect"
  fi
fi

if [[ -f "$OC_CONFIG/opencode.jsonc" ]] && python3 -m json.tool "$OC_CONFIG/opencode.jsonc" >/dev/null 2>&1; then
  _cfg_model=$(python3 -c "import json,sys;print(json.load(open(sys.argv[1])).get('model',''))" "$OC_CONFIG/opencode.jsonc" 2>/dev/null || true)
  log "OpenCode config    → valid JSON · model ${_cfg_model:-unset} ✓"
else
  warn "OpenCode config invalid — restoring canonical config"
  sed "s|/home/roxx|$HOME|g" "$SCRIPT_DIR/config/opencode.jsonc" > "$OC_CONFIG/opencode.jsonc"
  python3 -m json.tool "$OC_CONFIG/opencode.jsonc" >/dev/null 2>&1 && log "OpenCode config    → restored + valid JSON ✓" || soft_fail "opencode.jsonc could not be validated"
fi

# session autostart / agent sanity
[[ -x "$HOME/.local/bin/roxx-agent" ]] && log "roxx-agent         → $(command -v roxx-agent 2>/dev/null || echo "$HOME/.local/bin/roxx-agent") ✓" || warn "roxx-agent missing — will be repaired on next roxx-heal"
_skill_count=$( (find "$SLAVE_DIR/arsenal/skills" -name SKILL.md 2>/dev/null || true) | wc -l | tr -d ' ')
[[ "$_skill_count" -ge 100000 ]] && log "Arsenal            → ${_skill_count} real SKILL.md skills ✓" || warn "Arsenal → ${_skill_count} skills (expected 100000) — run roxx-heal"
command -v tmux &>/dev/null && log "tmux               → $(tmux -V) ✓" || warn "tmux missing — re-run: bash prereq.sh"

# Hunt toolchain completeness — auto-repair anything missing via the healer
_ROXX_TOOLS=(subfinder httpx nuclei katana ffuf dalfox waybackurls gau anew gf qsreplace subzy nmap sqlmap)
_roxx_missing_tools() {
  local t n=0
  for t in "${_ROXX_TOOLS[@]}"; do command -v "$t" &>/dev/null || n=$((n+1)); done
  printf '%s' "$n"
}
_missing_n="$(_roxx_missing_tools)"
if [[ "$_missing_n" == "0" ]]; then
  log "Hunt toolchain     → all ${#_ROXX_TOOLS[@]} tools present ✓"
else
  warn "Hunt toolchain     → $_missing_n missing — running healer tool repair"
  if [[ -f "$SCRIPTS_DIR/roxx-healer.sh" ]]; then bash "$SCRIPTS_DIR/roxx-healer.sh" --no-ui &>/dev/null || true; fi
  export PATH="$PATH:$HOME/go/bin:/usr/local/go/bin:$HOME/.local/bin"
  hash -r 2>/dev/null || true
  _missing_n="$(_roxx_missing_tools)"
  [[ "$_missing_n" == "0" ]] && log "Hunt toolchain     → all ${#_ROXX_TOOLS[@]} tools present ✓ (auto-fixed)" || warn "Hunt toolchain     → $_missing_n still missing (run: roxx-heal)"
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
log "Arsenal           → $SLAVE_DIR/arsenal/ (100,000 real SKILL.md skills)"
log "Titanium Protocol → $BRAIN_DIR/TITANIUM_PROTOCOL.md (any model)"
log "roxx-agent        → ~/.local/bin/roxx-agent (Kali WSL terminal console)"
log "Brain             → $BRAIN_DIR/"
log "Hunt engine       → $SCRIPTS_DIR/hunt.sh"
log "Healer            → $SCRIPTS_DIR/roxx-healer.sh"
log "Prereqs           → $SLAVE_DIR/prereq.sh"
log "Boot banner       → $SCRIPTS_DIR/roxx-banner"
log "Launcher          → $SCRIPTS_DIR/roxx-start (plain OpenCode in tmux)"
log "Auto-updater      → $REPO_DIR/install.sh --autoupdate"
log "Findings dir      → $FINDINGS_DIR/"
log "Live dashboard    → $FINDINGS_DIR/dashboard/start_dashboard.sh"

printf "\n"
printf "  ${BD}${W}Reload shell:${NC}   source ~/.bashrc\n"
printf "  ${BD}${W}Launch OpenCode (tmux):${NC} roxx-start\n"
printf "  ${BD}${W}OpenCode directly:${NC}     opencode\n"
printf "  ${BD}${W}Update now:${NC}     roxx-update\n"
printf "  ${BD}${W}Hunt a target:${NC}  hunt target.com\n"
printf "  ${BD}${W}Fix broken tools:${NC} roxx-heal\n"
printf "  ${BD}${W}Test banner:${NC}    roxx-banner\n"
printf "\n"
printf "  ${DM}${R}Born in the abyss. Gets deadlier every session. ☠${NC}\n\n"
