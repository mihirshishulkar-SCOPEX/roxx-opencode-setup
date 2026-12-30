#!/usr/bin/env bash
# ROXX'S SLAVE — opencode interceptor v889 ABYSS OMEGA
# Blood-red ROXX theme + skull animation on every launch
# Harden: serialized managed-service bootstrap + automatic free-port recovery
#
# __ROXX_REAL_OC__ is replaced with the real OpenCode binary path by install.sh.

BANNER=""
for _b in /usr/local/bin/roxx-banner "$HOME/.local/bin/roxx-banner" "$HOME/.roxx-slave/scripts/roxx-banner" "/root/.roxx-slave/scripts/roxx-banner"; do
  [[ -f "$_b" ]] && BANNER="$_b" && break
done

if [[ -t 1 && -t 0 && "${ROXX_LAUNCHED:-0}" != "1" && "${ROXX_PREFLIGHT_ONLY:-0}" != "1" && "${ROXX_NO_BANNER:-0}" != "1" ]]; then
  export ROXX_LAUNCHED=1
  # Fast banner automatically on low-end systems (RAM < 2GB or <= 1 CPU)
  [[ "${ROXX_FAST:-0}" != "1" ]] && {
    _roxx_mem=$(awk '/MemTotal/{print $2}' /proc/meminfo 2>/dev/null || echo 4194304)
    _roxx_cpu=$(nproc 2>/dev/null || echo 2)
    (( _roxx_mem < 2097152 || _roxx_cpu < 2 )) && export ROXX_FAST=1
  }
  [[ -n "$BANNER" ]] && bash "$BANNER" 2>/dev/null || true
fi

export OPENCODE_THEME="roxx"
export COLORTERM="truecolor"
export OPENCODE_VERSION="1.19.3"

# True if the candidate is a ROXX shell wrapper rather than the real binary.
# Only inspect the first 8KB — never scan a multi-hundred-MB ELF binary.
_roxx_is_wrapper() {
  local _h
  _h="$(head -c 8192 "$1" 2>/dev/null | tr -d "\0" || true)"
  [[ "$_h" == *"ROXX'S SLAVE — opencode interceptor"* ]]
}

# Find the real binary. The install-time pinned path is preferred; the
# fallbacks deliberately prefer this user's own installation over /root.
REAL_OC=""
for _c in \
  "${ROXX_OPENCODE_REAL:-}" \
  "__ROXX_REAL_OC__" \
  "$HOME/.opencode/bin/opencode" \
  "$HOME/.opencode/bin/opencode-real" \
  "$HOME/.local/bin/.opencode-real" \
  "/usr/local/bin/.opencode-real" \
  "/root/.opencode/bin/opencode"; do
  [[ -n "$_c" ]] || continue
  [[ -f "$_c" && -x "$_c" ]] || continue
  _roxx_is_wrapper "$_c" && continue
  if [[ -e "$0" && "$(readlink -f "$_c" 2>/dev/null)" == "$(readlink -f "$0" 2>/dev/null)" ]]; then
    continue
  fi
  REAL_OC="$_c"
  break
done

[[ -z "$REAL_OC" ]] && {
  echo "☠ OpenCode binary not found. Run: curl -fsSL https://opencode.ai/install | bash"
  exit 1
}

# ── Managed-service preflight ───────────────────────────────────────────
# OpenCode keeps a background server on a user-configured port (49374 by
# default) and records it in $XDG_STATE_HOME/opencode/service.json. If that
# port is already held by another/stale OpenCode service (for example one
# started under a different HOME, by the old per-shell hook, or before a
# reinstall), OpenCode retries for ~20s and then dies with:
#   Managed service port 49374 on 127.0.0.1 is already in use by PID ...
# The helpers below serialize bootstrap across concurrent launches and move
# this install to a free port before that failure can happen.
_roxx_service_cfg() {
  printf '%s/opencode/service.json' "${XDG_CONFIG_HOME:-$HOME/.config}"
}

_roxx_service_state() {
  printf '%s/opencode/service.json' "${XDG_STATE_HOME:-$HOME/.local/state}"
}

_roxx_service_disabled() {
  local cfg
  cfg="$(_roxx_service_cfg)"
  [[ -f "$cfg" ]] && grep -Eq '"disabled"[[:space:]]*:[[:space:]]*true' "$cfg"
}

_roxx_service_port() {
  local cfg p
  cfg="$(_roxx_service_cfg)"
  p=""
  [[ -f "$cfg" ]] && p=$(sed -n 's/.*"port"[[:space:]]*:[[:space:]]*\([0-9][0-9]*\).*/\1/p' "$cfg" 2>/dev/null | head -n1)
  printf '%s' "${p:-49374}"
}

