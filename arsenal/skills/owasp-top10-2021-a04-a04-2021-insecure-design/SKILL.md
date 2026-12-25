---
name: owasp-top10-2021-a04-a04-2021-insecure-design
description: "A04:2021 — Insecure Design (TOP10-2021-A04). Use when assessing this OWASP risk area: testing methodology, attack vectors, common mistakes and chaining to maximum impact."
---

# A04:2021 — Insecure Design

**ID:** TOP10-2021-A04  ·  **Category:** owasp-top10-2021  ·  **Tags:** owasp, design, business-logic, threat-model

**Framework:** OWASP Top 10:2021 — Web Application Security Risks

## What it is

Insecure design is a broad category representing missing or ineffective control design — flaws in business logic and threat modelling rather than implementation bugs.

## Testing checklist

- [ ] Model the business workflows and find steps that can be skipped, replayed, or reordered.
- [ ] Test race conditions on limits, coupons, refunds, voting, withdrawals.
- [ ] Challenge trust boundaries: can a user reach admin-only states?
- [ ] Look for missing rate limits on sensitive operations.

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
