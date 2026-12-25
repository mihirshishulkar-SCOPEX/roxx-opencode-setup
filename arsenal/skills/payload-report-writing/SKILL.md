---
name: payload-report-writing
description: "Vulnerability Report Writing Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Vulnerability Report Writing Playbook and verifying injection points."
---

# Vulnerability Report Writing Playbook

**ID:** PAYLOAD-report-writing  ·  **Category:** payload  ·  **Tags:** payload, reporting, hackerone, bugcrowd

**Tags:** reporting, hackerone, bugcrowd

**Structure that gets triaged fast**
1. **Title** — impact-driven: "IDOR on /api/orders lets any user read other customers' order history".
2. **Summary** — 2-3 sentences: what, where, who can exploit, impact.
3. **Affected asset(s)** — exact URLs/hosts/versions.
4. **Severity** — CVSS 3.1 vector + score + justification; map to program VRT.
5. **Steps to reproduce** — numbered, copy-paste requests (or curl), test accounts, minimal.
6. **Evidence** — raw request/response, screenshots, video for complex flows. Redact PII.
7. **Impact** — business consequences (confidentiality/integrity/availability, accounts, money, data volume).
8. **Remediation** — specific fix + defense-in-depth.
9. **Duplication check** — search Hacktivity/known reports; mention novelty.

**Pro tips:** reproduce on a clean session, show two accounts where needed, quantify affected records, avoid scanner-only reports, mention chain potential, attach PoC script if helpful, keep it concise — triage clarity beats length.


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
