---
name: workflow-report-cvss
description: "CVSS 3.1 Scoring & Severity Justification — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# CVSS 3.1 Scoring & Severity Justification

**ID:** FLOW-report-cvss  ·  **Category:** workflow  ·  **Tags:** workflow, reporting, cvss

Score findings consistently and defend the rating.

## Playbook

1. Vector: AV (N/A/L/P) · AC (L/H) · PR (N/L/H) · UI (N/R) · S (U/C) · C/I/A (N/L/H)
2. Common bases: RCE unauthenticated = 9.8; auth IDOR = 6.5-8.1; stored XSS = 5.4-8.2
3. Justify each metric from the PoC (don't inflate)
4. Note scoring caveats: no impact = no admin influence, limited scope
5. Provide plain-English impact alongside vector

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
