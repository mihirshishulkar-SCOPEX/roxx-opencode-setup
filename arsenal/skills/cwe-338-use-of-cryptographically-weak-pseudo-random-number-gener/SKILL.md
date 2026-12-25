---
name: cwe-338-use-of-cryptographically-weak-pseudo-random-number-gener
description: "CWE-338 — Use of Cryptographically Weak Pseudo-Random Number Generator (PRNG). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-338 — Use of Cryptographically Weak Pseudo-Random Number Generator (PRNG)

**ID:** CWE-338  ·  **Category:** cwe  ·  **Tags:** cwe, base, cryptographically, weak, pseudo, random, number, generator

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a Pseudo-Random Number Generator (PRNG) in a security context, but the PRNG's algorithm is not cryptographically strong.

### Extended description

When a non-cryptographic PRNG is used in a cryptographic context, it can expose the cryptography to certain types of attacks. Often a pseudo-random number generator (PRNG) is not designed for cryptography. Sometimes a mediocre source of randomness is sufficient or preferable for algorithms that use random numbers. Weak generators generally take less processing power and/or do not use the precious, finite, entropy sources on a system. While such PRNGs might have very useful features, these same features could be used to break the cryptography.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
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

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** If a PRNG is used for authentication and authorization, such as a session ID or a seed for generating a cryptographic key, then an attacker may be able to easily guess the ID or cryptographic key and gain access to restricted functionality.

### Observed examples

- **REFERENCE** CVE-2021-3692 · **DESCRIPTION** PHP framework uses mt_rand() function (Marsenne Twister) when generating tokens · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-3692
- **REFERENCE** CVE-2009-3278 · **DESCRIPTION** Crypto product uses rand() library function to generate a recovery key, making it easier to conduct brute force attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3278
- **REFERENCE** CVE-2009-3238 · **DESCRIPTION** Random number generator can repeatedly generate the same value. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3238
- **REFERENCE** CVE-2009-2367 · **DESCRIPTION** Web application generates predictable session IDs, allowing session hijacking. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2367
- **REFERENCE** CVE-2008-0166 · **DESCRIPTION** SSL library uses a weak random number generator that only generates 65,536 unique ke

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use functions or hardware which use a hardware-based random number generation for all crypto. This is the recommended solution. Use CyptGenRandom on Windows, or hw_rand() on Linux.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:330:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:330:VIEW ID:1003:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Non-cryptographic PRNG
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MSC30-C · **ENTRY NAME** Do not use the rand() function for generating pseudorandom numbers · **MAPPING FIT** CWE More Abstract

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
