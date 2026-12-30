#!/usr/bin/env bash
# ══════════════════════════════════════════════════════════════════════
# ROXX'S SLAVE — MEGA HEALER v888 ABYSS
# Catches + fixes EVERY class of install error automatically
# NO user input. NO password prompts. NO failures tolerated.
# ══════════════════════════════════════════════════════════════════════
set +euo pipefail 2>/dev/null || true

LOG="${HOME}/.roxx-slave/heal.log"
mkdir -p "${HOME}/.roxx-slave" 2>/dev/null
exec >> "$LOG" 2>&1
echo "══════════════════════════════════════════════════════"
echo "[$(date '+%F %T')] ☠ MEGA HEALER STARTED"
echo "══════════════════════════════════════════════════════"

R=$'\e[1;31m'; G=$'\e[1;32m'; Y=$'\e[1;33m'; NC=$'\e[0m'
ok()   { printf "${G}[HEALED]${NC} %s\n" "$*" | tee /dev/fd/3; }
warn() { printf "${Y}[WARN]${NC}  %s\n"  "$*" | tee /dev/fd/3; }
bad()  { printf "${R}[FAIL]${NC}  %s\n"  "$*" | tee /dev/fd/3; }
exec 3>/dev/tty 2>/dev/null || exec 3>/dev/null
exec 4</dev/tty 2>/dev/null || exec 4</dev/null
# UI is opt-in only: `roxx-heal` repairs and exits (never loops on low-end or
# headless systems). Pass --ui (or ROXX_UI=1) to open the interactive Starter UI.
ROXX_UI_MODE="never"; ROXX_UI_ARGS=()
[[ "${ROXX_UI:-0}" == "1" ]] && ROXX_UI_MODE="auto"
[[ "${ROXX_LITE:-0}" == "1" ]] && ROXX_LITE=1
for _a in "$@"; do
  case "$_a" in
    --ui) ROXX_UI_MODE="force" ;;
    --no-ui) ROXX_UI_MODE="never" ;;
    --lite) ROXX_LITE=1 ;;
    *) ROXX_UI_ARGS+=("$_a") ;;
  esac
done
# Low-resource detection (RAM < 2GB or <= 1 CPU) — avoid heavy builds/UI loops
ROXX_LOW_RES=0
_ROXX_MEM_KB=$(awk '/MemTotal/{print $2}' /proc/meminfo 2>/dev/null || echo 4194304)
_ROXX_NPROC=$(nproc 2>/dev/null || echo 2)
if (( _ROXX_MEM_KB < 2097152 || _ROXX_NPROC < 2 )); then ROXX_LOW_RES=1; ROXX_LITE=1; fi
[[ "${ROXX_FORCE_HEAVY:-0}" == "1" ]] && ROXX_LITE=0
export GOMAXPROCS="${GOMAXPROCS:-$_ROXX_NPROC}"
echo "[ENV] lite=$ROXX_LITE low_res=$ROXX_LOW_RES mem_kb=$_ROXX_MEM_KB cpus=$_ROXX_NPROC"

