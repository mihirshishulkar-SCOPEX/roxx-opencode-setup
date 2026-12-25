---
name: cwe-761-free-of-pointer-not-at-start-of-buffer
description: "CWE-761 — Free of Pointer not at Start of Buffer. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-761 — Free of Pointer not at Start of Buffer

**ID:** CWE-761  ·  **Category:** cwe  ·  **Tags:** cwe, variant, free, pointer, start, buffer

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product calls free() on a pointer to a memory resource that was allocated on the heap, but the pointer is not at the start of the buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This weakness often occurs when the memory is allocated explicitly on the heap with one of the malloc() family functions and free() is called, but pointer arithmetic has caused the pointer to be in the interior or end of the buffer.

**Functional areas**

- Memory Management

**Affected resources**

- Memory

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtime error-checking mechanisms related to memory safety errors, such as AddressSanitizer (ASan) for C/C++ [REF-1518] or valgrind [REF-480]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Confidentiality · **IMPACT** Modify Memory · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** This can cause the product to crash, or in some cases, modify critical program variables or execute code.

### Observed examples

- **REFERENCE** CVE-2019-11930 · **DESCRIPTION** function internally calls 'calloc' and returns a pointer at an index... inside the allocated buffer. This led to freeing invalid memory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-11930

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When utilizing pointer arithmetic to traverse a buffer, use a separate variable to track progress through memory and preserve the originally allocated address for later freeing.
- **PHASE** Implementation · **DESCRIPTION** When programming in C++, consider using smart pointers provided by the boost library to help correctly and consistently manage memory.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, glibc in Linux provides protection against free of invalid pointers.
- **PHASE** Architecture and Design · **DESCRIPTION** Use a language that provides abstractions for memory allocation and deallocation.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:763:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:404:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP12 · **ENTRY NAME** Faulty Memory Release

## Notes

::TYPE:Maintenance:NOTE:Currently, CWE-763 is the parent, however it may be desirable to have an intermediate parent which is not function-specific, similar to how CWE-762 is an intermediate parent between CWE-763 and CWE-590.::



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
