---
name: cwe-131-incorrect-calculation-of-buffer-size
description: "CWE-131 — Incorrect Calculation of Buffer Size. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-131 — Incorrect Calculation of Buffer Size

**ID:** CWE-131  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, calculation, buffer, size

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not correctly calculate the size to be used when allocating a buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives. Automated static analysis generally does not account for environmental considerations when reporting potential errors in buffer calculations. This can make it difficult for users to determine which warnings should be investigated first. For example, an analysis tool might report buffer overflows that originate from command line arguments in a program that is not expected to run with setuid or other special privileges. · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results. · **EFFECTIVENESS** Moderate
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Confidentiality · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Read Memory · **IMPACT** Modify Memory · **NOTE** If the incorrect calculation is used in the context of memory allocation, then the software may create a buffer that is smaller or larger than expected. If the allocated buffer is smaller than expected, this could lead to an out-of-bounds read or write (CWE-119), possibly causing a crash, allowing arbitrary code execution, or exposing sensitive data.

### Observed examples

- **REFERENCE** CVE-2025-46687 · **DESCRIPTION** Chain: Javascript engine code does not perform a length check (CWE-1284) leading to integer overflow (CWE-190) causing allocation of smaller buffer than expected (CWE-131) resulting in a heap-based buffer overflow (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-46687
- **REFERENCE** CVE-2025-27363 · **DESCRIPTION** Font rendering library does not properly handle assigning a signed short value to an unsigned long (CWE-195), leading to an integer wraparound (CWE-190), causing too small of a buffer (CWE-131), leading to an out-of-bounds write (CWE-787). · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-27363
- **REFERENCE** CVE-2020-17087 · **DESCRIPTION** Chain: integer truncation (CWE-197) causes small buffer allocation (CWE-131) leading to out-of-bounds write (CWE-787) in kernel pool, as exploited in the wild per CISA KEV

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When allocating a buffer for the purpose of transforming, converting, or encoding an input, allocate enough memory to handle the largest possible encoding. For example, in a routine that converts & characters to &amp; for HTML entity encoding, the output buffer needs to be at least 5 times as large as the input buffer.
- **PHASE** Implementation · **DESCRIPTION** Understand the programming language's underlying representation and how it interacts with numeric calculation (CWE-681). Pay close attention to byte size discrepancies, precision, signed/unsigned distinctions, truncation, conversion and casting between types, not-a-number calculations, and how the language handles numbers that are too large or too small for its underlying representation. [REF-7] Also be careful to account for 32-bit, 64-bit, and other potential differences that may affect the numeric representation.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Perform input validation on any numeric input by ensuring that it is within the expected range. Enforce that the input meets both the minimum and maximum requirements for the expected range.
- **PHASE** Architecture and Design · **DESCRIPTION** For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side, in order to avoid CWE-602. Attackers can bypass the client-side checks by modifying values after the checks have been perf

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:682:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:682:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:682:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:682:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:119:VIEW ID:1000

**Related attack patterns (CAPEC):** 100 47

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Other length calculation error
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT30-C · **ENTRY NAME** Ensure that unsigned integer operations do not wrap · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM35-C · **ENTRY NAME** Allocate sufficient memory for an object · **MAPPING FIT** CWE More Abstract

## Notes

::TYPE:Maintenance:NOTE:This is a broad category. Some examples include: simple math errors, incorrectly updating parallel counters, not accounting for size differences when transforming one input to another format (e.g. URL canonicalization or other transformation that can generate a result that's larger than the original input, i.e. expansion). This level of detail is rarely available in public reports, so it is difficult to find good examples.::TYPE:Maintenance:NOTE:This weakness may be a composite or a chain. It also may contain layering or perspective differences. This issue may be associated with many different types of incorrect calculations (CWE-682), although the integer overflow (CWE-190) is probably the most prevalent. This can be primary to resource consumption problems (CWE-40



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
