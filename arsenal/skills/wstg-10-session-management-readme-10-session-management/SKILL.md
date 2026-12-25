---
name: wstg-10-session-management-readme-10-session-management
description: "OWASP WSTG test WSTG-10-SESSION-MANAGEMENT-README — 10 Session Management. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-10-SESSION-MANAGEMENT-README — 10 Session Management

**ID:** WSTG-10-SESSION-MANAGEMENT-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, session, management

> OWASP Web Security Testing Guide (v4.2) · category: Session_Management

10.1 [Session Management Schema](01-Session_Management_Schema.md)

10.2 [Cookies Attributes](02-Cookies_Attributes.md)

10.3 [Session Fixation](03-Session_Fixation.md)

10.4 [Exposed Session Variables](04-Exposed_Session_Variables.md)

10.5 [Cross Site Request Forgery](05-Cross_Site_Request_Forgery.md)

10.6 [Logout Functionality](06-Logout_Functionality.md)

10.7 [Session Timeout](07-Session_Timeout.md)

10.8 [Session Puzzling](08-Session_Puzzling.md)

10.9 [Session Hijacking](09-Session_Hijacking.md)

10.10 [JSON Web Tokens](10-JSON_Web_Tokens.md)

10.11 [Concurrent Sessions](11-Concurrent_Sessions.md)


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
