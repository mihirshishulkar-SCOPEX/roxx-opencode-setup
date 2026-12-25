---
name: wstg-15-client-side-readme-15-client-side
description: "OWASP WSTG test WSTG-15-CLIENT-SIDE-README — 15 Client-side. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-15-CLIENT-SIDE-README — 15 Client-side

**ID:** WSTG-15-CLIENT-SIDE-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, client, side

> OWASP Web Security Testing Guide (v4.2) · category: Client-side

15.1 [Cross Site Scripting](01-Cross_Site_Scripting.md)

- 15.1.1 [Reflected Cross Site Scripting](01.1-Reflected_Cross_Site_Scripting.md)

- 15.1.2 [Stored Cross Site Scripting](01.2-Stored_Cross_Site_Scripting.md)

- 15.1.3 [DOM-Based Cross Site Scripting](01.3-DOM-based_Cross_Site_Scripting.md)

- 15.1.4 [Self DOM Based Cross Site Scripting](01.4-Self_DOM_Based_Cross_Site_Scripting.md)

15.2 [JavaScript Execution](02-JavaScript_Execution.md)

15.3 [HTML Injection](03-HTML_Injection.md)

15.4 [Client-side URL Redirect](04-Client-side_URL_Redirect.md)

15.5 [CSS Injection](05-CSS_Injection.md)

15.6 [Client-side Resource Manipulation](06-Client-side_Resource_Manipulation.md)

15.7 [Cross Origin Resource Sharing](07-Cross_Origin_Resource_Sharing.md)

15.8 [Clickjacking](08-Clickjacking.md)

15.9 [WebSockets](09-WebSockets.md)

15.10 [Web Messaging](10-Web_Messaging.md)

15.11 [Browser Storage](11-Browser_Storage.md)

15.12 [Cross Site Script Inclusion](12-Cross_Site_Script_Inclusion.md)

15.13 [Reverse Tabnabbing](13-Reverse_Tabnabbing.md)

15.14 [Client-side Template Injection](14-Client-Side_Template_Injection.md)

15.15 [DOM Clobbering](15-DOM_Clobbering.md)

15.16 [Cross-Site Leaks](16-Cross_Site_Leaks.md)

15.17 [Client-side Path Traversal](17-Client-side_Path_Traversal.md)

15.18 [Service Workers](18-Service_Workers.md)

15.19 [DNS Rebinding](19-DNS_Rebinding.md)

15.20 [Server-Sent Events](20-Server-Sent_Events.md)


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
