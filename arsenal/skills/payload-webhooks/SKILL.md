---
name: payload-webhooks
description: "Webhook Security Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Webhook Security Playbook and verifying injection points."
---

# Webhook Security Playbook

**ID:** PAYLOAD-webhooks  ·  **Category:** payload  ·  **Tags:** payload, webhooks, api, hooks

**Tags:** webhooks, api, hooks

**Checks**
- Signature verification: missing `X-Hub-Signature`, weak HMAC, timing-safe compare, secret leaked.
- Replay: no timestamp/nonce validation; replay old valid webhooks.
- SSRF: webhook URL points to internal services; redirects allowed.
- URL validation bypass: allowlist bypass, DNS rebinding, `http://127.0.0.1@allowed`.
- Header injection / CRLF in webhook config.
- Event type confusion, missing idempotency → duplicate actions.
- Delivery to internal hosts via registered URL, e.g. cloud metadata.
- Exposed webhook secret/endpoint in JS.

**Validation:** send your own test event with valid/invalid signature to a webhook you control (or use the platform's test button).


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
