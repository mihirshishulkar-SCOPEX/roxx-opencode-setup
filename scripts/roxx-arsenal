#!/usr/bin/env bash
# roxx-arsenal — search the ROXX ARSENAL skill library (10,000+ real SKILL.md skills, offline).
# Usage: roxx-arsenal search <terms...> | show <name|ID> | list [category] | stats | random
#        roxx-arsenal path <name> | activate <name> | deactivate <name> | categories
set -euo pipefail
AR="${ROXX_ARSENAL_DIR:-$HOME/.roxx-slave/arsenal}"
exec python3 - "$AR" "$@" <<'PY'
import json, os, sys, random, re

base = sys.argv[1]; args = sys.argv[2:]
man = json.load(open(os.path.join(base, "manifest.json"), encoding="utf-8"))
entries = man["entries"]
cmd = args[0] if args else "help"
OC_SK = os.path.join(os.path.expanduser("~"), ".config", "opencode", "skills")

def key(e):
    return e.get("name") or e["id"].lower()

def path(e):
    return os.path.join(base, e["file"])

def out(e, full=False):
    print(f"[{e['category']}] {e['id']} — {e['title']}")
    print(f"  skill: {key(e)}  ·  file: {path(e)}")
    print(f"  tags : {', '.join(e.get('tags', []))}")
    s = e.get("summary") or ""
    if s: print(f"  {s[:240]}")
    if full:
        print("\n" + open(path(e), encoding="utf-8").read())

def find(q):
    q = q.lower().strip()
    qn = q.replace("_", "-")
    for e in entries:
        if key(e) == qn or e["id"].lower() == q or e["id"].lower() == qn:
            return e
    for e in entries:
        if q in key(e) or q in e["id"].lower() or q in e["title"].lower():
            return e
    return None

if cmd == "search":
    terms = " ".join(args[1:]).lower().split()
    if not terms:
        print("usage: roxx-arsenal search <terms>"); sys.exit(1)
    hits = []
    for e in entries:
        hay = (key(e) + " " + e["id"] + " " + e["title"] + " " + e.get("summary", "") + " " +
               " ".join(e.get("tags", [])) + " " + e["category"]).lower()
        if all(t in hay for t in terms):
            hits.append(e)
    print(f"{len(hits)} match(es) for: {' '.join(terms)}\n")
    for e in hits[:60]: out(e)
    if len(hits) > 60: print(f"... and {len(hits)-60} more — narrow your terms")
elif cmd in ("show", "cat", "read"):
    if len(args) < 2:
        print("usage: roxx-arsenal show <name|ID>"); sys.exit(1)
    hit = find(args[1])
    if not hit:
        print("no skill matched", args[1]); sys.exit(1)
    out(hit, full=True)
elif cmd == "path":
    hit = find(args[1]) if len(args) > 1 else None
    if not hit: print("no skill matched"); sys.exit(1)
    print(path(hit))
elif cmd == "list":
    cat = args[1].lower() if len(args) > 1 else ""
    for e in entries:
        if not cat or e["category"].lower().startswith(cat):
            print(f"{key(e):58s} [{e['category']}] {e['title'][:70]}")
elif cmd == "categories":
    for k, v in sorted(man.get("counts", {}).items(), key=lambda x: -x[1]):
        print(f"{k:24s} {v}")
elif cmd == "stats":
    print(f"ROXX ARSENAL — {man['total']:,} real SKILL.md skills (v{man.get('version','?')}) at {base}")
    for k, v in sorted(man.get("counts", {}).items(), key=lambda x: -x[1]):
        print(f"  {k:22s} {v:,}")
elif cmd == "random":
    out(random.choice(entries), full=True)
elif cmd == "activate":
    if len(args) < 2: print("usage: roxx-arsenal activate <name>"); sys.exit(1)
    hit = find(args[1])
    if not hit: print("no skill matched", args[1]); sys.exit(1)
    os.makedirs(OC_SK, exist_ok=True)
    dst = os.path.join(OC_SK, key(hit))
    if os.path.islink(dst) or os.path.exists(dst):
        print("already active:", key(hit)); sys.exit(0)
    os.symlink(os.path.dirname(path(hit)), dst)
    print("activated for OpenCode:", key(hit), "->", dst)
elif cmd == "deactivate":
    hits = [e for e in entries if key(e) == args[1].lower().replace("_", "-")] if len(args) > 1 else []
    if not hits: print("usage: roxx-arsenal deactivate <name>"); sys.exit(1)
    dst = os.path.join(OC_SK, key(hits[0]))
    if os.path.islink(dst): os.unlink(dst); print("deactivated:", key(hits[0]))
    else: print("not active:", key(hits[0]))
else:
    print("""roxx-arsenal — ROXX arsenal of real SKILL.md skills

  roxx-arsenal search <terms...>     search all 10,000+ skills (name/id/title/summary/tags)
  roxx-arsenal show <name|ID>        print a skill's full SKILL.md
  roxx-arsenal list [category]       list skills (or one category)
  roxx-arsenal categories            categories + counts
  roxx-arsenal stats                 arsenal totals
  roxx-arsenal random                random full skill
  roxx-arsenal path <name>           filesystem path of the SKILL.md
  roxx-arsenal activate <name>       symlink skill into ~/.config/opencode/skills/
  roxx-arsenal deactivate <name>     remove that symlink""")
PY
