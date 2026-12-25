---
name: payload-csp-clickjacking
description: "CSP / Clickjacking / Client-Side Defence Bypass Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for CSP / Clickjacking / Client-Side Defence Bypass Playbook and verifying injection points."
---

# CSP / Clickjacking / Client-Side Defence Bypass Playbook

**ID:** PAYLOAD-csp-clickjacking  ·  **Category:** payload  ·  **Tags:** payload, csp, clickjacking, client-side

**Tags:** csp, clickjacking, client-side

**Clickjacking:** check `X-Frame-Options` and CSP `frame-ancestors`. Test `<iframe src="https://target">`; frame-busting JS bypass; double framing; pointer-events tricks. PoC: HTML overlay requiring user click.

**CSP weaknesses**
- Missing CSP / `unsafe-inline` / `unsafe-eval` / wildcard sources / `data:` allowed.
- JSONP endpoints and Angular libraries when `script-src 'self'` exists.
- `base-uri` missing → injected `<base>`.
- `strict-dynamic` bypass via allowed gadgets; nonce reuse/predictable nonces.
- Report-only mode doesn't block.
- Exfil via `<link rel=prefetch>`, DNS, `window.open`, image/script tags.

**postMessage:** no origin check, targetOrigin `*`, listener with `eval`/`innerHTML`, iframe origin trust, window.opener leaks.

**Other:** tabnabbing (`rel=noopener`), DOM clobbering, dangling markup injection, Trusted Types absent.

**Validation:** clickjacking PoC HTML or CSP-bypass XSS proof.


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
