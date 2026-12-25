---
name: payload-api-testing
description: "API Security Testing Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for API Security Testing Playbook and verifying injection points."
---

# API Security Testing Playbook

**ID:** PAYLOAD-api-testing  ·  **Category:** payload  ·  **Tags:** payload, api, rest, openapi

**Tags:** api, rest, openapi

**Discovery**
- Swagger/OpenAPI at `/swagger`, `/openapi.json`, `/v2/api-docs`, `/docs`, `/redoc`, `/api-docs`.
- GraphQL, gRPC reflection, Postman collections, mobile traffic, JS bundles.
- Enumerate versions, staging hosts, API gateway paths (`/api/v1`, `/internal`, `/admin`).

**Checks**
- Auth on every method & object (BOLA/BFLA).
- Broken authentication: token entropy/JWT/OAuth, API keys in URLs.
- BOPLA/excessive data exposure: inspect full response vs docs.
- Mass assignment and parameter pollution.
- Rate limits and resource consumption (pagination `limit=`, regex, big payloads).
- HTTP verb tampering, method override, content-type switching.
- CORS, cache headers, error verbosity, debug endpoints.
- Business flow abuse (API6).

**Tools:** Burp, ffuf, kiterunner, nuclei, mitmproxy, postman.

**Validation:** reproducible request/response with impact.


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
