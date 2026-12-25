---
name: workflow-web-injection
description: "Injection Testing Workflow — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# Injection Testing Workflow

**ID:** FLOW-web-injection  ·  **Category:** workflow  ·  **Tags:** workflow, web, injection

Test all input vectors for server-side and client-side injection classes.

## Playbook

1. Enumerate inputs: query, body, headers, cookies, path, multipart filenames
2. Run per-class probes: XSS, SQLi, NoSQLi, SSTI, CMdi, XXE, LFI, SSRF, LDAP
3. Use OOB (Interactsh) for blind cases and time-based confirmations
4. Test encodings and WAF bypass when blocked
5. Confirm with minimal proof and note context/trigger for stored cases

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
