---
name: payload-cors
description: "CORS Misconfiguration Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for CORS Misconfiguration Playbook and verifying injection points."
---

# CORS Misconfiguration Playbook

**ID:** PAYLOAD-cors  ·  **Category:** payload  ·  **Tags:** payload, cors, client-side, access-control

**Tags:** cors, client-side, access-control

**What to test:** any API returning `Access-Control-Allow-Origin` (ACAO) with `Access-Control-Allow-Credentials: true`.

**Probe origins:** `Origin: https://evil.com`, `null`, `https://sub.target.com`, `https://target.com.evil.com`, `https://target.com:evil.com`, arbitrary scheme.

**Bug classes**
- Origin reflection with credentials → any site reads authenticated data.
- Wildcard `*` with credentials (invalid combo but misconfigs exist).
- Trusted subdomain with XSS → takeover → read data.
- `null` origin allowed → sandboxed iframe exploit.
- Pre-flight bypass: missing `Access-Control-Allow-Methods` validation.
- Regex/prefix/suffix allowlist weaknesses.

**Validation:** show a cross-origin JS snippet (or curl output) returning `Access-Control-Allow-Origin: https://evil.com` + `Allow-Credentials: true` on an authenticated endpoint with sensitive data.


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
