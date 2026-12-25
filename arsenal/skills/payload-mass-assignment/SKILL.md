---
name: payload-mass-assignment
description: "Mass Assignment / API Parameter Tampering Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Mass Assignment / API Parameter Tampering Playbook and verifying injection points."
---

# Mass Assignment / API Parameter Tampering Playbook

**ID:** PAYLOAD-mass-assignment  ·  **Category:** payload  ·  **Tags:** payload, mass-assignment, api, idor

**Tags:** mass-assignment, api, idor

**Approach:** capture an update/create request, add fields that exist on the model but aren't intended to be user-controlled.

**Field guesses**
```
role, roles, is_admin, isAdmin, admin, is_staff, active, verified, email_verified,
account_type, plan, tier, credits, balance, price, amount, status, owner, ownerId,
user_id, userId, tenant_id, permissions, scopes, features, limits, discount, trial,
created_at, deleted_at, locale, password, password_hash, mfa_enabled, approved
```

**Variants**
- Nested objects: `{"user":{"role":"admin"}}`, arrays, dot/bracket notation (`user[role]=admin`).
- JSON vs form-encoded differences, PUT vs PATCH, `X-HTTP-Method-Override`.
- Duplicate keys (`{"role":"user","role":"admin"}`), case variations (`Role`, `ROLE`).
- Hidden fields from GET responses, OpenAPI schemas, JS models, GraphQL mutations.

**Tools:** Burp Intruder, `param-miner`, `mass-assignment` custom scripts.

**Validation:** show privilege escalation or unauthorized modification on your own test account; revert state after proof.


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
