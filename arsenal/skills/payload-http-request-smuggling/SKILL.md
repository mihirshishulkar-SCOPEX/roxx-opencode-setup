---
name: payload-http-request-smuggling
description: "HTTP Request Smuggling Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for HTTP Request Smuggling Playbook and verifying injection points."
---

# HTTP Request Smuggling Playbook

**ID:** PAYLOAD-http-request-smuggling  ·  **Category:** payload  ·  **Tags:** payload, http-smuggling, cache, proxy

**Tags:** http-smuggling, cache, proxy

**Classes:** CL.TE, TE.CL, TE.TE, CL.0, H2.CL, H2.TE, H2.CL.0, response queue poisoning, client-side desync.

**Detection tips**
- Use HTTP/1.1 raw tooling (Burp Repeater with "Update Content-Length" off), `h2c` upgrade, HTTP/2 downgrade.
- Timeouts on malformed CL/TE; differential reactions between front-end and back-end.
- Headers to play with: `Transfer-Encoding: chunked`, `Content-Length`, obfuscations (`Transfer-Encoding : chunked`, duplicate headers, `\r\n` quirks, TE.CL with chunk extensions).
- Tools: Burp HTTP Request Smuggler extension, `smuggler.py` (defparam), `h2cSmuggler`.

**CL.TE template**
```
POST / HTTP/1.1
Host: target
Content-Length: 13
Transfer-Encoding: chunked

0

SMUGGLED
```
(adjust padding to front-end/back-end behavior)

**Impact:** poison next user's request/response, bypass auth, cache poisoning, credential theft.

**Validation:** prove desync via a harmless follow-up request being affected (e.g. your own marker). Do not attack other users.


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
