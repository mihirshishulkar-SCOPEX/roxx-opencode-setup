---
name: payload-session-management
description: "Session Management Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Session Management Playbook and verifying injection points."
---

# Session Management Playbook

**ID:** PAYLOAD-session-management  ·  **Category:** payload  ·  **Tags:** payload, session, cookies, auth

**Tags:** session, cookies, auth

**Checks**
- Cookie attributes: `Secure`, `HttpOnly`, `SameSite`, `Domain`/`Path` scope.
- Session fixation: set session before login and check if rotated.
- Session invalidation: logout does not invalidate server-side; password change leaves sessions alive.
- Token entropy/predictability (sequential, timestamp, JWT claims).
- IDOR of session IDs, session in URL, caching of authenticated pages (`Cache-Control`).
- Remember-me: persistent token weaknesses, cookie forgery.
- Multiple sessions allowed; concurrent login behavior.
- CSRF: state-changing GET, missing/weak token, SameSite absent, token not tied to user.

**Validation:** show account takeover or unauthorized access using session flaws on your own test accounts.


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
