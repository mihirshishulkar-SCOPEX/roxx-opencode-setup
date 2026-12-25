#!/usr/bin/env python3
"""
roxx-evolve — self-expanding CVE learner for the ROXX Arsenal (real SKILL.md format).

Pulls the newest exploited / critical CVEs from CISA KEV + NVD, creates a real Agent
Skill for each new CVE at `skills/<cve-id>/SKILL.md` (YAML name + description + Titanium
Protocol), and updates `manifest.json`. Designed for cron / automation or on demand:

    roxx-evolve            pull CISA KEV + NVD recent, add new CVE skills
    roxx-evolve --check    show whether new CVEs are available (no write)
    roxx-evolve --stats    arsenal stats

Self-healing: if the arsenal is missing, it recreates the folder + manifest.
"""
import json, os, sys, datetime, urllib.request, re

ARS = os.environ.get("ROXX_ARSENAL_DIR") or os.path.join(os.path.expanduser("~"), ".roxx-slave", "arsenal")
SK = os.path.join(ARS, "skills")
MAN = os.path.join(ARS, "manifest.json")
UA = {"User-Agent": "roxx-evolve/3.0 (+https://github.com/mihirshishulkar-SCOPEX/roxx-windows-console)"}

TITANIUM = """
---

## ⚡ Titanium Protocol — any model, elite execution
Run this loop on every task, whatever model you are:
1. **OBSERVE** — gather real evidence first (HTTP responses, code, tool output). Never assume.
2. **HYPOTHESIZE** — list ≥3 attack paths; rank by reachable impact (P1 > P2 > P3) and take the highest.
3. **PROBE** — test with the smallest non-destructive request/payload; vary encoding, vector and endpoint on failure.
4. **VERIFY** — demand reproducible request+response evidence; self-critique for false positives before claiming anything.
5. **CHAIN** — escalate every hit: info leak → IDOR/ATO/SSRF → mass PII / cash / RCE. P3 + P2 = P1.
6. **ADAPT** — record what failed and why; switch technique or load another skill (`roxx-arsenal search <kw>`); never repeat the same failed probe unchanged.
7. **REPORT** — impact first, CVSS, exact repro, raw evidence, fix. No evidence = not a finding.

Behave like the strongest frontier model: exhaustive, precise, relentless, zero hallucination.
"""


def get(url, timeout=30):
    req = urllib.request.Request(url, headers=UA)
    return urllib.request.urlopen(req, timeout=timeout).read()


def load_man():
    if not os.path.exists(MAN):
        os.makedirs(ARS, exist_ok=True)
        return {"name": "ROXX Arsenal", "version": "3.0.0", "format": "agent-skills", "total": 0, "counts": {}, "entries": []}
    try:
        return json.load(open(MAN, encoding="utf-8"))
    except Exception:
        return {"name": "ROXX Arsenal", "version": "3.0.0", "format": "agent-skills", "total": 0, "counts": {}, "entries": []}


