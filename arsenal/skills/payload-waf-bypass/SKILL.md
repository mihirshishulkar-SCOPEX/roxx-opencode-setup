---
name: payload-waf-bypass
description: "WAF & Input Filter Bypass Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for WAF & Input Filter Bypass Playbook and verifying injection points."
---

# WAF & Input Filter Bypass Playbook

**ID:** PAYLOAD-waf-bypass  ·  **Category:** payload  ·  **Tags:** payload, waf, bypass, encoding

**Tags:** waf, bypass, encoding

**Identify WAF:** response headers (`Server`, `cf-ray`, `X-Sucuri-ID`), error pages, 403 signature, cookies, DNS/CNAME to WAF provider.

**Techniques**
- Encoding: URL double/triple encode, unicode, HTML entities, base64, UTF-16/UTF-7, overlong UTF-8.
- Case and whitespace fuzzing, tabs/newlines, comments (`/**/`, `--`, `#`), backticks, scientific notation.
- JSON quirks: duplicate keys, unicode escapes, `\u0000`, content-type switching (`text/plain` vs `application/json`), charset confusion.
- Parameter pollution, HPP, `;` vs `&`, array syntax, multipart/file upload boundary tricks.
- Header tricks: `X-Original-URL`, `X-Rewrite-URL`, `X-Forwarded-For`, `Content-Encoding: gzip`, chunked bodies.
- DNS/alternate hostnames, direct origin IP (bypass CDN), HTTP/1.0, HTTP/2.

**Tools:** wafw00f, Burp Intruder, nuclei `-t waf-bypass`, custom fuzz lists.

**Validation:** confirm the payload reaches the app (response diff) and prove the underlying bug.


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
