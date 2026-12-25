---
name: payload-idor-bola
description: "IDOR / BOLA Testing Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for IDOR / BOLA Testing Playbook and verifying injection points."
---

# IDOR / BOLA Testing Playbook

**ID:** PAYLOAD-idor-bola  ·  **Category:** payload  ·  **Tags:** payload, idor, bola, access-control

**Tags:** idor, bola, access-control

**Locate object references:** numeric IDs, UUIDs, slugs, hashes, filenames, email/phone, order numbers, invoice IDs, tenant IDs, nested object graphs.

**Tests**
- Horizontal: swap ID with another account you own; try sequential ±1.
- Hidden fields leaked in JS, API responses, emails, PDF exports, sitemaps.
- UUID v1 timestamp/randomness? leaked UUIDs from other endpoints? GraphQL `node(id:)`.
- Nested routes: `/users/1/orders/2` vs `/users/2/orders/2`; mixed path/body/header IDs.
- Batch endpoints: array of IDs, `?ids=`, `filter[id]`.
- Method swapping: GET blocked but POST/PUT accessible; v1 vs v2 auth differences.
- Wrapping tricks: `id[]=1`, `{"id":1}`, duplicate params, case sensitivity, trailing slash, `..;`.

**Validation:** demonstrate reading/modifying another account's data. Mask PII in report.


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
