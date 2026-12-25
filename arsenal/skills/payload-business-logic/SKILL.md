---
name: payload-business-logic
description: "Business Logic Flaws Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Business Logic Flaws Playbook and verifying injection points."
---

# Business Logic Flaws Playbook

**ID:** PAYLOAD-business-logic  ·  **Category:** payload  ·  **Tags:** payload, business-logic, logic

**Tags:** business-logic, logic

**Workflow mapping:** signup → verify → onboarding → purchase → refund → support → delete. Draw states; find skips and replays.

**Classic bugs**
- Price manipulation: negative quantity, currency confusion, client-supplied price, integer overflow, decimal rounding.
- Coupons/gift cards: stacking, reuse, cross-user, expiry bypass, case/whitespace.
- Checkout: payment status spoofing, skip payment step, zero-amount order, currency swap.
- Subscription: trial abuse, plan downgrade/upgrade, proration, cancellation race.
- Refunds: refund after use, partial refund > paid, refund other order.
- Limits: unlimited invitations, storage, messages; rate-limit bypass via headers (`X-Forwarded-For`), case, unicode.
- Access: friend-only content without friendship, private post via direct URL.
- Abusing notifications/emails: spam, reset poisoning, invite acceptance after revocation.

**Validation:** minimal proof; quantify business impact honestly (e.g. $ value, number of accounts affected).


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
