---
name: cwe-1240-use-of-a-cryptographic-primitive-with-a-risky-implement
description: "CWE-1240 — Use of a Cryptographic Primitive with a Risky Implementation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1240 — Use of a Cryptographic Primitive with a Risky Implementation

**ID:** CWE-1240  ·  **Category:** cwe  ·  **Tags:** cwe, base, cryptographic, primitive, risky, implementation

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

To fulfill the need for a cryptographic primitive, the product implements a cryptographic algorithm using a non-standard, unproven, or disallowed/non-compliant cryptographic implementation.

### Extended description

Cryptographic protocols and systems depend on cryptographic primitives (and associated algorithms) as their basic building blocks. Some common examples of primitives are digital signatures, one-way hash functions, ciphers, and public key cryptography; however, the notion of primitive can vary depending on point of view. See Terminology Notes for further explanation of some concepts. Cryptographic primitives are defined to accomplish one very specific task in a precisely defined and mathematically reliable fashion. For example, suppose that for a specific cryptographic primitive (such as an encryption routine), the consensus is that the primitive can only be broken after trying out N different inputs (where the larger the value of N, the stronger the cryptography). For an encryption scheme like AES-256, one would expect N to be so large as to be infeasible to execute in a reasonable amount of time. If a vulnerability is ever found that shows that one can break a cryptographic primitive in significantly less than the expected number of attempts, then that primitive is considered weakened (or sometimes in extreme cases, colloquially it is broken). As a result, anything using this cryp

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This weakness is primarily introduced during the architecture and design phase as risky primitives are included.
- **PHASE** Implementation · **NOTE** Even in cases where the Architectural phase properly specifies a cryptographically secure design, the design may be changed during implementation due to unforeseen constraints.

## Detection methods

- **METHOD** Architecture or Design Review · **DESCRIPTION** Review requirements, documentation, and product design to ensure that primitives are consistent with the strongest-available recommendations from trusted parties. If the product appears to be using custom or proprietary implementations that have not had sufficient public review and approval, then this is a significant concern. · **EFFECTIVENESS** High
- **METHOD** Manual Analysis · **DESCRIPTION** Analyze the product to ensure that implementations for each primitive do not contain any known vulnerabilities and are not using any known-weak algorithms, including MD4, MD5, SHA1, DES, etc. · **EFFECTIVENESS** Moderate
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** For hardware, during the implementation (pre-Silicon / post-Silicon) phase, dynamic tests should be done to ensure that outputs from cryptographic routines are indeed working properly, such as test vectors provided by NIST [REF-1236]. · **EFFECTIVENESS** Moderate
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** It needs to be determined if the output of a cryptographic primitive is lacking entropy

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **LIKELIHOOD** High · **NOTE** Incorrect usage of crypto primitives could render the supposedly encrypted data as unencrypted plaintext in the worst case.

### Observed examples

- **REFERENCE** CVE-2020-4778 · **DESCRIPTION** software uses MD5, which is less safe than the default SHA-256 used by related products · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-4778
- **REFERENCE** CVE-2005-2946 · **DESCRIPTION** Default configuration of product uses MD5 instead of stronger algorithms that are available, simplifying forgery of certificates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2946
- **REFERENCE** CVE-2019-3907 · **DESCRIPTION** identity card uses MD5 hash of a salt and password · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-3907
- **REFERENCE** CVE-2021-34687 · **DESCRIPTION** personal key is transmitted over the network using a substitution cipher · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-34687
- **REFERENCE** CVE-2020-14254 · **DESCRIPTION** product does not disable TLS-RSA cipher suites, allowing decryption of traffic if T

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Require compliance with the strongest-available recommendations from trusted parties, and require that compliance must be kept up-to-date, since recommendations evolve over time. For example, US government systems require FIPS 140-3 certification, which supersedes FIPS 140-2 [REF-1192] [REF-267]. · **EFFECTIVENESS** High
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that the architecture/design uses the strongest-available primitives and algorithms from trusted parties. For example, US government systems require FIPS 140-3 certification, which supersedes FIPS 140-2 [REF-1192] [REF-267]. · **EFFECTIVENESS** High
- **PHASE** Architecture and Design · **DESCRIPTION** Do not develop custom or private cryptographic algorithms. They will likely be exposed to attacks that are well-understood by cryptographers. As with all cryptographic mechanisms, the source code should be available for analysis. If the algorithm may be compromised when attackers find out how it works, then it is especially weak. · **EFFECTIVENESS** Discouraged Common Practice
- **PHASE** Architecture and Design · **DESCRIPTION** Try not to use cryptographic algorithms in novel ways or with new modes of operation even when you know it is secure. For example, using SHA-2 chaining to create a 1-time pad for encryption might sound like a good idea, but one should not do this. · **EFFECTIVENESS** Discouraged Common Practice
- **PHASE** Architecture and Design · *

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:327:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 97

## Notes

::TYPE:Terminology:NOTE:Terminology for cryptography varies widely, from informal and colloquial to mathematically-defined, with different precision and formalism depending on whether the stakeholder is a developer, cryptologist, etc. Yet there is a need for CWE to be self-consistent while remaining understandable and acceptable to multiple audiences. As of CWE 4.6, CWE terminology around primitives and algorithms is emerging as shown by the following example, subject to future consultation and agreement within the CWE and cryptography communities. Suppose one wishes to send encrypted data using a CLI tool such as OpenSSL. One might choose to use AES with a 256-bit key and require tamper protection (GCM mode, for instance). For compatibility's sake, one might also choose the ciphertext to 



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
