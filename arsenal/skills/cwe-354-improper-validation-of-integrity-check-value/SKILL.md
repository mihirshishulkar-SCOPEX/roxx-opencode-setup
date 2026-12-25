---
name: cwe-354-improper-validation-of-integrity-check-value
description: "CWE-354 — Improper Validation of Integrity Check Value. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-354 — Improper Validation of Integrity Check Value

**ID:** CWE-354  ·  **Category:** cwe  ·  **Tags:** cwe, base, validation, integrity, check, value

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not validate or incorrectly validates the integrity check values or checksums of a message.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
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

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Modify Application Data · **IMPACT** Other · **NOTE** Integrity checks usually use a secret key that helps authenticate the data origin. Skipping integrity checking generally opens up the possibility that new data from an invalid source can be injected.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** Data that is parsed and used may be corrupted.
- **SCOPE** Non-Repudiation · **SCOPE** Other · **IMPACT** Hide Activities · **IMPACT** Other · **NOTE** Without a checksum check, it is impossible to determine if any changes have been made to the data after it was sent.

### Observed examples

- **REFERENCE** CVE-2024-47573 · **DESCRIPTION** network analysis tool does not properly validate an integrity check value, allowing installation of malicious firmware · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-47573

## Remediation

- **PHASE** Implementation · **DESCRIPTION** The protocol specification describes the algorithm used for calculating the checksum. It is then a matter of implementing the calculation and verifying that the calculated checksum and the received checksum match.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:345:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:754:VIEW ID:1000 NATURE:PeerOf:CWE ID:353:VIEW ID:1000

**Related attack patterns (CAPEC):** 145 463 75

**Taxonomy mappings**

- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 3.1
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to check integrity check value
- **TAXONOMY NAME** PLC Top 20 · **ENTRY ID** 5 · **ENTRY NAME** Use cryptographic and / or checksum integrity checks for PLC code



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
