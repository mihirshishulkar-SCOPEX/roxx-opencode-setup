---
name: cwe-590-free-of-memory-not-on-the-heap
description: "CWE-590 — Free of Memory not on the Heap. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-590 — Free of Memory not on the Heap

**ID:** CWE-590  ·  **Category:** cwe  ·  **Tags:** cwe, variant, free, memory, heap

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product calls free() on a pointer to memory that was not allocated using associated heap allocation functions such as malloc(), calloc(), or realloc().

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

## Detection methods

- **METHOD** Fuzzing · **DESCRIPTION** Fuzz testing (fuzzing) is a powerful technique for generating large numbers of diverse inputs - either randomly or algorithmically - and dynamically invoking the code with those inputs. Even with random inputs, it is often capable of generating unexpected results such as crashes, memory corruption, or resource consumption. Fuzzing effectively produces repeatable test cases that clearly indicate bugs, which helps developers to diagnose the issues. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation t

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Modify Memory · **NOTE** When free() is called on an invalid pointer, the program's memory management data structures may become corrupted. This corruption can cause the program to crash or, in some circumstances, an attacker may be able to cause free() to operate on controllable memory locations to modify critical program variables or execute code. There is the potential for arbitrary code execution with privileges of the vulnerable program via a write, what where primitive. If pointers to memory that hold user information are freed, a malicious user may be able to write 4 bytes anywhere in memory.

### Observed examples

- **REFERENCE** CVE-2023-22291 · **DESCRIPTION** parser for a word processor attempts to free a stack pointer when intending to expand memory to hold a larger buffer · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-22291

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Only free pointers that you have called malloc on previously. This is the recommended solution. Keep track of which pointers point at the beginning of valid chunks and free them only once.
- **PHASE** Implementation · **DESCRIPTION** Before freeing a pointer, the programmer should make sure that the pointer was previously allocated on the heap and that the memory belongs to the programmer. Freeing an unallocated pointer will cause undefined behavior in the program.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, glibc in Linux provides protection against free of invalid pointers.
- **PHASE** Architecture and Design · **DESCRIPTION** Use a language that provides abstractions for memory allocation and deallocation.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:762:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:123:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM34-C · **ENTRY NAME** Only free memory allocated dynamically · **MAPPING FIT** Exact
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** WIN30-C · **ENTRY NAME** Properly pair allocation and deallocation functions · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP12 · **ENTRY NAME** Faulty Memory Release

## Notes

::TYPE:Other:NOTE:In C++, if the new operator was used to allocate the memory, it may be allocated with the malloc(), calloc() or realloc() family of functions in the implementation. Someone aware of this behavior might choose to map this problem to CWE-590 or to its parent, CWE-762, depending on their perspective.::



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
