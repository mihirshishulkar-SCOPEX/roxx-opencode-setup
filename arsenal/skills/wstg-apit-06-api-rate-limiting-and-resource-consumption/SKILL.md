---
name: wstg-apit-06-api-rate-limiting-and-resource-consumption
description: "OWASP WSTG test WSTG-APIT-06 — API Rate Limiting and Resource Consumption. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-APIT-06 — API Rate Limiting and Resource Consumption

**ID:** WSTG-APIT-06  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, testing

> OWASP Web Security Testing Guide (v4.2) · category: API_Testing

## Summary

APIs without rate limits, request size limits, or query complexity controls are exposed to denial of service and resource exhaustion. Unlike traditional web applications that serve rendered pages, APIs return structured data and accept programmatic access, making automated abuse straightforward.

Common weaknesses include:

- Missing or bypassable rate limits on authentication and data endpoints.
- Unbounded pagination that allows a single request to dump entire datasets.
- Unchecked batch and bulk operations that multiply resource consumption.
- Unrestricted file upload sizes or counts.
- GraphQL queries with excessive depth, breadth, or alias counts that exhaust server-side resources.

This article corresponds to OWASP API Security Top 10 [API4:2023 Unrestricted Resource Consumption](https://owasp.org/API-Security/editions/2023/en/0xa4-unrestricted-resource-consumption/).

## Test Objectives

- Verify that per-client and per-endpoint rate limits are enforced.
- Identify bypass techniques for existing rate limits.
- Confirm that pagination, batch operations, and query complexity are bounded.
- Verify that upload size, response size, and timeout controls exist.


> (excerpt — see OWASP WSTG for the full chapter)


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
