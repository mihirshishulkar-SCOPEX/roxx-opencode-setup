---
name: cwe-307-improper-restriction-of-excessive-authentication-attempt
description: "CWE-307 — Improper Restriction of Excessive Authentication Attempts. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-307 — Improper Restriction of Excessive Authentication Attempts

**ID:** CWE-307  ·  **Category:** cwe  ·  **Tags:** cwe, base, restriction, excessive, authentication, attempts

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not implement sufficient measures to prevent multiple failed authentication attempts within a short time frame.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.

## Detection methods

- **METHOD** Dynamic Analysis with Automated Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Web Application Scanner Web Services Scanner Database Scanners Cost effective for partial coverage: Host-based Vulnerability Scanners - Examine configuration for flaws, verifying that audit mechanisms work, ensure host configuration meets certain predefined criteria · **EFFECTIVENESS** High
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Fuzz Tester Framework-based Fuzzer Cost effective for partial coverage: Forced Path Execution · **EFFECTIVENESS** High
- **METHOD** Manual Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Focused Manual Spotcheck - Focused manual analysis of source Manual Source Code Review (not inspections) · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the followin

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker could perform an arbitrary number of authentication attempts using different passwords, and eventually gain access to the targeted account using a brute force attack.

### Observed examples

- **REFERENCE** CVE-2019-0039 · **DESCRIPTION** the REST API for a network OS has a high limit for number of connections, allowing brute force password guessing · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-0039
- **REFERENCE** CVE-1999-1152 · **DESCRIPTION** Product does not disconnect or timeout after multiple failed logins. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1152
- **REFERENCE** CVE-2001-1291 · **DESCRIPTION** Product does not disconnect or timeout after multiple failed logins. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1291
- **REFERENCE** CVE-2001-0395 · **DESCRIPTION** Product does not disconnect or timeout after multiple failed logins. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0395
- **REFERENCE** CVE-2001-1339 · **DESCRIPTION** Product does not disconnect or timeout after multiple failed logins. · **LINK** https://www.cve.org/CVERecor

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Common protection mechanisms include: Disconnecting the user after a small number of failed attempts Implementing a timeout Locking out a targeted account Requiring a computational task on the user's part.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid [REF-1482]. Consider using libraries with authentication capabilities such as OpenSSL or the ESAPI Authenticator. [REF-45]

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:287:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:799:VIEW ID:1000

**Related attack patterns (CAPEC):** 16 49 560 565 600 652 653

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY ID** AUTHENT.MULTFAIL · **ENTRY NAME** Multiple Failed Authentication Attempts not Prevented
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP34 · **ENTRY NAME** Unrestricted authentication
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Authentication and Password Management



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
