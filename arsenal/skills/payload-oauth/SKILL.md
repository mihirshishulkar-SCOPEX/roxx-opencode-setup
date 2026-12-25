---
name: payload-oauth
description: "OAuth 2.0 / OIDC Attack Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for OAuth 2.0 / OIDC Attack Playbook and verifying injection points."
---

# OAuth 2.0 / OIDC Attack Playbook

**ID:** PAYLOAD-oauth  ·  **Category:** payload  ·  **Tags:** payload, oauth, oidc, auth, redirect

**Tags:** oauth, oidc, auth, redirect

**Checks**
- `redirect_uri`: open redirect, prefix/suffix match bypass (`https://app.com.evil.com`, `https://app.com@evil.com`, `https://app.com/cb/../evil`), wildcard suffix, path traversal, `localhost`/custom scheme abuse, missing exact-match.
- `state`: missing/static → CSRF/account linking attacks.
- `PKCE`: missing, `plain` downgrade, code verifier not checked.
- `response_type`: token/credential in fragment, hybrid flows.
- `scope`: escalation (`admin`, `openid profile email`), requested scope not validated.
- `client_id`/`client_secret`: leaked in JS/mobile, multiple redirect URIs, client credential brute force.
- **Token handling:** code reuse, audience/issuer validation, long-lived tokens, refresh token rotation, `id_token` signature/`alg` checks.
- **Account linking:** link attacker identity by email, pre-account takeover, unverified email.
- **Logout/SSO:** IdP-initiated logout CSRF.

**Tools:** Burp OAuth plugin, oauth-tester, custom proxies.

**Validation:** steal own token via redirect chain or bypass scope; never target others' accounts.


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
