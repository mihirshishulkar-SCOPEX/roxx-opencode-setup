#!/bin/bash
# Per-target live dashboard. Usage: start_dashboard.sh <findings_target_dir> [base_port]
set -u
DIR="${1:?usage: start_dashboard.sh <findings_target_dir> [base_port]}"
BASE="${2:-8911}"
mkdir -p "$DIR"; touch "$DIR/live.log"
[ -f "$DIR/live.html" ] || cp "$(dirname "$0")/live.html" "$DIR/live.html"
PORT=$(python3 - "$BASE" <<'PY'
import socket,sys
p=int(sys.argv[1])
while True:
    s=socket.socket(); r=s.connect_ex(('127.0.0.1',p)); s.close()
    if r!=0: print(p); break
    p+=1
PY
)
( cd "$DIR" && nohup python3 -m http.server "$PORT" --bind 127.0.0.1 > "/tmp/dashboard_$PORT.log" 2>&1 & )
sleep 0.3
echo "dashboard $(basename "$DIR"): http://127.0.0.1:$PORT/live.html"