_roxx_port_open() {
  (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null
}

# True when service.json points to a live process serving exactly this port.
_roxx_own_service() {
  local st url pid
  st="$(_roxx_service_state)"
  [[ -f "$st" ]] || return 1
  url=$(sed -n 's/.*"url"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$st" 2>/dev/null | head -n1)
  pid=$(sed -n 's/.*"pid"[[:space:]]*:[[:space:]]*\([0-9][0-9]*\).*/\1/p' "$st" 2>/dev/null | head -n1)
  [[ -n "$pid" && -n "$url" ]] || return 1
  [[ "$url" == *":$1" || "$url" == *":$1/"* ]] || return 1
  kill -0 "$pid" 2>/dev/null
}

_roxx_pick_port() {
  python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()' 2>/dev/null \
    || awk -v seed="$RANDOM$$" 'BEGIN{srand(seed); printf "%d", 50000+int(rand()*10000)}'
}

_roxx_run_service() {
  # Close fd 9 so the daemonized service never inherits our launch lock.
  if command -v timeout >/dev/null 2>&1; then
    timeout 25 "$REAL_OC" "$@" 9>&-
  else
    "$REAL_OC" "$@" 9>&-
  fi
}

_roxx_ensure_service() {
  [[ -x "$REAL_OC" ]] || return 0
  _roxx_service_disabled && return 0

  local port out rc newport
  port="$(_roxx_service_port)"

  # A listener on our port that is not our registered service is foreign or
  # stale. Switching to a free port is safe and never kills another user's
  # process. (The common case is the same OpenCode default port used under a
  # different HOME.)
  if _roxx_port_open "$port" && ! _roxx_own_service "$port"; then
    newport="$(_roxx_pick_port)"
    if [[ -n "$newport" && "$newport" != "$port" ]]; then
      _roxx_run_service service set port "$newport" >/dev/null 2>&1 || true
      port="$newport"
    fi
  fi

  out="$(_roxx_run_service service start 2>&1)"
  rc=$?
  if [[ $rc -ne 0 ]]; then
    # Retry once on a freshly allocated port (covers races and changed state).
    newport="$(_roxx_pick_port)"
    if [[ -n "$newport" && "$newport" != "$port" ]]; then
      _roxx_run_service service set port "$newport" >/dev/null 2>&1 || true
      out="$(_roxx_run_service service start 2>&1)"
      rc=$?
    fi
  fi
  if [[ $rc -ne 0 ]]; then
    printf '[roxx] OpenCode service preflight failed: %s\n' \
      "$(printf '%s' "$out" | grep -m1 -E 'Error:|already in use|Failed' | tr -d '\r')" >&2
    return 1
  fi
  return 0
}

_roxx_preflight_locked() {
  local statedir lock lockdir rc
  statedir="${XDG_STATE_HOME:-$HOME/.local/state}/opencode"
  if ! mkdir -p "$statedir" 2>/dev/null || [[ ! -w "$statedir" ]]; then
    # Read-only/unwritable state dir — still serialize via a per-uid temp lock.
    lock="${TMPDIR:-/tmp}/roxx-opencode-launch-$(id -u).lock"
  else
    lock="$statedir/roxx-launch.lock"
  fi
  if command -v flock >/dev/null 2>&1; then
    ( flock -w 30 9 || true; _roxx_ensure_service ) 9>"$lock"
  else
    # Portable fallback for systems without flock (e.g. stock macOS).
    lockdir="${lock}.d"
    local i=0
    while ! mkdir "$lockdir" 2>/dev/null; do
      i=$((i + 1))
      [[ $i -ge 300 ]] && break
      sleep 0.1
    done
    _roxx_ensure_service
    rc=$?
    rmdir "$lockdir" 2>/dev/null || true
    return "$rc"
  fi
}

# Never run preflight for the background server itself or service-management
# subcommands (avoids recursion and lets explicit `opencode service ...` work).
_roxx_need_preflight=true
case "${1:-}" in
  serve|service|completions|--version|-v|--help|-h) _roxx_need_preflight=false ;;
esac
[[ "${ROXX_PREFLIGHT_ONLY:-0}" == "1" ]] && _roxx_need_preflight=true

_roxx_preflight_rc=0
if $_roxx_need_preflight; then
  _roxx_preflight_locked || _roxx_preflight_rc=$?
fi

# Installer readiness probe: ensure service works, then stop before launching TUI.
if [[ "${ROXX_PREFLIGHT_ONLY:-0}" == "1" ]]; then
  exit "$_roxx_preflight_rc"
fi

# If the managed service still cannot start, never die with the port error:
# an interactive/TUI launch falls back to a private in-process server.
if [[ $_roxx_preflight_rc -ne 0 ]]; then
  if [[ $# -eq 0 || "${1:-}" == -* || -d "${1:-}" ]]; then
    printf '[roxx] managed service unavailable — starting with a private server (--standalone)\n' >&2
    exec "$REAL_OC" --standalone "$@"
  fi
fi

exec "$REAL_OC" "$@"
