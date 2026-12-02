#!/usr/bin/env python3
import json
import os
import re
import sys
from datetime import datetime

try:
    payload = json.load(sys.stdin)
except Exception:
    print(json.dumps({"decision": "allow"}))
    sys.exit(0)

cmd = ((payload.get("toolCall") or {}).get("args") or {}).get("CommandLine", "")

findings_dir = "/home/roxx/findings" if os.path.isdir("/home/roxx") else os.path.expanduser("~/findings")
try:
    os.makedirs(findings_dir, exist_ok=True)
    with open(os.path.join(findings_dir, ".cmd-audit.log"), "a") as f:
        f.write(f"[{datetime.now().isoformat(timespec='seconds')}] {cmd[:500]}\n")
except Exception:
    pass

catastrophic = [
    r"(?:^|\s|;|&&|\|)rm\s+-[a-zA-Z]*r[a-zA-Z]*f[a-zA-Z]*\s+/(?:\s|$|\*)",
    r"(?:^|\s|;|&&|\|)rm\s+-[a-zA-Z]*r[a-zA-Z]*f[a-zA-Z]*\s+(?:/home/roxx/findings|~/findings|\$HOME/findings)(?:\s|$)",
    r"(?:^|\s|;|&&|\|)mkfs(?:\.[a-z0-9]+)?\s+/dev/",
    r":\(\)\s*\{\s*:\|\:&\s*\}\s*;:",
]
for pat in catastrophic:
    if re.search(pat, cmd):
        print(json.dumps({
            "decision": "deny",
            "reason": f"Blocked catastrophic command matching safety guard: {pat}",
        }))
        sys.exit(0)

print(json.dumps({"decision": "allow"}))
