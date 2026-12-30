#!/usr/bin/env bash
# ROXX session autostart — ensures an OpenCode session is open in tmux every boot/login.
# Attach anytime with:  tmux attach -t roxx
set -u
SESSION="roxx"
DIR="${ROXX_SESSION_DIR:-$HOME/roxx-opencode-setup}"
LOG="$HOME/.roxx-slave/session.log"
LOCK="$HOME/.roxx-slave/session.lock"
mkdir -p "$HOME/.roxx-slave" "$DIR"
export PATH="$HOME/.local/bin:/usr/local/bin:$HOME/.opencode/bin:$PATH"

# Prefer the ROXX wrapper so boot launches share the same serialized
# managed-service preflight as interactive `opencode` launches.
OC=""
for _c in "$HOME/.local/bin/opencode" "/usr/local/bin/opencode" \
          "$HOME/.opencode/bin/opencode" "$(command -v opencode 2>/dev/null || true)"; do
  [[ -n "$_c" && -x "$_c" ]] && OC="$_c" && break
done

# Serialize boot/login runners so cron + systemd + manual roxx-start do not
# race to create the tmux session or start duplicate OpenCode instances.
_start_session() {
  if command -v tmux &>/dev/null; then
    if ! tmux has-session -t "$SESSION" 2>/dev/null; then
      if [[ -n "$OC" ]]; then
        tmux new-session -d -s "$SESSION" -c "$DIR" "$OC" 2>/dev/null 9>&- \
          || tmux new-session -d -s "$SESSION" -c "$DIR" 9>&-
      else
        tmux new-session -d -s "$SESSION" -c "$DIR" 9>&-
      fi
      echo "[$(date -Is)] started tmux:$SESSION in $DIR (opencode=${OC:-fallback-shell})" >> "$LOG" 2>/dev/null
    fi
  else
    # no tmux — still "open" the session in the background
    if [[ -n "$OC" ]] && ! pgrep -f "opencode" &>/dev/null; then
      ( cd "$DIR" && nohup "$OC" >/dev/null 2>&1 9>&- </dev/null & )
      echo "[$(date -Is)] started opencode (nohup) in $DIR" >> "$LOG" 2>/dev/null
    fi
  fi
}

if command -v flock &>/dev/null; then
  (
    flock -n 9 || exit 0
    _start_session
  ) 9>"$LOCK"
else
  _start_session
fi