def save_man(man):
    os.makedirs(ARS, exist_ok=True)
    tmp = MAN + ".tmp"
    json.dump(man, open(tmp, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    os.replace(tmp, MAN)


def skill_name(cid):
    n = re.sub(r"[^a-z0-9]+", "-", cid.lower()).strip("-")
    return n[:64]


def fetch_kev():
    d = json.loads(get("https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json", 40))
    out = []
    for v in d.get("vulnerabilities", [])[-120:]:
        desc = f"{v.get('vendorProject','')} {v.get('product','')} — {v.get('shortDescription','')}"
        out.append({"id": v.get("cveID"), "sev": "KEV", "score": None, "cwe": [],
                    "date": v.get("dateAdded", ""), "desc": desc[:900], "tags": ["kev", "exploited"]})
    return out


def fetch_nvd_recent(days=5):
    end = datetime.datetime.utcnow()
    start = end - datetime.timedelta(days=days)
    url = ("https://services.nvd.nist.gov/rest/json/cves/2.0?pubStartDate="
           + start.strftime("%Y-%m-%dT%H:%M:%S.000") + "&pubEndDate=" + end.strftime("%Y-%m-%dT%H:%M:%S.000"))
    d = json.loads(get(url, 60))
    out = []
    for it in d.get("vulnerabilities", [])[:150]:
        c = it.get("cve", {})
        cid = c.get("id", "")
        if not cid.startswith("CVE-"):
            continue
        desc = next((x.get("value", "") for x in c.get("descriptions", []) if x.get("lang") == "en"), "")
        m = c.get("metrics", {}) or {}
        score = None; sev = None
        for key in ("cvssMetricV31", "cvssMetricV40", "cvssMetricV30", "cvssMetricV2"):
            if m.get(key):
                cd = m[key][0].get("cvssData", {}) or {}
                score = cd.get("baseScore")
                sev = m[key][0].get("baseSeverity") or cd.get("baseSeverity")
                break
        cwe = []
        for w in c.get("weaknesses", []) or []:
            for x in w.get("description", []) or []:
                v = (x.get("value") or "").upper()
                if v.startswith("CWE-") and v not in cwe:
                    cwe.append(v)
        out.append({"id": cid, "sev": (sev or "UNKNOWN").upper(), "score": score, "cwe": cwe[:4],
                    "date": (c.get("published") or "")[:10], "desc": desc[:900], "tags": []})
    return out


def skill_md(cid, sev, score, cwe, date, desc, extra_tags):
    name = skill_name(cid)
    first = (desc or "CVE hunt brief").replace('"', "'")
    summary = first[:150]
    tags = ["cve", sev.lower()] + [c.lower() for c in cwe[:3]] + extra_tags
    description = (f"{cid} ({sev}, CVSS {score if score is not None else 'n/a'}) — {summary}. "
                   f"Use when hunting this CVE: fingerprint affected versions, reproduce safely, verify and chain.")
    description = " ".join(description.split())
    body = f"""---
name: {name}
description: {json.dumps(description[:1000], ensure_ascii=False)}
---

# {cid} — CVE Hunt Brief

**ID:** {cid}  ·  **Category:** cve  ·  **Tags:** {', '.join(tags)}

**Severity:** {sev}  ·  **CVSS:** {score}  ·  **Published:** {date}
**CWE:** {', '.join(cwe) if cwe else 'n/a'}

## Description
{desc or '_No description in the feed._'}

## Hunt checklist
- [ ] Fingerprint the affected product and version (banner, JS/source map, package lock, Nuclei tech detect).
- [ ] Pull the vendor advisory + public references and map the vulnerable code path.
- [ ] `websearch "{cid} PoC"` — check GitHub, Exploit-DB, security blogs for a verified reproduction.
- [ ] Reproduce only on your own lab instance or an explicitly authorized target; minimal, non-destructive proof.
- [ ] Note the exact request/response, affected versions, and the prerequisite configuration.
- [ ] If a new technique or payload is verified, append it below and keep this skill updated.

## Self-evolving note
Generated by roxx-evolve from CISA KEV / NVD. Enrich it with fresh web research when hunting.
"""
    return name, tags, summary, body + TITANIUM


def add_records(records, check=False):
    man = load_man()
    have = {e.get("id") for e in man.get("entries", [])}
    new = []
    seen = set()
    for r in records:
        cid = r.get("id")
        if cid and cid not in have and cid not in seen:
            new.append(r); seen.add(cid)
    if check:
        return len(new), len(have)
    if not new:
        return 0, len(have)
    for r in new:
        cid = r["id"]; sev = r.get("sev") or "UNKNOWN"
        name, tags, summary, md = skill_md(cid, sev, r.get("score"), r.get("cwe") or [], r.get("date") or "",
                                            (r.get("desc") or "").strip(), r.get("tags") or [])
        d = os.path.join(SK, name)
        os.makedirs(d, exist_ok=True)
        with open(os.path.join(d, "SKILL.md"), "w", encoding="utf-8") as f:
            f.write(md)
        man["entries"].append({"id": cid, "name": name, "title": f"{cid} — " + (r.get("desc") or "CVE hunt brief")[:78].replace('"', "'"),
                               "category": "cve", "tags": tags, "summary": summary, "file": f"skills/{name}/SKILL.md"})
    man["total"] = len(man["entries"])
    man["counts"]["cve"] = man["counts"].get("cve", 0) + len(new)
    man["version"] = "3.0.0"
    man["format"] = "agent-skills"
    save_man(man)
    return len(new), len(man["entries"])


def main():
    args = sys.argv[1:]
    if args and args[0] == "--stats":
        man = load_man()
        print(f"ROXX ARSENAL — {man.get('total', 0):,} SKILL.md skills (v{man.get('version', '?')})")
        for k, v in sorted((man.get("counts") or {}).items(), key=lambda x: -x[1]):
            print(f"  {k:22s} {v:,}")
        return
    records = []
    errs = []
    try:
        records += fetch_kev()
    except Exception as e:
        errs.append(f"KEV: {e}")
    for days in (5, 21, 90):
        try:
            records += fetch_nvd_recent(days)
            break
        except Exception as e:
            errs.append(f"NVD({days}d): {e}")
    if not records:
        print("[roxx-evolve] no intel fetched:", "; ".join(errs))
        sys.exit(1)
    if args and args[0] == "--check":
        new, total = add_records(records, check=True)
        print(f"[roxx-evolve] {len(records)} intel records fetched · {new} new CVEs not yet in arsenal · {total:,} current skills")
        return
    added, total = add_records(records)
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    try:
        log = os.path.join(os.path.dirname(ARS), "evolve.log")
        with open(log, "a", encoding="utf-8") as f:
            f.write(f"{stamp} fetched={len(records)} added={added} total={total} errs={'; '.join(errs)}\n")
    except Exception:
        pass
    print(f"[roxx-evolve] fetched {len(records)} intel records · added {added} new CVE skills · total {total:,}")


if __name__ == "__main__":
    main()
