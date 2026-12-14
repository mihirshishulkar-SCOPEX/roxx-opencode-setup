#!/usr/bin/env bash
# ROXX session autostart — ensures an OpenCode session is open in tmux every boot/login.
# Attach anytime with:  tmux attach -t roxx
set -u
SESSION="roxx"
DIR="${ROXX_SESSION_DIR:-$HOME/roxx-opencode-setup}"
LOG="$HOME/.roxx-slave/session.log"
mkdir -p "$HOME/.roxx-slave" "$DIR"

OC="$(command -v opencode 2>/dev/null || true)"
[[ -z "$OC" && -x "$HOME/.opencode/bin/opencode" ]] && OC="$HOME/.opencode/bin/opencode"

if command -v tmux &>/dev/null; then
  if ! tmux has-session -t "$SESSION" 2>/dev/null; then
    if [[ -n "$OC" ]]; then
      tmux new-session -d -s "$SESSION" -c "$DIR" "$OC" 2>/dev/null \
        || tmux new-session -d -s "$SESSION" -c "$DIR"
    else
      tmux new-session -d -s "$SESSION" -c "$DIR"
    fi
    echo "[$(date -Is)] started tmux:$SESSION in $DIR (opencode=${OC:-fallback-shell})" >> "$LOG" 2>/dev/null
  fi
else
  # no tmux — still "open" the session in the background
  if [[ -n "$OC" ]] && ! pgrep -f "opencode" &>/dev/null; then
    ( cd "$DIR" && nohup "$OC" >/dev/null 2>&1 & )
    echo "[$(date -Is)] started opencode (nohup) in $DIR" >> "$LOG" 2>/dev/null
  fi
fi
