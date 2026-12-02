#!/usr/bin/env bash
set -euo pipefail
cat >/dev/null || true

TARGET=""
for f in "$HOME/.roxx-slave/current_target" "/home/roxx/.roxx-slave/current_target" "/root/.roxx-slave/current_target"; do
  if [[ -f "$f" ]]; then
    TARGET=$(tr -d '[:space:]' < "$f" 2>/dev/null || true)
    [[ -n "$TARGET" ]] && break
  fi
done

if [[ -n "$TARGET" ]]; then
  python3 - "$TARGET" << 'PYEOF'
import json, sys
t = sys.argv[1]
msg = f"[ROXX VRP KIT] Active target: {t} | Findings dir: ~/findings/{t}/ | Use /vrp-hunter, /recon-phase, /vuln-hunter, /chain-exploit, /report-writer."
print(json.dumps({"injectSteps": [{"systemMessage": {"systemMessage": msg}}]}))
PYEOF
else
  echo '{}'
fi
