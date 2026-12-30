#!/usr/bin/env bash
# ══════════════════════════════════════════════════════════════════════════
#  ROXX'S SLAVE — PREREQUISITES INSTALLER
#  Separate command: installs EVERY system prerequisite for roxx-opencode-setup.
#    bash prereq.sh            # interactive-friendly, no prompts anyway
#    bash prereq.sh --yes      # unattended (used by install.sh --non-interactive)
#  Installs: git curl wget ca-certificates tmux python3 python3-pip
#            python3-venv build-essential jq unzip zip xz-utils gnupg
#            golang-go nmap sqlmap dnsutils + Node.js 20 LTS (nvm / NodeSource)
# ══════════════════════════════════════════════════════════════════════════
set -uo pipefail

R=$'\e[0;31m'; G=$'\e[0;32m'; Y=$'\e[0;33m'; B=$'\e[1m'; N=$'\e[0m'
log()  { printf "${G}[prereq]${N} %s\n" "$*"; }
warn() { printf "${Y}[prereq]${N} %s\n" "$*"; }
err()  { printf "${R}[prereq]${N} %s\n" "$*"; }
step() { printf "\n${B}── %s ──${N}\n" "$*"; }

ASSUME_YES=false
for a in "$@"; do case "$a" in --yes|-y) ASSUME_YES=true ;; esac; done

IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO=""; if [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && sudo -n true &>/dev/null 2>&1; then SUDO="sudo -n"; fi
if [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && [[ -z "$SUDO" ]]; then
  warn "passwordless sudo unavailable — system package installs will be skipped; run install as root or configure sudo -n"
fi

export DEBIAN_FRONTEND=noninteractive
export PATH="$PATH:$HOME/.local/bin:$HOME/.nvm/versions/node/$(ls "$HOME/.nvm/versions/node" 2>/dev/null | sort -V | tail -1 2>/dev/null)/bin:$HOME/go/bin:/usr/local/go/bin"

retry() {
  local n="${RETRY_COUNT:-4}" d=2 i=1
  while true; do
    "$@" && return 0
    [[ $i -ge $n ]] && return 1
    warn "attempt $i failed — retrying in ${d}s: $*"
    sleep "$d"; i=$((i+1)); d=$((d*2))
  done
}

# ── DNS / network self-heal ───────────────────────────────────────────────
fix_dns() {
  if curl -fsSL --max-time 6 https://github.com -o /dev/null 2>/dev/null; then return 0; fi
  warn "network check failed — attempting DNS/route self-heal..."
  if [[ $IS_ROOT -eq 1 || -n "$SUDO" ]]; then
    $SUDO mkdir -p /etc/systemd/resolved.conf.d 2>/dev/null || true
    if [[ -d /etc/systemd/resolved.conf.d ]]; then
      printf '[Resolve]\nDNS=1.1.1.1 8.8.8.8\nFallbackDNS=9.9.9.9\n' | $SUDO tee /etc/systemd/resolved.conf.d/roxx-dns.conf >/dev/null 2>&1 || true
      $SUDO systemctl restart systemd-resolved 2>/dev/null || true
    fi
    if ! grep -q '^nameserver' /etc/resolv.conf 2>/dev/null; then
      printf 'nameserver 1.1.1.1\nnameserver 8.8.8.8\n' | $SUDO tee /etc/resolv.conf >/dev/null 2>&1 || true
    else
      # replace broken 127.0.0.53 resolver if it is not answering
      if ! getent hosts github.com >/dev/null 2>&1; then
        printf 'nameserver 1.1.1.1\nnameserver 8.8.8.8\n' | $SUDO tee /etc/resolv.conf >/dev/null 2>&1 || true
      fi
    fi
    if command -v ip &>/dev/null; then $SUDO ip link set dev eth0 up 2>/dev/null || true; fi
  fi
  sleep 1
  curl -fsSL --max-time 8 https://github.com -o /dev/null 2>/dev/null
}

# ── apt helpers with lock + dpkg error auto-solving ───────────────────────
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

fix_dpkg() {
  $SUDO dpkg --configure -a >/dev/null 2>&1 || true
  $SUDO apt-get -f install -y -qq >/dev/null 2>&1 || true
}

apt_install() {
  command -v apt-get &>/dev/null || return 2
  wait_apt_lock
  fix_dpkg
  local pkgs=("$@")
  if ! retry timeout 180 $SUDO apt-get update -qq -o Acquire::Retries=3; then
    warn "apt update failed — healing DNS + lists"
    fix_dns || true
    $SUDO rm -rf /var/lib/apt/lists/partial/* 2>/dev/null || true
    retry timeout 180 $SUDO apt-get update -qq -o Acquire::Retries=3 || warn "apt update still failing (continuing)"
  fi
  retry timeout 600 $SUDO apt-get install -y -qq --no-install-recommends -o Acquire::Retries=3 -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" "${pkgs[@]}" || {
    warn "apt install batch failed — fixing dpkg and retrying per-package"
    fix_dpkg
    local p
    for p in "${pkgs[@]}"; do
      retry timeout 300 $SUDO apt-get install -y -qq --no-install-recommends "$p" || warn "package failed: $p"
    done
  }
}

# ── OS packages ───────────────────────────────────────────────────────────
install_system_packages() {
  step "System packages"
  local WANT=(git curl wget ca-certificates tmux python3 python3-pip python3-venv
              build-essential jq unzip zip xz-utils gnupg lsb-release cron
              golang-go nmap sqlmap dnsutils iproute2)
  # only install what is actually missing (fast upgrades, no needless downloads)
  local PKGS=() p
  for p in "${WANT[@]}"; do
    case "$p" in
      ca-certificates)    [[ -f /etc/ssl/certs/ca-certificates.crt ]] && continue ;;
      python3)            command -v python3 &>/dev/null && continue ;;
      python3-pip)        python3 -m pip --version &>/dev/null 2>&1 && continue ;;
      python3-venv)       python3 -c "import venv" &>/dev/null 2>&1 && continue ;;
      build-essential)    command -v make &>/dev/null && command -v gcc &>/dev/null && continue ;;
      golang-go)          command -v go &>/dev/null && continue ;;
      lsb-release)        command -v lsb_release &>/dev/null && continue ;;
      dnsutils)           command -v dig &>/dev/null && continue ;;
      iproute2)           command -v ip &>/dev/null && continue ;;
      gnupg)              command -v gpg &>/dev/null && continue ;;
      cron)               command -v crontab &>/dev/null && continue ;;
      xz-utils)           command -v xz &>/dev/null && continue ;;
      *)                  command -v "$p" &>/dev/null && continue ;;
    esac
    PKGS+=("$p")
  done
  if [[ ${#PKGS[@]} -eq 0 ]]; then
    log "all system packages already present ✓"
    return 0
  fi
  log "installing missing packages: ${PKGS[*]}"
  if command -v apt-get &>/dev/null; then
    apt_install "${PKGS[@]}"
  elif command -v dnf &>/dev/null; then
    retry $SUDO dnf install -y git curl wget ca-certificates tmux python3 python3-pip jq unzip zip xz gcc make golang nmap || warn "dnf: some packages failed"
  elif command -v pacman &>/dev/null; then
    retry $SUDO pacman -Sy --noconfirm --needed git curl wget ca-certificates tmux python python-pip jq unzip zip xz base-devel go nmap || warn "pacman: some packages failed"
  else
    warn "Unsupported package manager — install git curl wget tmux python3 python3-pip build-essential jq unzip xz-utils go manually"
  fi

  # pip sanity (ensurepip if missing)
  if ! python3 -m pip --version &>/dev/null; then
    warn "pip missing — bootstrapping with ensurepip"
    python3 -m ensurepip --upgrade &>/dev/null || \
      (command -v apt-get &>/dev/null && apt_install python3-pip) || true
  fi
  if ! command -v pip3 &>/dev/null && python3 -m pip --version &>/dev/null; then
    mkdir -p "$HOME/.local/bin"
    printf '#!/usr/bin/env bash\nexec python3 -m pip "$@"\n' > "$HOME/.local/bin/pip3"
    chmod +x "$HOME/.local/bin/pip3"
    export PATH="$HOME/.local/bin:$PATH"
  fi
  log "system packages ready"
}

# ── Node.js 20 LTS (existing → nvm → NodeSource → apt) ────────────────────
node_ok() {
  command -v node &>/dev/null && command -v npm &>/dev/null || return 1
  local major; major=$(node -v 2>/dev/null | sed -E 's/^v([0-9]+).*/\1/')
  [[ -n "$major" && "$major" -ge 18 ]]
}

install_node() {
  step "Node.js 20 LTS + npm"
  if node_ok; then log "node $(node -v) + npm $(npm -v) already present ✓"; return 0; fi

  export NVM_DIR="$HOME/.nvm"
  # 1) nvm
  if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
    retry curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh -o /tmp/roxx-nvm-install.sh && \
      bash /tmp/roxx-nvm-install.sh &>/dev/null || warn "nvm installer failed"
  fi
  # shellcheck disable=SC1090
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh" 2>/dev/null || true
  if command -v nvm &>/dev/null; then
    if retry nvm install 20 && nvm alias default 20 >/dev/null 2>&1 && nvm use 20 >/dev/null 2>&1; then
      log "node $(node -v) installed via nvm ✓"
    fi
  fi
  # 2) NodeSource
  if ! node_ok && command -v apt-get &>/dev/null; then
    warn "nvm route incomplete — trying NodeSource 20.x"
    if retry curl -fsSL https://deb.nodesource.com/setup_20.x -o /tmp/roxx-nodesource.sh && $SUDO bash /tmp/roxx-nodesource.sh &>/dev/null; then
      apt_install nodejs
    fi
  fi
  # 3) distro fallback
  if ! node_ok && command -v apt-get &>/dev/null; then
    warn "trying distro nodejs/npm"
    apt_install nodejs npm
  fi
  node_ok && log "node $(node -v) + npm $(npm -v) ✓" || err "Node.js/npm still missing — install manually: https://nodejs.org"
}

# ── Go sanity ──────────────────────────────────────────────────────────────
check_go() {
  step "Go toolchain"
  if command -v go &>/dev/null; then log "go $(go version | awk '{print $3}') ✓"; return 0; fi
  if command -v apt-get &>/dev/null; then apt_install golang-go; fi
  if command -v go &>/dev/null; then log "go $(go version | awk '{print $3}') ✓"
  else warn "go missing — Go-based hunt tools will be skipped (install: https://go.dev/dl/)"; fi
}

# ── main ───────────────────────────────────────────────────────────────────
step "ROXX prerequisites — starting"
fix_dns || warn "network check still failing — will keep retrying during installs"
install_system_packages
install_node
check_go

# persist PATH bits so new shells find node/go/local bins
for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [[ -f "$RC" ]] || continue
  grep -q 'ROXX PREREQ PATH' "$RC" 2>/dev/null && continue
  printf '%s\n' '# ── ROXX PREREQ PATH ──' \
    'export PATH="$PATH:$HOME/.local/bin:$HOME/go/bin:/usr/local/go/bin:$HOME/.nvm/versions/node/$(ls "$HOME/.nvm/versions/node" 2>/dev/null | sort -V | tail -1)/bin"' >> "$RC" 2>/dev/null || true
done

# ── verify ─────────────────────────────────────────────────────────────────
step "Verification"
[[ -s "$HOME/.nvm/nvm.sh" ]] && source "$HOME/.nvm/nvm.sh" 2>/dev/null || true
MISSING=()
for c in git curl wget tmux python3 node npm jq unzip xz go crontab; do
  if command -v "$c" >/dev/null 2>&1; then
    printf "  %-8s ✓ %s\n" "$c" "$(command -v "$c")"
  else
    printf "  %-8s ✗ MISSING\n" "$c"
    MISSING+=("$c")
  fi
done
python3 -m pip --version >/dev/null 2>&1 && printf "  %-8s ✓ pip\n" "pip" || { printf "  %-8s ✗ MISSING\n" "pip"; MISSING+=(pip); }
command -v make >/dev/null 2>&1 && printf "  %-8s ✓ build-essential\n" "make" || { printf "  %-8s ✗ MISSING\n" "make"; MISSING+=(make); }

if [[ ${#MISSING[@]} -eq 0 ]]; then
  log "ALL PREREQUISITES READY — now run: bash install.sh"
  exit 0
else
  err "Still missing: ${MISSING[*]}"
  err "Re-run: bash prereq.sh   (or install these packages manually, then run bash install.sh)"
  exit 1
fi
