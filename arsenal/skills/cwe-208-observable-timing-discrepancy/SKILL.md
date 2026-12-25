---
name: cwe-208-observable-timing-discrepancy
description: "CWE-208 — Observable Timing Discrepancy. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-208 — Observable Timing Discrepancy

**ID:** CWE-208  ·  **Category:** cwe  ·  **Tags:** cwe, base, observable, timing, discrepancy

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Two separate operations in a product require different amounts of time to complete, in a way that is observable to an actor and reveals security-relevant information about the state of the product, such as whether a particular operation was successful or not.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Implementation
- **PHASE** Operation

**Functional areas**

- Cryptography
- Authentication

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Bypass Protection Mechanism · **NOTE** In security-relevant contexts, even small variations in timing can be exploited by attackers to indirectly infer certain details about the product's internal operations. For example, in some cryptographic algorithms, attackers can use timing differences to infer certain properties about a private key, making the key easier to guess. Timing discrepancies effectively form a timing side channel.

### Observed examples

- **REFERENCE** CVE-2019-10071 · **DESCRIPTION** Java-oriented framework compares HMAC signatures using String.equals() instead of a constant-time algorithm, causing timing discrepancies · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-10071
- **REFERENCE** CVE-2019-10482 · **DESCRIPTION** Smartphone OS uses comparison functions that are not in constant time, allowing side channels · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-10482
- **REFERENCE** CVE-2014-0984 · **DESCRIPTION** Password-checking function in router terminates validation of a password entry when it encounters the first incorrect character, which allows remote attackers to obtain passwords via a brute-force attack that relies on timing differences in responses to incorrect password guesses, aka a timing side-channel attack. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-0984
- **REFERENCE** CVE-2003-0078 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:203:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:385:VIEW ID:1000 NATURE:CanPrecede:CWE ID:327:VIEW ID:1000

**Related attack patterns (CAPEC):** 462 541 580

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Timing discrepancy infoleak

## Notes

::TYPE:Relationship:NOTE:Often primary in cryptographic applications and algorithms.::TYPE:Maintenance:NOTE:CWE 4.16 removed a demonstrative example for a hardware module because it was inaccurate and unable to be adapted. The CWE team is developing an alternative.::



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
