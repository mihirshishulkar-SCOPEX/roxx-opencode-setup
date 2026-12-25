---
name: cwe-302-authentication-bypass-by-assumed-immutable-data
description: "CWE-302 — Authentication Bypass by Assumed-Immutable Data. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-302 — Authentication Bypass by Assumed-Immutable Data

**ID:** CWE-302  ·  **Category:** cwe  ·  **Tags:** cwe, base, authentication, bypass, assumed, immutable, data

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The authentication scheme or implementation uses key data elements that are assumed to be immutable, but can be controlled or modified by the attacker.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Sometimes

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2002-0367 · **DESCRIPTION** DebPloit · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0367
- **REFERENCE** CVE-2004-0261 · **DESCRIPTION** Web auth · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0261
- **REFERENCE** CVE-2002-1730 · **DESCRIPTION** Authentication bypass by setting certain cookies to true. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1730
- **REFERENCE** CVE-2002-1734 · **DESCRIPTION** Authentication bypass by setting certain cookies to true. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1734
- **REFERENCE** CVE-2002-2064 · **DESCRIPTION** Admin access by setting a cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2064
- **REFERENCE** CVE-2002-2054 · **DESCRIPTION** Gain privileges by setting cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2054
- **REFERENCE** CVE-2004-1611 · **DESCRIPTION** Product trust

## Remediation

- **PHASE** Architecture and Design Operation Implementation · **DESCRIPTION** Implement proper protection for immutable data (e.g. environment variable, hidden form fields, etc.)

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:807:VIEW ID:1000

**Related attack patterns (CAPEC):** 10 13 21 274 31 39 45 77

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Authentication Bypass via Assumed-Immutable Data
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC02-J · **ENTRY NAME** Do not base security checks on untrusted sources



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
