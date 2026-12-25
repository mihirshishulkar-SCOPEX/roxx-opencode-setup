---
name: payload-email-security
description: "Email, SPF/DKIM/DMARC & Mail Injection Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Email, SPF/DKIM/DMARC & Mail Injection Playbook and verifying injection points."
---

# Email, SPF/DKIM/DMARC & Mail Injection Playbook

**ID:** PAYLOAD-email-security  ·  **Category:** payload  ·  **Tags:** payload, email, spoofing, dmarc

**Tags:** email, spoofing, dmarc

**Injection:** newline injection into email fields (`%0a`, `%0d%0a`) to add headers/CC/BCC; SMTP header injection via name fields, contact forms, password reset emails.

**Domain email posture (defensive report material):** check SPF (`v=spf1`), DMARC (`v=DMARC1; p=none/quarantine/reject`), DKIM selectors, weak `~all`/`?all`. Tools: `dig`, `emhua`, mailspoof, mxtoolbox.

**Auth flows:** reset poisoning via Host header, email verification bypass (change email + confirm), alias/plus addressing abuse, unicode homoglyphs in email, IDN.

**Validation:** show header injection with a received test email you control, or DMARC misconfig evidence. Do not spoof third parties maliciously.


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
