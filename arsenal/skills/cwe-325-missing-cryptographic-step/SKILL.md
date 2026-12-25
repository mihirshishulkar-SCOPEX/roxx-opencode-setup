---
name: cwe-325-missing-cryptographic-step
description: "CWE-325 — Missing Cryptographic Step. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-325 — Missing Cryptographic Step

**ID:** CWE-325  ·  **Category:** cwe  ·  **Tags:** cwe, base, cryptographic, step

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not implement a required step in a cryptographic algorithm, resulting in weaker encryption than advertised by the algorithm.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Developers sometimes omit expensive (resource-intensive) steps in order to improve performance, especially in devices with limited memory or slower CPUs. This step may be taken under a mistaken impression that the step is unnecessary for the cryptographic algorithm.
- **PHASE** Requirements · **NOTE** This issue may happen when the requirements for the cryptographic algorithm are not clearly stated.

**Functional areas**

- Cryptography

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism
- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data
- **SCOPE** Accountability · **SCOPE** Non-Repudiation · **IMPACT** Hide Activities

### Observed examples

- **REFERENCE** CVE-2001-1585 · **DESCRIPTION** Missing challenge-response step allows authentication bypass using public key. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1585

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1240:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:573:VIEW ID:1000 NATURE:PeerOf:CWE ID:358:VIEW ID:1000

**Related attack patterns (CAPEC):** 68

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Missing Required Cryptographic Step
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Cryptographic Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A9 · **ENTRY NAME** Insecure Communications · **MAPPING FIT** CWE More Specific

## Notes

::TYPE:Relationship:NOTE:Overlaps incomplete/missing security check.::TYPE:Relationship:NOTE:Can be resultant.::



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
