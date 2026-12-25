---
name: cwe-346-origin-validation-error
description: "CWE-346 — Origin Validation Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-346 — Origin Validation Error

**ID:** CWE-346  ·  **Category:** cwe  ·  **Tags:** cwe, class, origin, validation, error

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly verify that the source of data or communication is valid.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Varies by Context · **NOTE** An attacker can access any functionality that is inadvertently accessible to the source.

### Observed examples

- **REFERENCE** CVE-2000-1218 · **DESCRIPTION** DNS server can accept DNS updates from hosts that it did not query, leading to cache poisoning · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1218
- **REFERENCE** CVE-2018-6074 · **DESCRIPTION** Browser does not set Mark-of-the-Web (MotW) for a downloaded .EXE file if the name is close to the maximum path length, preventing recording of a zone identifier in the filename · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-6074
- **REFERENCE** CVE-2025-0411 · **DESCRIPTION** Zip file extraction program does not propagate Mark-of-the-Web (MotW) metadata to files that are extracted from an Internet-downloaded Zip file · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-0411
- **REFERENCE** CVE-2025-46652 · **DESCRIPTION** Zip file extraction program does not propagate Mark-of-the-Web (MotW) metadata to files that are extracted from an I

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:345:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:284:VIEW ID:1000

**Related attack patterns (CAPEC):** 111 141 142 160 21 384 385 386 387 388 510 59 60 75 76 89

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Origin Validation Error
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 2.12 RE(1)
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SD-1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SR-2
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SVV-1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 2.12 RE(1)
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 3.1 RE(1)

## Notes

::TYPE:Maintenance:NOTE:This entry has some significant overlap with other CWE entries and may need some clarification. See terminology notes.::TYPE:Terminology:NOTE:The Origin Validation Error term was originally used in a 1995 thesis [REF-324]. Although not formally defined, an issue is considered to be an origin validation error if either (1) an object [accepts] input from an unauthorized subject, or (2) the system [fails] to properly or completely authenticate a subject. A later section says that an origin validation error can occur when the system (1) does not properly authenticate a user or process or (2) does not properly authenticate the shared data or libraries. The only example provided in the thesis (covered by OSVDB:57615) involves a setuid program running command-line argument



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
