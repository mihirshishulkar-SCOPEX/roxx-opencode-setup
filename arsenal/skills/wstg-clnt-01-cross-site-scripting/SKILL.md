---
name: wstg-clnt-01-cross-site-scripting
description: "OWASP WSTG test WSTG-CLNT-01 — Cross Site Scripting. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-CLNT-01 — Cross Site Scripting

**ID:** WSTG-CLNT-01  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, client, side

> OWASP Web Security Testing Guide (v4.2) · category: Client-side

## Summary

[Cross-site scripting (XSS)](https://owasp.org/www-community/attacks/xss/) occurs when an application lets attacker-controlled data run as script in a victim's browser, in the context of the vulnerable site. The injected code can read what the page can read, act with the victim's session, and change what the victim sees.

The payload may travel through the server or be stored there, but it always executes on the client. For that reason, all XSS testing scenarios are grouped in this chapter:

- [Reflected XSS](01.1-Reflected_Cross_Site_Scripting.md): the payload is part of the request and is returned in the immediate response.
- [Stored XSS](01.2-Stored_Cross_Site_Scripting.md): the payload is saved by the application and later served to other users, or to the same user in another page.
- [DOM-based XSS](01.3-DOM-based_Cross_Site_Scripting.md): client-side JavaScript takes data from a source, such as the URL or `postMessage`, and passes it to a sink, such as `innerHTML` or `eval()`, without the server necessarily including the payload in its response.
- [Self DOM-based XSS](01.4-Self_DOM_Based_Cross_Site_Scripting.md): a DOM-based XSS that only triggers when the victims enter the payload themselves, so exploitation depends on social engineering.

These categories overlap. Reflected and stored describe where the payload comes from, while DOM-based describes where it is inserted into the page. A value stored on the server and later written to the page by client-side code is both stored and DOM-based. The [Types of XSS](https://owasp.org/www-community/Types_of_Cross-Site_Scripting) article describes this as Server XSS and Client XSS.

## Test Objectives

- Identify input that is reflected in responses, stored and later returned to users, or read by client-side code from a DOM source.
- Assess the input accepted and the encoding or sanitization applied for each output context.
- Identify DOM sinks and build payloads that pertain to each sink type.

## How to Test

Each sub-section describes the testing approach for one type of XSS. Across all of them:

1. Map every place where user-controllable data is rendered: HTML body, HTML attributes, JavaScript, CSS, and URLs. Include data that comes back later, in other pages, to other roles, or in other channels such as emails and exports.
2. For each output context, use a payload that would break out of that specific context. A payload that is harmless in the HTML body may execute inside a quoted attribute or a JavaScript string.
3. Review client-side code for sources and sinks, since DOM-based XSS may never appear in server responses.
4. Confirm execution and assess impact. A Content Security Policy (CSP) can limit exploitation, but it does not fix the underlying flaw, so report the injection even when CSP blocks the proof of concept.

## Remediation

Apply output encoding that matches the context in which data is rendered, prefer frameworks that escape by default, and sanitize any HTML that has to be accepted. Use CSP and Trusted Types as defense in depth.

See the [Cross Site Scripting Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cross_Site_Scripting_Prevention_Cheat_Sheet.html) and the [DOM-based XSS Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/DOM_based_XSS_Prevention_Cheat_Sheet.html).

## References

- [OWASP: Cross Site Scripting (XSS)](https://owasp.org/www-community/attacks/xss/)
- [OWASP: Types of XSS](https://owasp.org/www-community/Types_of_Cross-Site_Scripting)
- [OWASP XSS Filter Evasion Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/XSS_Filter_Evasion_Cheat_Sheet.html)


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
