---
name: payload-cache-poisoning
description: "Web Cache Poisoning & Deception Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Web Cache Poisoning & Deception Playbook and verifying injection points."
---

# Web Cache Poisoning & Deception Playbook

**ID:** PAYLOAD-cache-poisoning  ·  **Category:** payload  ·  **Tags:** payload, cache, poisoning, headers

**Tags:** cache, poisoning, headers

**Find unkeyed inputs:** headers the cache ignores (`X-Forwarded-Host`, `X-Forwarded-Scheme`, `X-Origin`, `X-Host`, `Forwarded`, `X-Forwarded-Port`), query params, cookies, locale headers, method overrides.

**Techniques**
- Fat GET (body on GET), parameter cloaking (`?a=1&a=2`, encoded `&`), `;` delimiters.
- Unkeyed query parameters reflected in HTML (XSS via cache), `utm_*` handling.
- Host header poisoning → cache serves attacker host/links.
- Cache deception: add `.css`/`.js`/`.jpg` to authenticated URLs → cache stores private data.
- `Vary`-header confusion, cache key normalization, `X-Original-URL` / `X-Rewrite-URL`.

**Tools:** Burp Param Miner, Web Cache Vulnerability Scanner (wcvs).

**Validation:** poison a page for your own request only (unique cache key), show the reflected payload; clean up / wait for TTL if needed.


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
