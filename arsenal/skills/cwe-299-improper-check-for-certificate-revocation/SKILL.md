---
name: cwe-299-improper-check-for-certificate-revocation
description: "CWE-299 — Improper Check for Certificate Revocation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-299 — Improper Check for Certificate Revocation

**ID:** CWE-299  ·  **Category:** cwe  ·  **Tags:** cwe, base, check, certificate, revocation

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not check or incorrectly checks the revocation status of a certificate.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** When the product uses certificate pinning, the developer might not properly validate all relevant components of the certificate before pinning the certificate. This can make it difficult or expensive to test after the pinning is complete.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Trust may be assigned to an untrusted entity who somehow obtained the certificate, i.e., the entity is not who it claims to be.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** Data from an untrusted (and possibly malicious) source may be integrated.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Data may be disclosed to an untrusted entity that obtained access to the certificate, thereby impersonating a trusted entity, resulting in information disclosure.

### Observed examples

- **REFERENCE** CVE-2011-2014 · **DESCRIPTION** LDAP-over-SSL implementation does not check Certificate Revocation List (CRL), allowing spoofing using a revoked certificate. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-2014
- **REFERENCE** CVE-2011-0199 · **DESCRIPTION** Operating system does not check Certificate Revocation List (CRL) in some cases, allowing spoofing using a revoked certificate. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-0199
- **REFERENCE** CVE-2010-5185 · **DESCRIPTION** Antivirus product does not check whether certificates from signed executables have been revoked. · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-5185
- **REFERENCE** CVE-2009-3046 · **DESCRIPTION** Web browser does not check if any intermediate certificates are revoked. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3046
- **REFERENCE** CVE-2009-0161 · **DESCRIPTION** Chai

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that certificates are checked for revoked status.
- **PHASE** Implementation · **DESCRIPTION** If certificate pinning is being used, ensure that all relevant properties of the certificate are fully validated before the certificate is pinned, including the revoked status.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:295:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:404:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to check for certificate revocation

## Notes

::TYPE:Other:NOTE:An improper check for certificate revocation is a far more serious flaw than related certificate failures. This is because the use of any revoked certificate is almost certainly malicious. The most common reason for certificate revocation is compromise of the system in question, with the result that no legitimate servers will be using a revoked certificate, unless they are sorely out of sync.::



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
