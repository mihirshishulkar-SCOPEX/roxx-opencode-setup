---
name: cwe-787-out-of-bounds-write
description: "CWE-787 — Out-of-bounds Write. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-787 — Out-of-bounds Write

**ID:** CWE-787  ·  **Category:** cwe  ·  **Tags:** cwe, base, bounds, write

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product writes data past the end, or before the beginning, of the intended buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often
- **LANGUAGE CLASS** Assembly · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Memory Corruption · **DESCRIPTION** Often used to describe the consequences of writing to memory outside the bounds of a buffer, or to memory that is otherwise invalid.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives. Automated static analysis generally does not account for environmental considerations when reporting out-of-bounds memory operations. This can make it difficult for users to determine which warnings should be investigated first. For example, an analysis tool might report buffer overflows that originate from command line arguments in a program that is not expected to run with setuid or other special privileges. · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results.
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtim

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Write operations could cause memory corruption. In some cases, an adversary can modify control data such as return addresses in order to execute unexpected code.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Attempting to access out-of-range, invalid, or unauthorized memory could cause the product to crash.
- **SCOPE** Other · **IMPACT** Unexpected State · **NOTE** Subsequent write operations can produce undefined or unexpected results.

### Observed examples

- **REFERENCE** CVE-2026-7270 · **DESCRIPTION** Chain: calculation expression does not use parentheses to address operator precedence (CWE-783), causing an incorrect calculation (CWE-682) leading to a buffer overflow (CWE-787). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-7270
- **REFERENCE** CVE-2025-27363 · **DESCRIPTION** Font rendering library does not properly handle assigning a signed short value to an unsigned long (CWE-195), leading to an integer wraparound (CWE-190), causing too small of a buffer (CWE-131), leading to an out-of-bounds write (CWE-787). · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-27363
- **REFERENCE** CVE-2023-1017 · **DESCRIPTION** The reference implementation code for a Trusted Platform Module does not implement length checks on data, allowing for an attacker to write 2 bytes past the end of a buffer. · **LINK** https://www.cve.org/CVERecord?id=

## Remediation

- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, many languages that perform their own memory management, such as Java and Perl, are not subject to buffer overflows. Other languages, such as Ada and C#, typically provide overflow protection, but the protection can be disabled by the programmer. Be wary that a language's interface to native code may still be subject to overflows, even if the language itself is theoretically safe.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. Examples include the Safe C String Library (SafeStr) by Messier and Viega [REF-57], and the Strsafe.h library from Microsoft [REF-56]. These libraries provide safer versions of overflow-prone string-handling functions.
- **PHASE** Operation Build and Compilation · **STRATEGY** Environment Hardening · **DESCRIPTION** Use automatic buffer overflow detection mechanisms that are offered by certain compilers or compiler extensions. Examples include: the Microsoft Visual Studio /GS flag, Fedora/Red Hat FORTIFY_SOURCE GCC flag, StackGuard, and ProPolice, which provide various mechanisms including canary-based detection and range/index checking. D3-SFCV (Stack Frame Can

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:119:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 3.5
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SI-1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SI-2
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SVV-1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SVV-3
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 3.5
- **TAXONOMY NAME** PLC Top 20 · **ENTRY ID** 10 · **ENTRY NAME** Assign designated regist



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