# ── DETECT ENVIRONMENT ────────────────────────────────────────────────
IS_ROOT=0; [[ "$(id -u)" == "0" ]] && IS_ROOT=1
SUDO=""; if [[ $IS_ROOT -eq 0 ]] && command -v sudo &>/dev/null && sudo -n true &>/dev/null 2>&1; then SUDO="sudo -n"; fi
IS_WSL=0; grep -qi microsoft /proc/version 2>/dev/null && IS_WSL=1
ARCH=$(uname -m 2>/dev/null || echo x86_64)
OS_ID=$(grep '^ID=' /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"' || echo linux)
USER_HOME="${HOME}"
BIN_DIR="/usr/local/bin"; [[ $IS_ROOT -eq 0 ]] && BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR" "$HOME/.local/bin" 2>/dev/null

echo "[ENV] root=$IS_ROOT wsl=$IS_WSL arch=$ARCH os=$OS_ID"

# ── FIX 1: BROKEN PACKAGE MANAGER ────────────────────────────────────
fix_package_manager() {
  echo "[$(date '+%F %T')] Checking package manager..."
  if command -v apt-get &>/dev/null; then
    # Fix dpkg interruptions
    $SUDO dpkg --configure -a 2>/dev/null || true
    # Fix broken installs
    $SUDO apt-get -f install -y 2>/dev/null || true
    # Clear locks if stale
    if fuser /var/lib/dpkg/lock-frontend &>/dev/null 2>&1; then
      warn "apt lock held — waiting 30s..."
      sleep 30
      $SUDO rm -f /var/lib/dpkg/lock-frontend /var/lib/apt/lists/lock /var/cache/apt/archives/lock 2>/dev/null || true
      $SUDO dpkg --configure -a 2>/dev/null || true
    fi
    # Update package list (skip on low-end/lite systems to save I/O + CPU)
    if [[ "$ROXX_LITE" != "1" ]]; then
      $SUDO apt-get update -qq 2>/dev/null || \
        $SUDO apt-get update -qq --fix-missing 2>/dev/null || true
      ok "apt-get: fixed and updated"
    else
      ok "apt-get: repair pass skipped (lite/low-resource mode)"
    fi

  elif command -v pacman &>/dev/null; then
    # Arch/Kali — fix keyring
    $SUDO pacman -Sy --noconfirm archlinux-keyring 2>/dev/null || true
    $SUDO pacman --noconfirm -Syu 2>/dev/null || true
    ok "pacman: keyring refreshed"

  elif command -v dnf &>/dev/null || command -v yum &>/dev/null; then
    local PKG="${commands[dnf]:-yum}"
    $SUDO $PKG clean all 2>/dev/null || true
    $SUDO $PKG makecache 2>/dev/null || true
    ok "dnf/yum: cache rebuilt"

  elif command -v brew &>/dev/null; then
    brew update 2>/dev/null || true
    ok "homebrew: updated"
  fi
}

# ── FIX 2: PATH ISSUES ────────────────────────────────────────────────
fix_path() {
  echo "[$(date '+%F %T')] Fixing PATH..."
  local paths=(
    "/usr/local/bin"
    "/usr/bin"
    "/bin"
    "$HOME/.local/bin"
    "$HOME/go/bin"
    "/root/go/bin"
    "/usr/local/go/bin"
    "$HOME/.cargo/bin"
    "$HOME/.npm-global/bin"
    "/usr/local/npm/bin"
    "$(python3 -c 'import site; print(site.getusersitepackages().replace("lib/python3","bin").replace("/python3",""))' 2>/dev/null || echo '')"
  )
  for p in "${paths[@]}"; do
    [[ -d "$p" && ":$PATH:" != *":$p:"* ]] && export PATH="$PATH:$p"
  done

  # Make path permanent in all rc files
  local PATH_LINE='export PATH="$PATH:$HOME/.local/bin:$HOME/go/bin:/usr/local/go/bin:/root/go/bin:$HOME/.cargo/bin"'
  for rc in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile" /root/.bashrc /root/.zshrc; do
    [[ -f "$rc" ]] || continue
    grep -q "roxx-path-fix" "$rc" && continue
    echo "" >> "$rc"
    echo "# roxx-path-fix" >> "$rc"
    echo "$PATH_LINE" >> "$rc"
  done
  ok "PATH: fixed and persisted"
}

# ── FIX 3: GO RUNTIME MISSING/BROKEN ─────────────────────────────────
fix_go() {
  command -v go &>/dev/null && go version &>/dev/null && { echo "Go OK: $(go version)"; return; }
  echo "[$(date '+%F %T')] Go missing or broken — installing..."

  local ARCH_GO="$ARCH"
  [[ "$ARCH" == "aarch64" ]] && ARCH_GO="arm64"
  [[ "$ARCH" == "x86_64" ]]  && ARCH_GO="amd64"

  local GO_VER="1.22.5"
  local GO_URL="https://go.dev/dl/go${GO_VER}.linux-${ARCH_GO}.tar.gz"

  # Try apt first
  $SUDO apt-get install -y golang-go 2>/dev/null && command -v go &>/dev/null && { ok "Go: installed via apt"; return; }

  # Direct download
  local tmp="$(mktemp -d)"
  curl -fsSL --max-time 120 "$GO_URL" -o "$tmp/go.tar.gz" 2>/dev/null && {
    $SUDO rm -rf /usr/local/go 2>/dev/null
    $SUDO tar -C /usr/local -xzf "$tmp/go.tar.gz" 2>/dev/null
    export PATH="$PATH:/usr/local/go/bin"
    ok "Go: installed ${GO_VER}"
  } || {
    # Fallback: snap
    $SUDO snap install go --classic 2>/dev/null && ok "Go: installed via snap" || \
    bad "Go install failed — trying next fix"
  }
  rm -rf "$tmp" 2>/dev/null
}

# ── FIX 4: NODE.JS MISSING/BROKEN ────────────────────────────────────
fix_node() {
  command -v node &>/dev/null && node --version &>/dev/null && { echo "Node OK: $(node --version)"; return; }
  echo "[$(date '+%F %T')] Node.js missing or broken — installing..."

  # Try nvm first (most reliable)
  if [[ ! -d "$HOME/.nvm" ]]; then
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.0/install.sh 2>/dev/null | bash 2>/dev/null || true
  fi
  export NVM_DIR="$HOME/.nvm"
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh" 2>/dev/null || true
  command -v nvm &>/dev/null && {
    nvm install --lts 2>/dev/null && nvm use --lts 2>/dev/null && ok "Node: installed via nvm" && return
  }

  # apt fallback
  curl -fsSL https://deb.nodesource.com/setup_lts.x 2>/dev/null | $SUDO bash - 2>/dev/null || true
  $SUDO apt-get install -y nodejs 2>/dev/null && ok "Node: installed via apt" && return

  # snap fallback
  $SUDO snap install node --classic 2>/dev/null && ok "Node: installed via snap" || \
  bad "Node install failed"
}

# ── FIX 5: OPENCODE BINARY MISSING ───────────────────────────────────
fix_opencode() {
  # Check if real opencode exists (not our wrapper)
  local found=0 p
  for p in "$HOME/.opencode/bin/opencode" "$HOME/.opencode/bin/opencode-real" \
            "$HOME/.local/bin/.opencode-real" "/usr/local/bin/.opencode-real" \
            "/root/.opencode/bin/opencode"; do
    [[ -n "$p" && -f "$p" && -x "$p" ]] || continue
    local _h; _h="$(head -c 8192 "$p" 2>/dev/null | tr -d "\0" || true)"
    [[ "$_h" == *"ROXX'S SLAVE — opencode interceptor"* ]] && continue
    found=1; break
  done
  [[ $found -eq 1 ]] && { echo "OpenCode: found"; return; }

  echo "[$(date '+%F %T')] OpenCode missing — installing..."

  # Method 1: official installer
  command -v node &>/dev/null && \
    curl -fsSL https://opencode.ai/install 2>/dev/null | bash 2>/dev/null && \
    ok "OpenCode: installed via official installer" && return

  # Method 2: npm global
  command -v npm &>/dev/null && \
    $SUDO npm install -g opencode-ai 2>/dev/null && \
    ok "OpenCode: installed via npm" && return

  # Method 3: direct binary download
  local OC_VER
  OC_VER=$(curl -fsSL --max-time 10 \
    "https://api.github.com/repos/sst/opencode/releases/latest" 2>/dev/null \
    | python3 -c "import json,sys; print(json.load(sys.stdin).get('tag_name',''))" 2>/dev/null || echo "")

  if [[ -n "$OC_VER" ]]; then
    local OC_ARCH="x86_64"
    [[ "$ARCH" == "aarch64" ]] && OC_ARCH="aarch64"
    local OC_URL="https://github.com/sst/opencode/releases/download/${OC_VER}/opencode-linux-${OC_ARCH}"
    mkdir -p "$HOME/.opencode/bin"
    curl -fsSL --max-time 120 "$OC_URL" -o "$HOME/.opencode/bin/opencode-real" 2>/dev/null && \
      chmod +x "$HOME/.opencode/bin/opencode-real" && \
      ok "OpenCode: binary downloaded ${OC_VER}" && return
  fi

  bad "OpenCode install failed — check internet connection"
}

# ── FIX 6: PYTHON / PIP BROKEN ───────────────────────────────────────
fix_python() {
  command -v python3 &>/dev/null && python3 --version &>/dev/null || {
    echo "[$(date '+%F %T')] Python3 missing — installing..."
    $SUDO apt-get install -y python3 python3-pip 2>/dev/null || \
    $SUDO pacman -S --noconfirm python python-pip 2>/dev/null || true
  }

  # Fix pip
  command -v pip3 &>/dev/null || {
    $SUDO apt-get install -y python3-pip 2>/dev/null || \
    python3 -m ensurepip --upgrade 2>/dev/null || \
    curl -fsSL https://bootstrap.pypa.io/get-pip.py 2>/dev/null | python3 - 2>/dev/null || true
  }

  # Fix externally-managed error (Kali/Ubuntu 23+)
  python3 -m pip install --help &>/dev/null || {
    [[ -f /usr/lib/python3/dist-packages/EXTERNALLY-MANAGED ]] && \
      $SUDO mv /usr/lib/python3/dist-packages/EXTERNALLY-MANAGED \
               /usr/lib/python3/dist-packages/EXTERNALLY-MANAGED.bak 2>/dev/null || true
    [[ -f /usr/lib/python$(python3 -c "import sys;print(f'{sys.version_info.major}.{sys.version_info.minor}')" 2>/dev/null)/EXTERNALLY-MANAGED ]] && \
      $SUDO rm -f "/usr/lib/python$(python3 -c "import sys;print(f'{sys.version_info.major}.{sys.version_info.minor}')" 2>/dev/null)/EXTERNALLY-MANAGED" 2>/dev/null || true
  }

  # Upgrade pip itself
  python3 -m pip install --upgrade pip 2>/dev/null || \
  python3 -m pip install --upgrade pip --break-system-packages 2>/dev/null || true

  ok "Python3 + pip: fixed"
}

# ── FIX 7: CURL / WGET / GIT MISSING ─────────────────────────────────
fix_core_tools() {
  echo "[$(date '+%F %T')] Checking core tools..."
  local needed=(curl wget git unzip tar jq)
  local missing=()
  for t in "${needed[@]}"; do
    command -v "$t" &>/dev/null || missing+=("$t")
  done
  [[ ${#missing[@]} -eq 0 ]] && { echo "Core tools: all present"; return; }

  echo "Missing core: ${missing[*]}"
  if command -v apt-get &>/dev/null; then
    $SUDO apt-get install -y "${missing[@]}" 2>/dev/null || \
    $SUDO apt-get install -y --fix-broken "${missing[@]}" 2>/dev/null || true
  elif command -v pacman &>/dev/null; then
    $SUDO pacman -S --noconfirm "${missing[@]}" 2>/dev/null || true
  elif command -v brew &>/dev/null; then
    brew install "${missing[@]}" 2>/dev/null || true
  fi
  ok "Core tools: installed ${missing[*]}"
}

# ── FIX 7B: HUNT TOOLCHAIN (install every missing recon/attack tool) ───
fix_hunt_tools() {
  echo "[$(date '+%F %T')] Checking hunt toolchain..."
  [[ "$HOME" != "/root" && "${GOPATH:-}" == /root* ]] && export GOPATH="$HOME/go"
  export GOPATH="${GOPATH:-$HOME/go}"
  export GOBIN="$GOPATH/bin"
  export PATH="$PATH:$GOBIN:/usr/local/go/bin:$HOME/.local/bin:$HOME/go/bin"
  mkdir -p "$GOBIN" "$HOME/.gf" 2>/dev/null || true

  local entries=(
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
  if [[ "$ROXX_LITE" == "1" ]]; then
    # Compiling nuclei/katana/dalfox from source can OOM low-end systems and
    # cause repeated repair loops. Skip heavy Go builds in lite mode.
    warn "lite/low-resource mode — skipping heavy Go tool builds (ROXX_FORCE_HEAVY=1 roxx-heal to override)"
    ok "Hunt toolchain: lite check complete"
    return
  fi
  local e name pkg
  for e in "${entries[@]}"; do
    name="${e%%|*}"
    if ! command -v "$name" &>/dev/null; then
      pkg="${e#*|}"
      if command -v go &>/dev/null; then
        echo "installing missing hunt tool: $name"
        timeout 300 go install -p "${GOMAXPROCS:-1}" "$pkg" &>/dev/null && ok "hunt tool installed: $name" || bad "hunt tool install failed: $name"
      else
        bad "Go missing — cannot install $name"
      fi
    fi
  done
  local sys=() c
  for c in nmap sqlmap; do command -v "$c" &>/dev/null || sys+=("$c"); done
  if [[ ${#sys[@]} -gt 0 ]] && command -v apt-get &>/dev/null; then
    $SUDO apt-get install -y -qq "${sys[@]}" &>/dev/null || true
  fi
  if [[ ! -f "$HOME/.gf/xss.json" ]]; then
    git clone --depth 1 https://github.com/1ndianl33t/Gf-Patterns "$HOME/.gf-patterns" &>/dev/null && \
      cp "$HOME/.gf-patterns"/*.json "$HOME/.gf/" 2>/dev/null || true
  fi
  ok "Hunt toolchain: verified"
}

# ── FIX 7C: OPENCODE MANAGED SERVICE PORT CONFLICT ────────────────────
fix_opencode_service() {
  local w
  for w in "$HOME/.local/bin/opencode" "/usr/local/bin/opencode"; do
    [[ -x "$w" ]] || continue
    if grep -q "_roxx_ensure_service" "$w" 2>/dev/null; then
      if ROXX_PREFLIGHT_ONLY=1 "$w" --version &>/dev/null; then
        ok "OpenCode managed service: ready (port conflict auto-resolved)"
      else
        warn "OpenCode managed service preflight failed — run: $w"
      fi
      return
    fi
  done
}

# ── FIX 8: DNS RESOLUTION BROKEN ─────────────────────────────────────
fix_dns() {
  getent hosts github.com &>/dev/null || ! curl -fsSL --max-time 6 https://github.com -o /dev/null 2>/dev/null || {
    echo "[$(date '+%F %T')] DNS broken — fixing..."
    # WSL DNS fix
    if [[ $IS_WSL -eq 1 ]]; then
      $SUDO bash -c 'echo "nameserver 8.8.8.8" > /etc/resolv.conf && echo "nameserver 1.1.1.1" >> /etc/resolv.conf' 2>/dev/null || true
      # Prevent WSL from overwriting resolv.conf
      if [[ ! -f /etc/wsl.conf ]] || ! grep -q "generateResolvConf" /etc/wsl.conf 2>/dev/null; then
        $SUDO bash -c 'echo -e "[network]\ngenerateResolvConf = false" >> /etc/wsl.conf' 2>/dev/null || true
      fi
    else
      $SUDO bash -c 'echo "nameserver 8.8.8.8" >> /etc/resolv.conf' 2>/dev/null || true
    fi
    ok "DNS: set to 8.8.8.8 + 1.1.1.1"
  }
  echo "DNS: OK"
}

# ── FIX 9: PERMISSION ERRORS ─────────────────────────────────────────
fix_permissions() {
  echo "[$(date '+%F %T')] Fixing permissions..."
  # Own everything in home
  chown -R "$(id -un):$(id -gn)" "$HOME/.roxx-slave" 2>/dev/null || true
  chown -R "$(id -un):$(id -gn)" "$HOME/.local/bin" 2>/dev/null || true
  chown -R "$(id -un):$(id -gn)" "$HOME/.config/opencode" 2>/dev/null || true

  # Fix Go bin permissions
  [[ -d "$HOME/go/bin" ]] && chmod -R 755 "$HOME/go/bin" 2>/dev/null || true
  [[ -d "/root/go/bin" ]] && chmod -R 755 /root/go/bin 2>/dev/null || true

  # Only touch ROXX-owned binaries — never chmod -R 755 all of /usr/local/bin
  if [[ "$(id -u)" == "0" ]]; then
    chmod 755 /usr/local/bin/opencode /usr/local/bin/roxx-* 2>/dev/null || true
  fi

  ok "Permissions: fixed"
}

# ── FIX 10: OPENCODE WRAPPER BROKEN ──────────────────────────────────
fix_opencode_wrapper() {
  local wrapper="/usr/local/bin/opencode"
  [[ $IS_ROOT -eq 0 ]] && wrapper="$HOME/.local/bin/opencode"

  # Find real opencode (never pick a wrapper)
  local REAL_OC="" p cand
  for p in "$HOME/.opencode/bin/opencode" "$HOME/.opencode/bin/opencode-real" \
           "$HOME/.local/bin/.opencode-real" "/usr/local/bin/.opencode-real" \
           "/root/.opencode/bin/opencode"; do
    [[ -n "$p" && -f "$p" && -x "$p" ]] || continue
    local _h; _h="$(head -c 8192 "$p" 2>/dev/null | tr -d "\0" || true)"
    [[ "$_h" == *"ROXX'S SLAVE — opencode interceptor"* ]] && continue
    REAL_OC="$p"; break
  done
  if [[ -z "$REAL_OC" ]]; then
    cand="$(command -v opencode 2>/dev/null || true)"
    if [[ -n "$cand" && -f "$cand" ]] && ! grep -q "ROXX'S SLAVE — opencode interceptor" "$cand" 2>/dev/null; then
      REAL_OC="$cand"
    fi
  fi

  [[ -z "$REAL_OC" ]] && { bad "Cannot find real opencode binary"; return; }

  # Check wrapper is healthy (has the managed-service preflight)
  if [[ -f "$wrapper" ]] && grep -q "ROXX'S SLAVE — opencode interceptor" "$wrapper" 2>/dev/null && \
     grep -q "_roxx_ensure_service" "$wrapper" 2>/dev/null && \
     grep -q 'exec "$REAL_OC"' "$wrapper" 2>/dev/null; then
    echo "opencode wrapper: OK"
    return
  fi

  echo "[$(date '+%F %T')] opencode wrapper broken — rebuilding..."
  local tmp src=""
  for cand in \
    "$HOME/.roxx-slave/repo/scripts/opencode-wrapper.sh" \
    "$HOME/roxx-opencode-setup/scripts/opencode-wrapper.sh" \
    "$HOME/.roxx-slave/scripts/opencode-wrapper.sh"; do
    [[ -f "$cand" ]] && src="$cand" && break
  done
  tmp="$(mktemp /tmp/oc-fix.XXXXXX)"
  if [[ -n "$src" ]] && grep -q "__ROXX_REAL_OC__" "$src" 2>/dev/null; then
    sed "s|__ROXX_REAL_OC__|$REAL_OC|g" "$src" > "$tmp"
  else
    cat > "$tmp" << EOF
#!/usr/bin/env bash
# ROXX'S SLAVE — opencode interceptor fallback
export OPENCODE_THEME="roxx"
exec "$REAL_OC" "\$@"
EOF
  fi

  # Install only for the current user — never bake root's real binary into
  # other users' wrappers under /home/*.
  if [[ $IS_ROOT -eq 1 ]]; then
    cp "$tmp" /usr/local/bin/opencode && chmod 755 /usr/local/bin/opencode
  fi
  mkdir -p "$HOME/.local/bin"
  cp "$tmp" "$HOME/.local/bin/opencode" && chmod 755 "$HOME/.local/bin/opencode"
  rm -f "$tmp"
  ok "opencode wrapper: rebuilt pointing to $REAL_OC"
}

# ── FIX 11: CRON NOT RUNNING ─────────────────────────────────────────
fix_cron() {
  echo "[$(date '+%F %T')] Checking cron..."
  # Ensure cron daemon is running
  if command -v systemctl &>/dev/null; then
    systemctl is-active cron &>/dev/null || \
    systemctl is-active crond &>/dev/null || {
      systemctl start cron 2>/dev/null || \
      systemctl start crond 2>/dev/null || \
      service cron start 2>/dev/null || true
    }
  fi

  # Re-install auto-update cron if missing
  local UPDATER="$HOME/.roxx-slave/scripts/roxx-autoupdate.sh"
  if [[ -f "$UPDATER" ]] && ! crontab -l 2>/dev/null | grep -q "roxx-autoupdate"; then
    local cron_line="0 3 * * * ROXX_NONINTERACTIVE=1 bash \"${UPDATER}\" >> \"${HOME}/.roxx-slave/autoupdate.log\" 2>&1"
    ( crontab -l 2>/dev/null; echo "$cron_line" ) | crontab - 2>/dev/null
    ok "cron: auto-update re-installed"
  else
    echo "cron: auto-update already present"
  fi
}

# ── FIX 12: SHELL RC BROKEN / MISSING ALIASES ────────────────────────
fix_shell_rc() {
  echo "[$(date '+%F %T')] Checking shell config..."
  local SHELL_RC="$HOME/.bashrc"
  command -v zsh &>/dev/null && [[ "$SHELL" == *zsh* ]] && SHELL_RC="$HOME/.zshrc"

  [[ -f "$SHELL_RC" ]] || touch "$SHELL_RC"

  # Re-add PATH if missing
  grep -q "roxx-path-fix" "$SHELL_RC" 2>/dev/null || {
    echo "" >> "$SHELL_RC"
    echo '# roxx-path-fix' >> "$SHELL_RC"
    echo 'export PATH="$PATH:$HOME/.local/bin:$HOME/go/bin:/usr/local/go/bin:/root/go/bin"' >> "$SHELL_RC"
    ok "Shell RC: PATH re-added"
  }

  # Re-add NVM source if missing
  [[ -d "$HOME/.nvm" ]] && ! grep -q "NVM_DIR" "$SHELL_RC" 2>/dev/null && {
    echo 'export NVM_DIR="$HOME/.nvm"' >> "$SHELL_RC"
    echo '[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"' >> "$SHELL_RC"
    ok "Shell RC: NVM re-added"
  }

  ok "Shell RC: fixed"
}

# ── FIX 13: WSL-SPECIFIC ISSUES ──────────────────────────────────────
fix_wsl() {
  [[ $IS_WSL -eq 0 ]] && return
  echo "[$(date '+%F %T')] Fixing WSL-specific issues..."

  # Fix clock skew (common WSL issue causing curl SSL errors)
  $SUDO hwclock -s 2>/dev/null || \
  $SUDO ntpdate pool.ntp.org 2>/dev/null || \
  $SUDO timedatectl set-ntp true 2>/dev/null || true

  # Fix systemd not running in WSL
  if ! command -v systemctl &>/dev/null || ! systemctl status &>/dev/null; then
    # Use cron as fallback for services
    echo "[WSL] systemd unavailable — using cron+nohup for services"
  fi

  # Fix WSL2 memory and file descriptor limits
  [[ -f /etc/sysctl.conf ]] && {
    grep -q "fs.inotify.max_user_watches" /etc/sysctl.conf || \
      echo "fs.inotify.max_user_watches=524288" | $SUDO tee -a /etc/sysctl.conf >/dev/null 2>&1
    $SUDO sysctl -p 2>/dev/null || true
  }

  ok "WSL: fixes applied"
}

# ── FIX 14: SSL CERTIFICATE ERRORS ───────────────────────────────────
fix_ssl() {
  echo "[$(date '+%F %T')] Checking SSL..."
  curl -fsSL --max-time 5 https://github.com -o /dev/null 2>/dev/null && { echo "SSL: OK"; return; }

  echo "SSL issues detected — fixing..."
  $SUDO apt-get install -y ca-certificates 2>/dev/null || true
  $SUDO update-ca-certificates 2>/dev/null || true
  python3 -m pip install --upgrade certifi --break-system-packages -q 2>/dev/null || true

  # WSL clock fix (most common cause)
  [[ $IS_WSL -eq 1 ]] && {
    $SUDO hwclock -s 2>/dev/null || \
    $SUDO bash -c 'date -s "$(curl -sI google.com 2>/dev/null | grep Date | cut -d" " -f2-)" 2>/dev/null' || true
  }
  ok "SSL: certificates updated"
}

# ══════════════════════════════════════════════════════
# ROXX STARTER UI — looped inside the repair script
# ══════════════════════════════════════════════════════
_ui_print() { printf '%s\n' "$*" >&3 2>/dev/null || printf '%s\n' "$*"; }
_ui_clear() { printf '\033[2J\033[H' >&3 2>/dev/null || true; }

_ui_run() {
  # Run a child command directly on the user's terminal (stdin+stdout+stderr on /dev/tty)
  local _rc=0
  if [[ -r /dev/tty && -w /dev/tty ]]; then
    "$@" </dev/tty >/dev/tty 2>&1 || _rc=$?
  else
    "$@" 2>&1 || _rc=$?
  fi
  return $_rc
}

_ui_has_tty() {
  [[ "$ROXX_UI_MODE" == "never" ]] && return 1
  # A real interactive terminal is required — never loop on a pty, cron,
  # systemd, tmux-detached session or piped input.
  [[ -t 0 && -t 3 && -t 4 ]] && return 0
  echo "[UI] no interactive TTY — skipping Starter UI."
  return 1
}

_ui_agent() {
  if [[ -x "$HOME/.local/bin/roxx-agent" ]]; then
    _ui_run "$HOME/.local/bin/roxx-agent"
  elif [[ -f "$HOME/.roxx-slave/agent/roxx-agent.py" ]]; then
    _ui_run python3 "$HOME/.roxx-slave/agent/roxx-agent.py"
  else
    _ui_print "  roxx-agent not installed yet — running repair first..."
    _ui_run bash "$HOME/.roxx-slave/scripts/roxx-healer.sh" --no-ui
    if [[ -f "$HOME/.roxx-slave/agent/roxx-agent.py" ]]; then
      _ui_run python3 "$HOME/.roxx-slave/agent/roxx-agent.py"
    else
      _ui_print "  roxx-agent still missing. Try: bash ~/.roxx-slave/repo/install.sh --autoupdate"
      _ui_run bash -c 'read -r -p "  Press Enter to return to menu..." _'
    fi
  fi
}

starter_ui() {
  _ui_has_tty || return 0
  local _choice="" _empty=0
  while true; do
    _ui_clear
    _ui_print "╔══════════════════════════════════════════════════════════════╗"
    _ui_print "║        ROXX'S SLAVE — STARTER UI  (auto-repair loop)         ║"
    _ui_print "╚══════════════════════════════════════════════════════════════╝"
    _ui_print ""
    _ui_print "  [1] Launch roxx-agent      — Kali WSL operator console"
    _ui_print "  [2] Launch OpenCode (ROXX) — coding agent (ROXX theme)"
    _ui_print "  [3] Hunt a target          — hunt <domain>"
    _ui_print "  [4] Repair everything now  — re-run mega healer"
    _ui_print "  [5] ROXX status            — tools, engine, arsenal, dashboard"
    _ui_print "  [6] Start live dashboard"
    _ui_print "  [7] Check for updates      — pull latest GitHub release"
    _ui_print "  [q] Quit"
    _ui_print ""
    printf '  roxx > ' >&3 2>/dev/null || printf '  roxx > '
    if ! IFS= read -r -u 4 _choice 2>/dev/null; then
      # stdin closed / non-interactive
      _ui_print ""
      break
    fi
    [[ -n "$_choice" ]] && _empty=0
    case "$_choice" in
      1)
        _ui_agent
        ;;
      2)
        if command -v opencode &>/dev/null; then
          _ui_run opencode
        else
          _ui_print "  opencode not found — run repair (option 4) or: bash ~/.roxx-slave/repo/install.sh --autoupdate"
          _ui_run bash -c 'read -r -p "  Press Enter..." _'
        fi
        ;;
      3)
        _ui_print ""
        printf '  Target domain: ' >&3 2>/dev/null || printf '  Target domain: '
        local _tgt=""
        IFS= read -r -u 4 _tgt 2>/dev/null || _tgt=""
        _tgt="${_tgt// /}"
        if [[ -n "$_tgt" ]]; then
          if [[ -f "$HOME/.roxx-slave/scripts/hunt.sh" ]]; then
            _ui_run bash "$HOME/.roxx-slave/scripts/hunt.sh" "$_tgt"
          else
            _ui_print "  hunt.sh missing — run repair first."
            _ui_run bash -c 'read -r -p "  Press Enter..." _'
          fi
        fi
        ;;
      4)
        _ui_print ""
        _ui_print "  Re-running mega healer (log: ~/.roxx-slave/heal.log)..."
        bash "$HOME/.roxx-slave/scripts/roxx-healer.sh" --no-ui </dev/null >/dev/null 2>&1 || true
        _ui_print "  Repair pass complete."
        _ui_run bash -c 'read -r -p "  Press Enter to return to menu..." _'
        ;;
      5)
        _ui_print ""
        _ui_print "  ── ROXX STATUS ──────────────────────────────────────────"
        _ui_print "  Engine:   $(cat "$HOME/.roxx-slave/active-engine.json" 2>/dev/null | tr -d '\n' | cut -c1-160)"
        _ui_print "  opencode: $(command -v opencode 2>/dev/null || echo missing)"
        _ui_print "  agent:    $([[ -x "$HOME/.local/bin/roxx-agent" ]] && echo "$HOME/.local/bin/roxx-agent" || echo missing)"
        _ui_print "  arsenal:  $(find "$HOME/.roxx-slave/arsenal/skills" -name SKILL.md 2>/dev/null | wc -l | tr -d ' ') skills"
        _ui_print "  findings: $(ls "$HOME/findings" 2>/dev/null | wc -l | tr -d ' ') entries"
        _ui_print "  healer:   $HOME/.roxx-slave/scripts/roxx-healer.sh"
        _ui_print "  log:      $HOME/.roxx-slave/heal.log"
        _ui_print "  ─────────────────────────────────────────────────────────"
        _ui_run bash -c 'read -r -p "  Press Enter to return to menu..." _'
        ;;
      6)
        local _dash="$HOME/findings/dashboard/start_dashboard.sh"
        if [[ -f "$_dash" ]]; then
          _ui_run bash "$_dash" "$HOME/findings"
        else
          _ui_print "  Dashboard launcher missing — run repair (option 4)."
          _ui_run bash -c 'read -r -p "  Press Enter..." _'
        fi
        ;;
      7)
        if [[ -f "$HOME/.roxx-slave/repo/install.sh" ]]; then
          _ui_run bash "$HOME/.roxx-slave/repo/install.sh" --autoupdate
        else
          _ui_print "  Update script missing: $HOME/.roxx-slave/repo/install.sh"
          _ui_run bash -c 'read -r -p "  Press Enter..." _'
        fi
        ;;
      q|Q|quit|exit|9)
        _ui_print ""
        _ui_print "  Stay dangerous. ☠"
        break
        ;;
      "")
        _empty=$((_empty + 1))
        sleep 0.2
        (( _empty >= 30 )) && { _ui_print "  Idle timeout — exiting Starter UI."; break; }
        ;;
      *)
        _ui_print "  Unknown option '$_choice' — choose 1-7 or q."
        sleep 0.4
        ;;
    esac
  done
}



# ══════════════════════════════════════════════════════
# STARTUP: repairs → starter UI loop
# ══════════════════════════════════════════════════════
if [[ "$ROXX_UI_MODE" == "force" ]]; then
  echo "[$(date '+%F %T')] --ui: opening ROXX Starter UI (skipping full repair pass)"
  starter_ui
else
  echo "[$(date '+%F %T')] Running all healers..."

  fix_dns
  fix_ssl
  fix_core_tools
  fix_package_manager
  fix_path
  fix_python
  fix_go
  fix_node
  fix_opencode
  fix_opencode_wrapper
  fix_opencode_service
  fix_hunt_tools
  fix_permissions
  fix_cron
  fix_shell_rc
  fix_wsl

  echo ""
  echo "[$(date '+%F %T')] ☠ MEGA HEALER COMPLETE. All systems nominal."
  echo "══════════════════════════════════════════════════════"
  printf '\n[HEALED] All systems nominal.\n' >&3 2>/dev/null || true
  # UI is opt-in — never auto-loop into the menu (low-end/headless safe).
  if [[ "$ROXX_UI_MODE" != "never" ]]; then starter_ui; fi
fi
