---
name: cwe-222-truncation-of-security-relevant-information
description: "CWE-222 — Truncation of Security-relevant Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-222 — Truncation of Security-relevant Information

**ID:** CWE-222  ·  **Category:** cwe  ·  **Tags:** cwe, base, truncation, security, relevant, information

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product truncates the display, recording, or processing of security-relevant information in a way that can obscure the source or nature of an attack.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** The source of an attack will be difficult or impossible to determine. This can allow attacks to the system to continue without notice.

### Observed examples

- **REFERENCE** CVE-2005-0585 · **DESCRIPTION** Web browser truncates long sub-domains or paths, facilitating phishing. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0585
- **REFERENCE** CVE-2004-2032 · **DESCRIPTION** Bypass URL filter via a long URL with a large number of trailing hex-encoded space characters. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2032
- **REFERENCE** CVE-2003-0412 · **DESCRIPTION** application server does not log complete URI of a long request (truncation). · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0412

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:221:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Truncation of Security-relevant Information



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
