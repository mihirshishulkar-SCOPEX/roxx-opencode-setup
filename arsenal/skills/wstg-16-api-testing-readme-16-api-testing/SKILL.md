---
name: wstg-16-api-testing-readme-16-api-testing
description: "OWASP WSTG test WSTG-16-API-TESTING-README — 16 API Testing. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-16-API-TESTING-README — 16 API Testing

**ID:** WSTG-16-API-TESTING-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, testing

> OWASP Web Security Testing Guide (v4.2) · category: API_Testing

16.0 [API Testing Overview](00-API_Testing_Overview.md)

16.1 [API Reconnaissance](01-Reconnaissance.md)

16.2 [API Broken Object Level Authorization](02-Broken_Object_Level_Authorization.md)

16.3 [Excessive Data Exposure](03-Excessive_Data_Exposure.md)

16.4 [API Broken Function Level Authorization](04-Broken_Function_Level_Authorization.md)

16.5 [Testing API Authentication Mechanisms](05-Authentication_Mechanisms.md)

16.6 [API Rate Limiting and Resource Consumption](06-Rate_Limiting_and_Resource_Consumption.md)

16.7 [API Mass Assignment](07-Mass_Assignment.md)

16.8 [GraphQL](08-GraphQL.md)

16.9 [Inbound Webhooks](09-Inbound_Webhooks.md)

16.10 [gRPC](10-gRPC.md)

16.11 [Unsafe Consumption of APIs](11-Unsafe_Consumption_of_APIs.md)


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
