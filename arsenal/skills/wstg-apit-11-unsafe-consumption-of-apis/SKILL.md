---
name: wstg-apit-11-unsafe-consumption-of-apis
description: "OWASP WSTG test WSTG-APIT-11 — Unsafe Consumption of APIs. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-APIT-11 — Unsafe Consumption of APIs

**ID:** WSTG-APIT-11  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, testing

> OWASP Web Security Testing Guide (v4.2) · category: API_Testing

## Summary

Many APIs are also clients of other APIs. They ask a payment provider whether a charge succeeded, send an address to an enrichment service, read a profile from an identity provider, or pass a file to a scanning service. In these calls, the API under test is the client, and the answer comes from a system that another organization controls.

Developers tend to trust data from third-party APIs more than input from users, especially when a well-known company runs the service. As a result, the application often stores, displays, or forwards the response with less validation than user input receives. Two things undermine that trust. An attacker can compromise the provider or the connection to it. In addition, the provider often returns data that its own users entered, so anyone with an account at the provider can influence what the API receives.

The OWASP API Security Top 10 lists this risk as [API10:2023 Unsafe Consumption of APIs](https://owasp.org/API-Security/editions/2023/en/0xaa-unsafe-consumption-of-apis/). According to that entry, an API may be vulnerable when it:

- Interacts with other APIs over an unencrypted channel.
- Does not validate and sanitize data from other APIs before processing it or passing it to downstream components.
- Follows redirects without checking them.
- Does not limit the resources available to process third-party responses.
- Does not set timeouts for interactions with third-party services.

This test treats the API as a client. [Inbound Webhooks](09-Inbound_Webhooks.md) covers requests that a third party sends to the application. [Server-Side Request Forgery](../11-Injection/23-Server-Side_Request_Forgery.md) covers requests that you make the server send to a destination of your choice.

## Test Objectives

- Identify the third-party services that the API consumes, the data it exchanges with them, and who can influence what they return.
- Assess whether the API validates data from third parties and handles their redirects and errors safely.
- Assess whether the API encrypts its calls to third parties, verifies the server certificate, and applies timeouts and size limits.
- Determine whether the API sends credentials or unneeded data to third parties.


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
