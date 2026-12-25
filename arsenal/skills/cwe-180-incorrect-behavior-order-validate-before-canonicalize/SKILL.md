---
name: cwe-180-incorrect-behavior-order-validate-before-canonicalize
description: "CWE-180 — Incorrect Behavior Order: Validate Before Canonicalize. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-180 — Incorrect Behavior Order: Validate Before Canonicalize

**ID:** CWE-180  ·  **Category:** cwe  ·  **Tags:** cwe, variant, incorrect, behavior, order, validate, before, canonicalize

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product validates input before it is canonicalized.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** This prevents the product from detecting data that becomes invalid after the canonicalization step. An attacker can bypass the validation and launch attacks that expose weaknesses that would otherwise be prevented, such as injection.

### Observed examples

- **REFERENCE** CVE-2002-0433 · **DESCRIPTION** List files in web server using *.ext · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0433
- **REFERENCE** CVE-2003-0332 · **DESCRIPTION** Product modifies the first two letters of a filename extension after performing a security check, which allows remote attackers to bypass authentication via a filename with a .ats extension instead of a .hts extension. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0332
- **REFERENCE** CVE-2002-0802 · **DESCRIPTION** Database consumes an extra character when processing a character that cannot be converted, which could remove an escape character from the query and make the application subject to SQL injection attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0802
- **REFERENCE** CVE-2000-0191 · **DESCRIPTION** Overlaps fakechild/../realchild · **LINK** https://www.cve.org/CVERecord?i

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Inputs should be decoded and canonicalized to the application's current internal representation before being validated (CWE-180). Make sure that the application does not decode the same input twice (CWE-174). Such errors could be used to bypass allowlist validation schemes by introducing dangerous inputs after they have been checked.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:179:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 267 3 71 78 79 80

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Validate-Before-Canonicalize
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** IDS01-J · **ENTRY NAME** Normalize strings before validating them · **MAPPING FIT** Exact
- **TAXONOMY NAME** SEI CERT Oracle Coding Standard for Java · **ENTRY ID** IDS01-J · **ENTRY NAME** Normalize strings before validating them · **MAPPING FIT** Exact
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for P

## Notes

::TYPE:Relationship:NOTE:This overlaps other categories.::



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
