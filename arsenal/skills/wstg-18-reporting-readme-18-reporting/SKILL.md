---
name: wstg-18-reporting-readme-18-reporting
description: "OWASP WSTG test WSTG-18-REPORTING-README — 18 Reporting. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-18-REPORTING-README — 18 Reporting

**ID:** WSTG-18-REPORTING-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, reporting

> OWASP Web Security Testing Guide (v4.2) · category: Reporting

18.1 [Reporting Structure](01-Reporting_Structure.md)

18.2 [Vulnerability Naming Schemes](02-Naming_Schemes.md)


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
