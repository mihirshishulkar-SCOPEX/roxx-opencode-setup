#!/usr/bin/env python3
import json
import os
import sys
from datetime import datetime

try:
    payload = json.load(sys.stdin)
except Exception:
    print("{}")
    sys.exit(0)

args = (payload.get("toolCall") or {}).get("args") or {}
path = args.get("Path", "")
findings_dir = "/home/roxx/findings" if os.path.isdir("/home/roxx") else os.path.expanduser("~/findings")

if path and ("/findings/" in path or path.endswith(".md")):
    try:
        os.makedirs(findings_dir, exist_ok=True)
        with open(os.path.join(findings_dir, ".audit.log"), "a") as f:
            f.write(f"[{datetime.now().isoformat(timespec='seconds')}] WRITE {path}\n")
    except Exception:
        pass

print("{}")
