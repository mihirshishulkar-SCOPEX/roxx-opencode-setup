---
name: wstg-13-weak-cryptography-readme-13-weak-cryptography
description: "OWASP WSTG test WSTG-13-WEAK-CRYPTOGRAPHY-README — 13 Weak Cryptography. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-13-WEAK-CRYPTOGRAPHY-README — 13 Weak Cryptography

**ID:** WSTG-13-WEAK-CRYPTOGRAPHY-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, weak, cryptography

> OWASP Web Security Testing Guide (v4.2) · category: Weak_Cryptography

13.1 [Weak Transport Layer Security](01-Weak_Transport_Layer_Security.md)

13.2 [Padding Oracle](02-Padding_Oracle.md)

13.3 [Sensitive Information Sent via Unencrypted Channels](03-Sensitive_Information_Sent_via_Unencrypted_Channels.md)

13.4 [Weak Cryptographic Primitives](04-Weak_Cryptographic_Primitives.md)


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
