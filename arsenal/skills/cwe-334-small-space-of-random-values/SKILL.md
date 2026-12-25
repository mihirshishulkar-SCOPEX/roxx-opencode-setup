---
name: cwe-334-small-space-of-random-values
description: "CWE-334 — Small Space of Random Values. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-334 — Small Space of Random Values

**ID:** CWE-334  ·  **Category:** cwe  ·  **Tags:** cwe, base, small, space, random, values

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The number of possible random values is smaller than needed by the product, making it more susceptible to brute force attacks.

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

- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Other · **NOTE** An attacker could easily guess the values used. This could lead to unauthorized access to a system if the seed is used for authentication and authorization.

### Observed examples

- **REFERENCE** CVE-2002-0583 · **DESCRIPTION** Product uses 5 alphanumeric characters for filenames of expense claim reports, stored under web root. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0583
- **REFERENCE** CVE-2002-0903 · **DESCRIPTION** Product uses a small number of random numbers for a code to approve an action, and also uses predictable new user IDs, allowing attackers to hijack new accounts. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0903
- **REFERENCE** CVE-2003-1230 · **DESCRIPTION** SYN cookies implementation only uses 32-bit keys, making it easier to brute force ISN. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1230
- **REFERENCE** CVE-2004-0230 · **DESCRIPTION** Complex predictability / randomness (reduced space). · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0230

## Remediation

- **PHASE** Architecture and Design Requirements · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use products or modules that conform to FIPS 140-2 [REF-267] to avoid obvious entropy problems. Consult FIPS 140-2 Annex C (Approved Random Number Generators).

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:330:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Small Space of Random Values

## Notes

::TYPE:Maintenance:NOTE:As of CWE 4.5, terminology related to randomness, entropy, and predictability can vary widely. Within the developer and other communities, randomness is used heavily. However, within cryptography, entropy is distinct, typically implied as a measurement. There are no commonly-used definitions, even within standards documents and cryptography papers. Future versions of CWE will attempt to define these terms and, if necessary, distinguish between them in ways that are appropriate for different communities but do not reduce the usability of CWE for mapping, understanding, or other scenarios.::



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
