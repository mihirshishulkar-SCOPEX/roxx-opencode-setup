#!/usr/bin/env bash
# ROXX'S SLAVE — opencode interceptor v888 ABYSS OMEGA
# Blood-red ROXX theme + skull animation on every launch
# OpenCode v1.19.3

BANNER=""
for _b in /usr/local/bin/roxx-banner "$HOME/.local/bin/roxx-banner" "$HOME/.roxx-slave/scripts/roxx-banner" "/root/.roxx-slave/scripts/roxx-banner"; do
  [[ -f "$_b" ]] && BANNER="$_b" && break
done

if [[ -t 1 && -t 0 && "${ROXX_LAUNCHED:-0}" != "1" ]]; then
  export ROXX_LAUNCHED=1
  [[ -n "$BANNER" ]] && bash "$BANNER" 2>/dev/null || true
fi

export OPENCODE_THEME="roxx"
export COLORTERM="truecolor"
export OPENCODE_VERSION="1.19.3"

# Find real binary
REAL_OC=""
for _c in \
  "/root/.opencode/bin/opencode" \
  "$HOME/.opencode/bin/opencode" \
  "/usr/local/bin/.opencode-real" \
  "$HOME/.local/bin/.opencode-real"; do
  [[ -f "$_c" && -x "$_c" ]] || continue
  head -1 "$_c" 2>/dev/null | grep -qiE "roxx|ROXX|bash.*interceptor" && continue
  REAL_OC="$_c" && break
done

[[ -z "$REAL_OC" ]] && {
  echo "☠ OpenCode binary not found. Run: curl -fsSL https://opencode.ai/install | bash"
  exit 1
}

exec "$REAL_OC" "$@"
