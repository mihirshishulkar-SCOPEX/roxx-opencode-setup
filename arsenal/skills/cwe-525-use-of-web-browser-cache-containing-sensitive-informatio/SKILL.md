---
name: cwe-525-use-of-web-browser-cache-containing-sensitive-informatio
description: "CWE-525 — Use of Web Browser Cache Containing Sensitive Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-525 — Use of Web Browser Cache Containing Sensitive Information

**ID:** CWE-525  ·  **Category:** cwe  ·  **Tags:** cwe, variant, browser, cache, containing, sensitive, information

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The web application does not use an appropriate caching policy that specifies the extent to which each web page and associated form fields should be cached.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Browsers often store information in a client-side cache, which can leave behind sensitive information for other users to find and exploit, such as passwords or credit card numbers. The locations at most risk include public terminals, such as those in libraries and Internet cafes.

### Observed examples

- **REFERENCE** CVE-2024-30127 · **DESCRIPTION** Product does not set the no-cache option in the HTTP Cache-Control header, allowing sensitive information to be cached · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-30127
- **REFERENCE** CVE-2024-45314 · **DESCRIPTION** Login form for an application development framework does not set no-cache and other options in the HTTP Cache-Control header, allowing sensitive information to be cached · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-45314

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Protect information stored in cache.
- **PHASE** Implementation · **DESCRIPTION** Use a restrictive caching policy for forms and web pages that potentially contain sensitive information, such as no-cache in the Cache-Control header.
- **PHASE** Architecture and Design · **DESCRIPTION** Do not store unnecessarily sensitive information in the cache.
- **PHASE** Architecture and Design · **DESCRIPTION** Consider using encryption in the cache.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:524:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 37

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A2 · **ENTRY NAME** Broken Access Control · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific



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
