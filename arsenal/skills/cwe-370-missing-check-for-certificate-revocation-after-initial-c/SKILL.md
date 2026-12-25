---
name: cwe-370-missing-check-for-certificate-revocation-after-initial-c
description: "CWE-370 — Missing Check for Certificate Revocation after Initial Check. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-370 — Missing Check for Certificate Revocation after Initial Check

**ID:** CWE-370  ·  **Category:** cwe  ·  **Tags:** cwe, variant, check, certificate, revocation, after, initial

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not check the revocation status of a certificate after its initial revocation check, which can cause the product to perform privileged actions even after the certificate is revoked at a later time.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** If the revocation status of a certificate is not checked before each action that requires privileges, the system may be subject to a race condition. Trust may be assigned to an entity who is not who it claims to be. If a certificate is revoked after the initial check, all subsequent actions taken with the owner of the revoked certificate will lose all benefits guaranteed by the certificate. In fact, it is almost certain that the use of a revoked certificate indicates malicious activity.
- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** Data from an untrusted (and possibly malicious) source may be integrated.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Data may be disclosed to an entity impersonating a trusted entity, resulting in information disclosure.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that certificates are checked for revoked status before each use of a protected resource. If the certificate is checked before each access of a protected resource, the delay subject to a possible race condition becomes almost negligible and significantly reduces the risk associated with this issue.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:299:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:296:VIEW ID:1000 NATURE:PeerOf:CWE ID:297:VIEW ID:1000 NATURE:PeerOf:CWE ID:298:VIEW ID:1000

**Related attack patterns (CAPEC):** 26 29

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Race condition in checking for certificate revocation
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP20 · **ENTRY NAME** Race Condition Window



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
