---
name: payload-password-reset
description: "Password Reset & OTP Attack Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Password Reset & OTP Attack Playbook and verifying injection points."
---

# Password Reset & OTP Attack Playbook

**ID:** PAYLOAD-password-reset  ·  **Category:** payload  ·  **Tags:** payload, auth, password-reset, otp

**Tags:** auth, password-reset, otp

**Reset token issues:** predictable/weak token, short expiry, not rotated after use, token leaked in Referer, token valid after email change, token in response/logs, reusability.

**Host header injection:** poison reset link via `Host`, `X-Forwarded-Host`, `X-Original-URL` if reset URL uses request headers.

**Flows:** email enumeration via response timing/messages, reset for unverified email, account takeover via shared/alias emails, token bound to user vs session.

**OTP/MFA bypasses**
- Response manipulation (change `"success":false`), status codes.
- Brute force without rate limit, OTP reuse, OTP valid for other accounts (email parameter swap), null/0 values, expired OTP.
- Step skipping: direct access to post-OTP route, fallback endpoints.
- Rate-limit bypass: X-Forwarded-For rotation, encoding, different endpoints, graphql batching.
- Backup codes: predictable/static.
- MFA disable without re-auth; session not invalidated.

**Validation:** perform takeover on your own second account only; document exact steps.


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
