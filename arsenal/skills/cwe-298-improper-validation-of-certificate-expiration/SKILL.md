---
name: cwe-298-improper-validation-of-certificate-expiration
description: "CWE-298 — Improper Validation of Certificate Expiration. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-298 — Improper Validation of Certificate Expiration

**ID:** CWE-298  ·  **Category:** cwe  ·  **Tags:** cwe, variant, validation, certificate, expiration

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

A certificate expiration is not validated or is incorrectly validated.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** When the software uses certificate pinning, the developer might not properly validate all relevant components of the certificate before pinning the certificate. This can make it difficult or expensive to test after the pinning is complete.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** The data read from the system vouched for by the expired certificate may be flawed due to malicious spoofing.
- **SCOPE** Authentication · **SCOPE** Other · **IMPACT** Other · **NOTE** Trust may be assigned to certificates that have been abandoned due to age.

### Observed examples

- **REFERENCE** CVE-2025-4384 · **DESCRIPTION** product does not verify that a certificate has expired · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-4384
- **REFERENCE** CVE-2007-3564 · **DESCRIPTION** web library product does not verify that a certificate has expired · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-3564
- **REFERENCE** CVE-2007-6746 · **DESCRIPTION** IRC product does not check the expiration date of the X.509 certificate · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-6746

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Check for expired certificates and provide the user with adequate information about the nature of the problem and how to proceed.
- **PHASE** Implementation · **DESCRIPTION** If certificate pinning is being used, ensure that all relevant properties of the certificate are fully validated before the certificate is pinned, including the expiration.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:295:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:672:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to validate certificate expiration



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
