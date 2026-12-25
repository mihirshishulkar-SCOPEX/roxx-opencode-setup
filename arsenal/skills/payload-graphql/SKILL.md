---
name: payload-graphql
description: "GraphQL Attack Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for GraphQL Attack Playbook and verifying injection points."
---

# GraphQL Attack Playbook

**ID:** PAYLOAD-graphql  ·  **Category:** payload  ·  **Tags:** payload, graphql, api

**Tags:** graphql, api

**Discovery:** `/graphql`, `/graphiql`, `/api/graphql`, `/v1/graphql`, `__typename`, `IntrospectionQuery`, GET/POST differences.

**Tests**
- Introspection enabled → dump schema (`graphql-cop`, `clairvoyance` if disabled).
- Field suggestions leak hidden fields even with introspection off.
- **BOLA/IDOR:** node(id:), object IDs, nested connections, batch queries via aliases.
- **Authz:** mutations without role checks, admin fields (`users`, `auditLogs`).
- **Injection:** SQLi/NoSQLi in args, GraphQL injection in filters, OS command in resolvers.
- **DoS limits:** deeply nested queries, recursive fragments, alias-batching, huge `first:`/`limit:` values.
- **Info leak:** error messages with stack traces, debug mode, `__schema` details.
- **CSRF:** GET mutations, form-encoded POST without CSRF token.
- **Batching:** JSON array queries bypass rate limit; `@defer`/`@stream` amplification.

**Tools:** graphql-cop, InQL, GraphQL Voyager, Burp.

**Validation:** prove accessing another user's object or invoking unauthorized mutation; include query + response.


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
