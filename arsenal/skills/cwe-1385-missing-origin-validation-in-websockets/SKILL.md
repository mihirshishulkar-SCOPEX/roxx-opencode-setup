---
name: cwe-1385-missing-origin-validation-in-websockets
description: "CWE-1385 — Missing Origin Validation in WebSockets. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1385 — Missing Origin Validation in WebSockets

**ID:** CWE-1385  ·  **Category:** cwe  ·  **Tags:** cwe, variant, origin, validation, websockets

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a WebSocket, but it does not properly verify that the source of data or communication is valid.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- WebSockets provide a bi-directional low latency communication (near real-time) between a client and a server. WebSockets are different than HTTP in that the connections are long-lived, as the channel will remain open until the client or the server is ready to send the message, whereas in HTTP, once the response occurs (which typically happens immediately), the transaction completes.
- A WebSocket can leverage the existing HTTP protocol over ports 80 and 443, but it is not limited to HTTP. WebSockets can make cross-origin requests that are not restricted by browser-based protection mechanisms such as the Same Origin Policy (SOP) or Cross-Origin Resource Sharing (CORS).

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Alternate terms**

- **TERM** Cross-Site WebSocket hijacking (CSWSH) · **DESCRIPTION** this term is used for attacks that exploit this weakness

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Non-Repudiation · **SCOPE** Access Control · **IMPACT** Varies by Context · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** This makes CSRF attacks more powerful. The consequences will vary depending on the nature of the functionality that is vulnerable to CSRF. An attacker could effectively perform any operations as the victim. If the victim is an administrator or privileged user, the consequences may include obtaining complete control over the web application - deleting or stealing data, uninstalling the product, or using it to launch other attacks against all of the product's users. Because the attacker has the identity of the victim, the scope of the CSRF is limited only by the victim's privileges.

### Observed examples

- **REFERENCE** CVE-2020-25095 · **DESCRIPTION** web console for SIEM product does not check Origin header, allowing Cross Site WebSocket Hijacking (CSWH) · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-25095
- **REFERENCE** CVE-2018-6651 · **DESCRIPTION** Chain: gaming client attempts to validate the Origin header, but only uses a substring, allowing Cross-Site WebSocket hijacking by forcing requests from an origin whose hostname is a substring of the valid origin. · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-6651
- **REFERENCE** CVE-2018-14730 · **DESCRIPTION** WebSocket server does not check the origin of requests, allowing attackers to steal developer's code using a ws://127.0.0.1:3123/ connection. · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-14730
- **REFERENCE** CVE-2018-14731 · **DESCRIPTION** WebSocket server does not check the origin of requests, allowing at

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Enable CORS-like access restrictions by verifying the 'Origin' header during the WebSocket handshake.
- **PHASE** Implementation · **DESCRIPTION** Use a randomized CSRF token to verify requests.
- **PHASE** Implementation · **DESCRIPTION** Use TLS to securely communicate using 'wss' (WebSocket Secure) instead of 'ws'.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Require user authentication prior to the WebSocket connection being established. For example, the WS library in Node has a 'verifyClient' function.
- **PHASE** Implementation · **DESCRIPTION** Leverage rate limiting to prevent against DoS. Use of the leaky bucket algorithm can help with this. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Implementation · **DESCRIPTION** Use a library that provides restriction of the payload size. For example, WS library for Node includes 'maxPayloadoption' that can be set. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Implementation · **DESCRIPTION** Treat data/input as untrusted in both directions and apply the same data/input sanitization as XSS, SQLi, etc.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:346:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Communication Security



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
