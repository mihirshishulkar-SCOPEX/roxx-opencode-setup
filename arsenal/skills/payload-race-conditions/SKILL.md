---
name: payload-race-conditions
description: "Race Condition Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Race Condition Playbook and verifying injection points."
---

# Race Condition Playbook

**ID:** PAYLOAD-race-conditions  ·  **Category:** payload  ·  **Tags:** payload, race, business-logic, concurrency

**Tags:** race, business-logic, concurrency

**Targets:** coupon redemption, gift cards, withdrawals, votes/likes, follow, password reset, OTP verification, invite acceptance, seat/stock booking, account creation, refunds, anti-spam.

**Techniques**
- **Single-packet attack:** send 20-30 requests in one TCP packet (last-byte synchronization in Burp Repeater / Turbo Intruder `race.py`).
- **Parallel requests:** HTTP/2 multiplexing, last-byte sync.
- **Limit overrun:** send more than the allowed number simultaneously.
- **Time-of-check to time-of-use:** interleave validation and action requests (e.g. change email + confirm).
- **Connection warming / HTTP/2 single packet:** reduces jitter.
- Use idempotency-key testing: missing keys, different payload same key.

**Tools:** Burp Turbo Intruder, custom Python with `aiohttp`/`h2`, Caido.

**Validation:** demonstrate actual state change beyond allowed limits (e.g. 2 coupons applied twice, 2 withdrawals). Minimal scale, clean up.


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
