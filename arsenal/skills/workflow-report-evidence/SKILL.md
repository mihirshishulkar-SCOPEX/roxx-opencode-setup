---
name: workflow-report-evidence
description: "Evidence Collection & PoC Hygiene — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# Evidence Collection & PoC Hygiene

**ID:** FLOW-report-evidence  ·  **Category:** workflow  ·  **Tags:** workflow, reporting, evidence

Capture proof cleanly without touching real user data.

## Playbook

1. Use your own test accounts; redact PII and secrets from screenshots
2. Capture raw request/response, exact URLs, timestamps, IDs
3. Provide a reproducible curl/Python script when possible
4. Video for multi-step flows
5. State what you did NOT access; clean up test data
6. Save artifacts with clear names; notarize hashes for chain-of-custody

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
