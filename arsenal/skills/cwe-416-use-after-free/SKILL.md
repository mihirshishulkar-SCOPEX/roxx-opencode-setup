---
name: cwe-416-use-after-free
description: "CWE-416 — Use After Free. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-416 — Use After Free

**ID:** CWE-416  ·  **Category:** cwe  ·  **Tags:** cwe, variant, after, free

**Abstraction:** Variant · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product reuses or references memory after it has been freed. At some point afterward, the memory may be allocated again and saved in another pointer, while the original pointer references a location somewhere within the new allocation. Any operations using the original pointer are no longer valid because the memory belongs to the code that operates on the new pointer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Dangling pointer · **DESCRIPTION** a pointer that no longer points to valid memory, often after it has been freed
- **TERM** UAF · **DESCRIPTION** commonly used acronym for Use After Free
- **TERM** Use-After-Free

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

- **SCOPE** Integrity · **IMPACT** Modify Memory · **NOTE** The use of previously freed memory may corrupt valid data, if the memory area in question has been allocated and used properly elsewhere.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** If chunk consolidation occurs after the use of previously freed data, the process may crash when invalid data is used as chunk information.
- **SCOPE** Confidentiality · **IMPACT** Read Memory · **NOTE** Read operations on freed memory can sometimes leak sensitive information instead of causing a crash
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** If malicious data is entered before chunk consolidation can take place, it may be possible to take advantage of a write-what-where primitive to execute arbitrary code. If the newly allocated data happens to hold a class, in C++ for example, various function pointers may be scattered within the heap data. If one of these function pointers is overwritten with an address to valid shellcode, execution of arbitrary code can be achieved.

### Observed examples

- **REFERENCE** CVE-2023-38160 · **DESCRIPTION** TCP/IP code for an OS has a use-after-free that can leak heap memory contents · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-38160
- **REFERENCE** CVE-2023-5447 · **DESCRIPTION** Chain: missing lock check (CWE-414) leads to Use-After-Free (CWE-416) · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-5447
- **REFERENCE** CVE-2022-20141 · **DESCRIPTION** Chain: an operating system kernel has insufficient resource locking (CWE-413) leading to a use after free (CWE-416). · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-20141
- **REFERENCE** CVE-2022-2621 · **DESCRIPTION** Chain: two threads in a web browser use the same resource (CWE-366), but one of those threads can destroy the resource before the other has completed (CWE-416). · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-2621
- **REFERENCE** CVE-2021-0920 · **DESCRIPTION*

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Language Selection · **DESCRIPTION** Choose a language that provides automatic memory management.
- **PHASE** Implementation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** When freeing pointers, be sure to set them to NULL once they are freed. However, the utilization of multiple or complex data structures may lower the usefulness of this strategy. · **EFFECTIVENESS** Defense in Depth

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:825:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:672:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:672:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:672:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:120:VIEW ID:1000 NATURE:CanPrecede:CWE ID:123:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SI-1
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Use After Free
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Using freed memory
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM00-C · **ENTRY NAME** Allocate and free memory in the same module, at the same level of abstraction
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM01-C · **ENTRY NAME** Store a new value in pointers immediately after free()
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM30-C · **ENTRY NAME** Do n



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
