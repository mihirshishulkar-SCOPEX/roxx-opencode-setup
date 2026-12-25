---
name: payload-jwt
description: "JWT Attack Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for JWT Attack Playbook and verifying injection points."
---

# JWT Attack Playbook

**ID:** PAYLOAD-jwt  ·  **Category:** payload  ·  **Tags:** payload, jwt, auth, tokens

**Tags:** jwt, auth, tokens

**Inspection:** decode header/payload (`base64url -d`), check `alg`, `kid`, `jku`, `x5u`, `typ`, claims (`sub`, `role`, `exp`, `aud`, `iss`).

**Attack classes**
1. **alg none:** set header `{"alg":"none","typ":"JWT"}` and drop signature (variants: `None`, `NONE`, `nOnE`).
2. **Algorithm confusion (RS256→HS256):** sign with the public key as HMAC secret.
3. **Weak HMAC secret:** crack with hashcat (`-m 16500 jwt.txt wordlist`), jwt_tool.
4. **kid injection:** path traversal/command injection/SQLi in `kid`, e.g. `../../dev/null`, `|id`, or kid used in database lookup.
5. **jku/x5u abuse:** host attacker JWKS; ensure library trusts it without allowlist.
6. **Claim tampering:** change `sub`, `role`, `email`, `is_admin`, remove `exp`; test if signature is verified at all.
7. **JWK embedded:** `{"jwk":{...}}` trusted by library.
8. **Token confusion:** accept access token as id token, cross-audience use, refresh token misuse.
9. **No expiry/revocation:** replay after logout/password change.

**Tools:** jwt_tool, jwt-cracker, hashcat, Burp JWT Editor.

**Validation:** show access to another user's/role's data with a modified token. Minimal proof.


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
