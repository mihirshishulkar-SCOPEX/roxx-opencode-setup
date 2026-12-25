---
name: cwe-614-sensitive-cookie-in-https-session-without-secure-attribu
description: "CWE-614 — Sensitive Cookie in HTTPS Session Without 'Secure' Attribute. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-614 — Sensitive Cookie in HTTPS Session Without 'Secure' Attribute

**ID:** CWE-614  ·  **Category:** cwe  ·  **Tags:** cwe, variant, sensitive, cookie, https, session, secure, attribute

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The Secure attribute for sensitive cookies in HTTPS sessions is not set.

## Where it shows up

**Applicable platforms**

- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Session Management

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Omitting the secure flag makes it possible for the user agent to send the cookies in plaintext over an HTTP session.

### Observed examples

- **REFERENCE** CVE-2024-47833 · **DESCRIPTION** python library for ML and data science does not use the Secure flag (CWE-614) or HTTPOnly security attribute (CWE-1004) for session cookies. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-47833
- **REFERENCE** CVE-2004-0462 · **DESCRIPTION** A product does not set the Secure attribute for sensitive cookies in HTTPS sessions, which could cause the user agent to send those cookies in plaintext over an HTTP session with the product. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0462
- **REFERENCE** CVE-2008-3663 · **DESCRIPTION** A product does not set the secure flag for the session cookie in an https session, which can cause the cookie to be sent in http requests and make it easier for remote attackers to capture this cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3663
- **REFERENCE** CVE-2008-3662 · **DESCRIPTION

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Always set the secure attribute when the cookie should be sent via HTTPS only.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:319:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 102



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
