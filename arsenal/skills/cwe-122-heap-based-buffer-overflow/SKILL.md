---
name: cwe-122-heap-based-buffer-overflow
description: "CWE-122 — Heap-based Buffer Overflow. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-122 — Heap-based Buffer Overflow

**ID:** CWE-122  ·  **Category:** cwe  ·  **Tags:** cwe, variant, heap, based, buffer, overflow

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product writes past the end of a buffer that was allocated on the heap.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Heap Overflow
- **TERM** Heap Buffer Overflow

## Detection methods

- **METHOD** Fuzzing · **DESCRIPTION** Fuzz testing (fuzzing) is a powerful technique for generating large numbers of diverse inputs - either randomly or algorithmically - and dynamically invoking the code with those inputs. Even with random inputs, it is often capable of generating unexpected results such as crashes, memory corruption, or resource consumption. Fuzzing effectively produces repeatable test cases that clearly indicate bugs, which helps developers to diagnose the issues. · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtime error-checking mechanisms related to memory safety errors, such as AddressSanitizer (ASan) for C/C++ [REF-1518]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **NOTE** Buffer overflows generally lead to crashes. Other attacks leading to lack of availability are possible, including putting the program into an infinite loop.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Bypass Protection Mechanism · **IMPACT** Modify Memory · **NOTE** Buffer overflows often can be used to execute arbitrary code, which is usually outside the scope of a program's implicit security policy. Besides important user data, heap-based overflows can be used to overwrite function pointers that may be living in memory, pointing it to the attacker's code. Even in applications that do not explicitly use function pointers, the run-time will usually leave many in memory. For example, object methods in C++ are generally implemented using function pointers. Even in C programs, there is often a global offset table used by the underlying runtime.
- **SCOPE** Integrity · **SCOPE** Confidentiality · *

### Observed examples

- **REFERENCE** CVE-2025-46687 · **DESCRIPTION** Chain: Javascript engine code does not perform a length check (CWE-1284) leading to integer overflow (CWE-190) causing allocation of smaller buffer than expected (CWE-131) resulting in a heap-based buffer overflow (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-46687
- **REFERENCE** CVE-2021-43537 · **DESCRIPTION** Chain: in a web browser, an unsigned 64-bit integer is forcibly cast to a 32-bit integer (CWE-681) and potentially leading to an integer overflow (CWE-190). If an integer overflow occurs, this can cause heap memory corruption (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-43537
- **REFERENCE** CVE-2007-4268 · **DESCRIPTION** Chain: integer signedness error (CWE-195) passes signed comparison, leading to heap overflow (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4268
- **REFERENCE**

## Remediation

- PHASE
- **DESCRIPTION** Pre-design: Use a language or compiler that performs automatic bounds checking.
- **PHASE** Architecture and Design · **DESCRIPTION** Use an abstraction library to abstract away risky APIs. Not a complete solution.
- **PHASE** Operation Build and Compilation · **STRATEGY** Environment Hardening · **DESCRIPTION** Use automatic buffer overflow detection mechanisms that are offered by certain compilers or compiler extensions. Examples include: the Microsoft Visual Studio /GS flag, Fedora/Red Hat FORTIFY_SOURCE GCC flag, StackGuard, and ProPolice, which provide various mechanisms including canary-based detection and range/index checking. D3-SFCV (Stack Frame Canary Validation) from D3FEND [REF-1334] discusses canary-based detection in detail. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Operation Build and Compilation · **STRATEGY** Environment Hardening · **DESCRIPTION** Run or compile the software using features or extensions that randomly arrange the positions of a program's executable and libraries in memory. Because this makes the addresses unpredictable, it can prevent an attacker from reliably jumping to exploitable code. Examples include Address Space Layout Randomization (ASLR) [REF-58] [REF-60] and Position-Independent Executables (PIE) [REF-64]. Imported modules may be similarly realigned if their default memory addresses conflict with other modules, in a process known as rebasing (for Windows) and prelinking (for Linux) [REF-1332] using r

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:788:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:787:VIEW ID:1000

**Related attack patterns (CAPEC):** 92

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Heap overflow
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP8 · **ENTRY NAME** Faulty Buffer Access
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** STR31-C · **ENTRY NAME** Guarantee that storage for strings has sufficient space for character data and the null terminator · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 3.5
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 3.5
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part

## Notes

::TYPE:Terminology:NOTE:There is significant inconsistency regarding the buffer overflow term, which can have multiple interpretations and uses. Many people mean writing past the end of a buffer. Others mean writing past the end of a buffer, or before the beginning of a buffer. Still others might include read in the term.::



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
