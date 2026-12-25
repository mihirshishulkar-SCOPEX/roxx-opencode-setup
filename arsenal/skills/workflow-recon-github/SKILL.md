---
name: workflow-recon-github
description: "GitHub / Code Hosting Recon & Dorking — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# GitHub / Code Hosting Recon & Dorking

**ID:** FLOW-recon-github  ·  **Category:** workflow  ·  **Tags:** workflow, recon, secrets, github

Mine public code for secrets, endpoints and internal docs.

## Playbook

1. Search org repos, forks, branches, commit history, PR comments
2. Dorks: org:X password, api_key, secret, token, .env, docker-compose, Jenkinsfile
3. Use github code search, grep.app, sourcegraph, gitleaks (if repo public)
4. CI logs, release artifacts, issues with credentials/tokens
5. Check deleted secrets still in history — validate read-only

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
