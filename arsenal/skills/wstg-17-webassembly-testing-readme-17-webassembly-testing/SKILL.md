---
name: wstg-17-webassembly-testing-readme-17-webassembly-testing
description: "OWASP WSTG test WSTG-17-WEBASSEMBLY-TESTING-README — 17 WebAssembly Testing. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-17-WEBASSEMBLY-TESTING-README — 17 WebAssembly Testing

**ID:** WSTG-17-WEBASSEMBLY-TESTING-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

17.0 [WebAssembly Testing Overview](00-WebAssembly_Testing_Overview.md)

17.1 [WebAssembly Reconnaissance](01-WebAssembly_Reconnaissance.md)

17.2 [WebAssembly Static Analysis](02-WebAssembly_Static_Analysis.md)

17.3 [WebAssembly Dynamic Analysis](03-WebAssembly_Dynamic_Analysis.md)

17.4 [WebAssembly Memory Corruption](04-WebAssembly_Memory_Corruption.md)

17.5 [WebAssembly Host Boundary and WASI Misconfigurations](05-WebAssembly_Host_Boundary_and_WASI_Misconfigurations.md)

17.6 [WebAssembly Resource Exhaustion and Concurrency](06-WebAssembly_Resource_Exhaustion_and_Concurrency.md)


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
