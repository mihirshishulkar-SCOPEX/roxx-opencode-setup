---
name: cwe-620-unverified-password-change
description: "CWE-620 — Unverified Password Change. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-620 — Unverified Password Change

**ID:** CWE-620  ·  **Category:** cwe  ·  **Tags:** cwe, base, unverified, password, change

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

When setting a new password for a user, the product does not require knowledge of the original password, or using another form of authentication.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** This could be used by an attacker to change passwords for another user, thus gaining the privileges associated with that user.

### Observed examples

- **REFERENCE** CVE-2025-4903 · **DESCRIPTION** Router web interface allows unverified password change · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-4903
- **REFERENCE** CVE-2007-0681 · **DESCRIPTION** Web app allows remote attackers to change the passwords of arbitrary users without providing the original password, and possibly perform other unauthorized actions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-0681
- **REFERENCE** CVE-2000-0944 · **DESCRIPTION** Web application password change utility doesn't check the original password. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0944

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** When prompting for a password change, force the user to provide the original password in addition to the new password.
- **PHASE** Architecture and Design · **DESCRIPTION** Do not use forgotten password functionality. But if you must, ensure that you are only providing information to the actual user, e.g. by using an email address or challenge question that the legitimate user already provided in the past; do not allow the current user to change this identity information until the correct password has been provided.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP31 · **ENTRY NAME** Missing authentication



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
