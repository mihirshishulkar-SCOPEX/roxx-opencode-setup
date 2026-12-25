---
name: wstg-12-error-handling-readme-12-error-handling
description: "OWASP WSTG test WSTG-12-ERROR-HANDLING-README — 12 Error Handling. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-12-ERROR-HANDLING-README — 12 Error Handling

**ID:** WSTG-12-ERROR-HANDLING-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, error, handling

> OWASP Web Security Testing Guide (v4.2) · category: Error_Handling

12.1 [Improper Error Handling](01-Improper_Error_Handling.md)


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
