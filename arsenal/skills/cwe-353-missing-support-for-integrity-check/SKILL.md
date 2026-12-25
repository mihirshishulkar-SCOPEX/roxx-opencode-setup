---
name: cwe-353-missing-support-for-integrity-check
description: "CWE-353 — Missing Support for Integrity Check. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-353 — Missing Support for Integrity Check

**ID:** CWE-353  ·  **Category:** cwe  ·  **Tags:** cwe, base, support, integrity, check

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a transmission protocol that does not include a mechanism for verifying the integrity of the data during transmission, such as a checksum.

### Extended description

The end-to-end philosophy of checks states that integrity checks should be performed at the lowest level that they can be completely implemented. Excluding further sanity checks and input validation performed by applications, the protocol's checksum is the most important level of checksum, since it can be performed more completely than at any previous level and takes into account entire messages, as opposed to single packets.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Non-Repudiation · **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **IMPACT** Hide Activities · **NOTE** If integrity check values or checksums are omitted from a protocol, there is no way of determining if data has been corrupted in transmission, i.e., it is impossible to determine if any changes have been made to the data after it was sent. The lack of checksum functionality in a protocol removes the first application-level check of data that can be used. Data that is parsed and used may be corrupted.

### Observed examples

- **REFERENCE** CVE-2025-32890 · **DESCRIPTION** Mesh device uses a cryptographic algorithm without integrity checking, allowing modification of messages · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-32890

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Add an appropriately sized checksum to the protocol, ensuring that data received may be simply validated before it is parsed and used.
- **PHASE** Implementation · **DESCRIPTION** Ensure that the checksums present in the protocol design are properly implemented and added to each message before it is sent.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:354:VIEW ID:1000

**Related attack patterns (CAPEC):** 13 14 389 39 665 74 75

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to add integrity check value
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 2-4 · **ENTRY NAME** Req SP.03.03 RE(1)
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 2-4 · **ENTRY NAME** Req SP.04.02 RE(1)
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 2-4 · **ENTRY NAME** Req SP.11.06 RE(2)
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 3.1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SD-1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY 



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
