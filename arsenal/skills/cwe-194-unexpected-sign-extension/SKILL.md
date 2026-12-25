---
name: cwe-194-unexpected-sign-extension
description: "CWE-194 — Unexpected Sign Extension. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-194 — Unexpected Sign Extension

**ID:** CWE-194  ·  **Category:** cwe  ·  **Tags:** cwe, variant, unexpected, sign, extension

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product performs an operation on a number that causes it to be sign extended when it is transformed into a larger data type.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Other · **IMPACT** Read Memory · **IMPACT** Modify Memory · **IMPACT** Other · **NOTE** When an unexpected sign extension occurs in code that operates directly on memory buffers, such as a size value or a memory index, then it could cause the program to write or read outside the boundaries of the intended buffer. If the numeric value is associated with an application-level resource, such as a quantity or price for a product in an e-commerce site, then the sign extension could produce a value that is much higher (or lower) than the application's allowable range. When the original number is negative, this can produce unexpected values that lead to resultant weaknesses.

### Observed examples

- **REFERENCE** CVE-2018-10887 · **DESCRIPTION** Chain: unexpected sign extension (CWE-194) leads to integer overflow (CWE-190), causing an out-of-bounds read (CWE-125) · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-10887
- **REFERENCE** CVE-1999-0234 · **DESCRIPTION** Sign extension error produces -1 value that is treated as a command separator, enabling OS command injection. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0234
- **REFERENCE** CVE-2003-0161 · **DESCRIPTION** Product uses char type for input character. When char is implemented as a signed type, ASCII value 0xFF (255), a sign extension produces a -1 value that is treated as a program-specific separator value, effectively disabling a length check and leading to a buffer overflow. This is also a multiple interpretation error. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0161
- **REFERENCE** CVE-2007-4988 

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Avoid using signed variables if you don't need to represent negative values. When negative values are needed, perform validation after you save those values to larger data types, or before passing them to functions that are expecting unsigned values.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:681:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:681:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:681:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Sign extension error
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP1 · **ENTRY NAME** Glitch in computation
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT31-C · **ENTRY NAME** Ensure that integer conversions do not result in lost or misinterpreted data · **MAPPING FIT** CWE More Specific

## Notes

::TYPE:Relationship:NOTE:Sign extension errors can lead to buffer overflows and other memory-based problems. They are also likely to be factors in other weaknesses that are not based on memory operations, but rely on numeric calculation.::TYPE:Maintenance:NOTE:This entry is closely associated with signed-to-unsigned conversion errors (CWE-195) and other numeric errors. These relationships need to be more closely examined within CWE.::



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
