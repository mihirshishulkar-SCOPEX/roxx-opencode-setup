---
name: workflow-recon-content
description: "Content Discovery & Directory Brute-Force — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# Content Discovery & Directory Brute-Force

**ID:** FLOW-recon-content  ·  **Category:** workflow  ·  **Tags:** workflow, recon, ffuf

Discover unlinked endpoints, backups, admin panels and files.

## Playbook

1. Wordlist strategy: raft, SecLists Discovery, tech-specific lists, custom target words
2. ffuf -w list -u https://t/FUZZ -mc 200,204,301,302,307,401,403 -fs <default size>
3. Extensions: .php, .asp, .aspx, .jsp, .bak, .old, .zip, .tar.gz, .sql, .env, .git
4. Header discovery: X-Original-URL, X-Rewrite-URL, Host fuzz
5. Recursion with -recursion; filter rate limits (429/503) and back off
6. Always check robots.txt, sitemap.xml, manifest.json, .well-known

## Output

- A short map of what was checked and what remains.
- Candidate findings with request/response evidence.
- Confidence level per finding; only validated items move to the report.


## Rules of engagement
- Use only against targets you are explicitly authorized to test.
- Prove impact with the minimum necessary request; never retain or expose real user data.
- Stop if you encounter PII/PHI or production damage; report through the program's disclosure channel.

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
