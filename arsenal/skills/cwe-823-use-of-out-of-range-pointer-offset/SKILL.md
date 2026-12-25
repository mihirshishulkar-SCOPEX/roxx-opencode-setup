---
name: cwe-823-use-of-out-of-range-pointer-offset
description: "CWE-823 — Use of Out-of-range Pointer Offset. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-823 — Use of Out-of-range Pointer Offset

**ID:** CWE-823  ·  **Category:** cwe  ·  **Tags:** cwe, base, range, pointer, offset

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product performs pointer arithmetic on a valid pointer, but it uses an offset that can point outside of the intended range of valid memory locations for the resulting pointer.

### Extended description

The offset might be out-of-range if it comes from an untrusted source, is the result of an incorrect calculation, or occurs because of another error. If an attacker can control or influence the offset so that it points outside of the intended boundaries of the structure, then the attacker may be able to read or write to memory locations that are used elsewhere in the product. As a result, the attack might change the state of the product as accessed through program variables, cause a crash or instable behavior, and possibly lead to code execution.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Background**

- While a pointer can contain a reference to any arbitrary memory location, a program typically only intends to use the pointer to access limited portions of memory, such as contiguous memory used to access an individual array. Programs may use offsets in order to access fields or sub-elements stored within structured data.

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Untrusted pointer offset · **DESCRIPTION** This term is narrower than the concept of out-of-range offset, since the offset might be the result of a calculation or other error that does not depend on any externally-supplied values.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtime error-checking mechanisms related to memory safety errors, such as AddressSanitizer (ASan) for C/C++ [REF-1518]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **NOTE** If the untrusted pointer is used in a read operation, an attacker might be able to read sensitive portions of memory.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** If the untrusted pointer references a memory location that is not accessible to the program, or points to a location that is malformed or larger than expected by a read or write operation, the application may terminate unexpectedly.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Modify Memory · **NOTE** If the untrusted pointer is used in a function call, or points to unexpected data in a write operation, then code execution may be possible.

### Observed examples

- **REFERENCE** CVE-2010-2160 · **DESCRIPTION** Invalid offset in undocumented opcode leads to memory corruption. · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-2160
- **REFERENCE** CVE-2010-1281 · **DESCRIPTION** Multimedia player uses untrusted value from a file when using file-pointer calculations. · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-1281
- **REFERENCE** CVE-2009-3129 · **DESCRIPTION** Spreadsheet program processes a record with an invalid size field, which is later used as an offset. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3129
- **REFERENCE** CVE-2009-2694 · **DESCRIPTION** Instant messaging library does not validate an offset value specified in a packet. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2694
- **REFERENCE** CVE-2009-2687 · **DESCRIPTION** Language interpreter does not properly handle invalid offsets in JPEG image, leading to o

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:119:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:125:VIEW ID:1000 NATURE:CanPrecede:CWE ID:787:VIEW ID:1000

**Related attack patterns (CAPEC):** 129

## Notes

::TYPE:Maintenance:NOTE:There are close relationships between incorrect pointer dereferences and other weaknesses related to buffer operations. There may not be sufficient community agreement regarding these relationships. Further study is needed to determine when these relationships are chains, composites, perspective/layering, or other types of relationships. As of September 2010, most of the relationships are being captured as chains.::TYPE:Terminology:NOTE:Many weaknesses related to pointer dereferences fall under the general term of memory corruption or memory safety. As of September 2010, there is no commonly-used terminology that covers the lower-level variants.::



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
