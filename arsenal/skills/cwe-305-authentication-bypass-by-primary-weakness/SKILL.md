---
name: cwe-305-authentication-bypass-by-primary-weakness
description: "CWE-305 — Authentication Bypass by Primary Weakness. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-305 — Authentication Bypass by Primary Weakness

**ID:** CWE-305  ·  **Category:** cwe  ·  **Tags:** cwe, base, authentication, bypass, primary

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The authentication algorithm is sound, but the implemented mechanism can be bypassed as the result of a separate weakness that is primary to the authentication error.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2026-28411 · **DESCRIPTION** Chain: extract() of $_REQUEST variables (CWE-621) allows overwrite f variables used for authentication checks (CWE-305) · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-28411
- **REFERENCE** CVE-2002-1374 · **DESCRIPTION** The provided password is only compared against the first character of the real password. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1374
- **REFERENCE** CVE-2000-0979 · **DESCRIPTION** The password is not properly checked, which allows remote attackers to bypass access controls by sending a 1-character password that matches the first character of the real password. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0979
- **REFERENCE** CVE-2001-0088 · **DESCRIPTION** Chain: Forum software does not properly initialize an array, which inadvertently sets the password to a single character, allowing remote at

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Authentication Bypass by Primary Weakness

## Notes

::TYPE:Relationship:NOTE:Most authentication bypass errors are resultant, not primary.::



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
