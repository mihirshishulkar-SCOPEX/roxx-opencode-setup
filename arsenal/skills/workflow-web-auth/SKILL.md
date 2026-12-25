---
name: workflow-web-auth
description: "Authentication Testing Workflow — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# Authentication Testing Workflow

**ID:** FLOW-web-auth  ·  **Category:** workflow  ·  **Tags:** workflow, web, auth

Systematically test login, registration, reset and session flows.

## Playbook

1. Enumerate valid users (responses, timing, reset flows, signup)
2. Brute-force / credential stuffing checks: rate limits, lockout, CAPTCHA, IP rotation via XFF
3. Default/weak credentials on admin panels
4. Registration: duplicate email, unicode/email normalization, invite bypass
5. Password reset: token strength, expiry, single use, host header poisoning
6. MFA: bypass, downgrade, reuse, backup codes, rate limits
7. OAuth/OIDC/SAML: redirect_uri, state, PKCE, signature validations

## Output

- A short map of what was checked and what remains.
- Candidate findings with request/response evidence.
- Confidence level per finding; only validated items move to the report.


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
