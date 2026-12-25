---
name: cwe-444-inconsistent-interpretation-of-http-requests
description: "CWE-444 — Inconsistent Interpretation of HTTP Requests. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-444 — Inconsistent Interpretation of HTTP Requests

**ID:** CWE-444  ·  **Category:** cwe  ·  **Tags:** cwe, base, inconsistent, interpretation, http, requests

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product acts as an intermediary HTTP agent (such as a proxy or firewall) in the data flow between two entities such as a client and server, but it does not interpret malformed HTTP requests or responses in ways that are consistent with how the messages will be processed by those entities that are at the ultimate destination.

### Extended description

HTTP requests or responses (messages) can be malformed or unexpected in ways that cause web servers or clients to interpret the messages in different ways than intermediary HTTP agents such as load balancers, reverse proxies, web caching proxies, application firewalls, etc. For example, an adversary may be able to add duplicate or different header fields that a client or server might interpret as one set of messages, whereas the intermediary might interpret the same sequence of bytes as a different set of messages. For example, discrepancies can arise in how to handle duplicate headers like two Transfer-encoding (TE) or two Content-length (CL), or the malicious HTTP message will have different headers for TE and CL. The inconsistent parsing and interpretation of messages can allow the adversary to smuggle a message to the client/server without the intermediary being aware of it. This weakness is usually the result of the usage of outdated or incompatible HTTP protocol versions in the HTTP agents.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** HTTP Request Smuggling
- **TERM** HTTP Response Smuggling
- **TERM** HTTP Smuggling

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Non-Repudiation · **SCOPE** Access Control · **IMPACT** Unexpected State · **IMPACT** Hide Activities · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker could create HTTP messages to exploit a number of weaknesses including 1) the message can trick the web server to associate a URL with another URL's webpage and caching the contents of the webpage (web cache poisoning attack), 2) the message can be structured to bypass the firewall protection mechanisms and gain unauthorized access to a web application, and 3) the message can invoke a script or a page that returns client credentials (similar to a Cross Site Scripting attack).

### Observed examples

- **REFERENCE** CVE-2022-24766 · **DESCRIPTION** SSL/TLS-capable proxy allows HTTP smuggling when used in tandem with HTTP/1.0 services, due to inconsistent interpretation and input sanitization of HTTP messages within the body of another message · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-24766
- **REFERENCE** CVE-2021-37147 · **DESCRIPTION** Chain: caching proxy server has improper input validation (CWE-20) of headers, allowing HTTP response smuggling (CWE-444) using an LF line ending · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-37147
- **REFERENCE** CVE-2020-8287 · **DESCRIPTION** Node.js platform allows request smuggling via two Transfer-Encoding headers · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8287
- **REFERENCE** CVE-2006-6276 · **DESCRIPTION** Web servers allow request smuggling via inconsistent HTTP headers. · **LINK** https://www.cve.org/CVERecord?id

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use a web server that employs a strict HTTP parsing procedure, such as Apache [REF-433].
- **PHASE** Implementation · **DESCRIPTION** Use only SSL communication.
- **PHASE** Implementation · **DESCRIPTION** Terminate the client session after each request.
- **PHASE** System Configuration · **DESCRIPTION** Turn all pages to non-cacheable.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:436:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:436:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 273 33

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** HTTP Request Smuggling
- **TAXONOMY NAME** WASC · **ENTRY ID** 26 · **ENTRY NAME** HTTP Request Smuggling
- **TAXONOMY NAME** WASC · **ENTRY ID** 27 · **ENTRY NAME** HTTP Response Smuggling

## Notes

::TYPE:Theoretical:NOTE:Request smuggling can be performed due to a multiple interpretation error, where the target is an intermediary or monitor, via a consistency manipulation (Transfer-Encoding and Content-Length headers).::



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
