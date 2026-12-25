---
name: wstg-apit-05-testing-api-authentication-mechanisms
description: "OWASP WSTG test WSTG-APIT-05 — Testing API Authentication Mechanisms. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-APIT-05 — Testing API Authentication Mechanisms

**ID:** WSTG-APIT-05  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, testing

> OWASP Web Security Testing Guide (v4.2) · category: API_Testing

## Summary

APIs rely on stateless authentication mechanisms (JSON Web Tokens, OAuth 2.0 flows, API keys, and bearer tokens) to verify callers before granting access. Each mechanism introduces API-specific weaknesses that differ from traditional session-based web application authentication. An API key transmitted in a URL query string leaks into server logs and proxy caches. A bearer token that is never revoked allows indefinite access after credential compromise. An API key issued for a staging environment that is also accepted in production extends the impact of any key leak.

This article covers testing procedures for authentication weaknesses specific to API contexts. For general authentication mechanism testing, see [section 8](../08-Authentication/README.md). For JWT structure, signature, claim validation, and header parameter injection (`kid`, `jku`, `x5u`) testing, see [JSON Web Tokens (WSTG-SESS-10)](../10-Session_Management/10-JSON_Web_Tokens.md). For OAuth 2.0 grant types and token leakage, see [OAuth Weaknesses (WSTG-ATHZ-05)](../09-Authorization/05-OAuth_Weaknesses.md), and for authorization server tests including redirect URI validation, PKCE downgrade, and token lifetime, see [OAuth Authorization Server Weaknesses](../09-Authorization/05.1-OAuth_Authorization_Server_Weaknesses.md). For MFA bypass testing, see [Multi-Factor Authentication (WSTG-ATHN-10)](../08-Authentication/10-Multi-Factor_Authentication.md).

## Test Objectives

- Assess whether API keys are scoped, rotated, and transmitted securely.
- Determine whether bearer tokens are revocable after logout or credential change.
- Verify that OAuth 2.0 token scope is enforced at the authorization server and the resource server.
- Evaluate whether APIs that accept session cookies enforce CSRF defenses.
- Test whether authentication is enforced for every HTTP method on an endpoint.
- Confirm that OAuth token endpoints enforce rate limiting.


> (excerpt — see OWASP WSTG for the full chapter)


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
