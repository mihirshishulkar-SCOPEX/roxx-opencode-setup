---
name: owasp-api-top10-2023-api2-api2-2023-broken-authentication
description: "API2:2023 — Broken Authentication (API-TOP10-2023-API2). Use when assessing this OWASP risk area: testing methodology, attack vectors, common mistakes and chaining to maximum impact."
---

# API2:2023 — Broken Authentication

**ID:** API-TOP10-2023-API2  ·  **Category:** owasp-api-top10-2023  ·  **Tags:** owasp, api, auth, tokens

**Framework:** OWASP API Security Top 10:2023

## What it is

Authentication mechanisms are often implemented incorrectly, allowing credential stuffing, brute force, or token forgery.

## Testing checklist

- [ ] Test rate limiting, account lockout, and response differences on auth endpoints.
- [ ] Inspect token validation (JWT alg, expiry, revocation) and API key leakage.
- [ ] Check OAuth flows, MFA steps, and password reset on API routes.

## Evidence to capture

- Request/response pair or screenshot proving the behavior (redact PII).
- The exact role/account used and the role/resource that should have been denied.
- One-line statement of business impact (data, money, control).

## Remediation

- Enforce the control server-side on every request and every object.
- Add regression tests and monitoring; map to OWASP ASVS controls.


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
