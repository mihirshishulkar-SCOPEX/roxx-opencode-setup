---
name: cwe-415-double-free
description: "CWE-415 — Double Free. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-415 — Double Free

**ID:** CWE-415  ·  **Category:** cwe  ·  **Tags:** cwe, variant, double, free

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product calls free() twice on the same memory address.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Double-free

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

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** When a program calls free() twice with the same argument, the program's memory management data structures may become corrupted, potentially leading to the reading or modification of unexpected memory addresses. This corruption can cause the program to crash or, in some circumstances, cause two later calls to malloc() to return the same pointer. If malloc() returns the same value twice and the program later gives the attacker control over the data that is written into this doubly-allocated memory, the program becomes vulnerable to a buffer overflow attack. Doubly freeing memory may result in a write-what-where condition, allowing an attacker to execute arbitrary code.

### Observed examples

- **REFERENCE** CVE-2006-5051 · **DESCRIPTION** Chain: Signal handler contains too much functionality (CWE-828), introducing a race condition (CWE-362) that leads to a double free (CWE-415). · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-5051
- **REFERENCE** CVE-2004-0642 · **DESCRIPTION** Double free resultant from certain error conditions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0642
- **REFERENCE** CVE-2004-0772 · **DESCRIPTION** Double free resultant from certain error conditions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0772
- **REFERENCE** CVE-2005-1689 · **DESCRIPTION** Double free resultant from certain error conditions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1689
- **REFERENCE** CVE-2003-0545 · **DESCRIPTION** Double free from invalid ASN.1 encoding. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0545
- **REFERENCE** CVE-2003-10

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Choose a language that provides automatic memory management.
- **PHASE** Implementation · **DESCRIPTION** Ensure that each allocation is freed only once. After freeing a chunk, set the pointer to NULL to ensure the pointer cannot be freed again. In complicated error conditions, be sure that clean-up routines respect the state of allocation properly. If the language is object oriented, ensure that object destructors delete each chunk of memory only once.
- **PHASE** Implementation · **DESCRIPTION** Use a static analysis tool to find double free instances.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:825:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:1341:VIEW ID:1000 NATURE:ChildOf:CWE ID:672:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:672:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:672:VIEW ID:1340:ORDINAL:Primary NATURE:ChildOf:CWE ID:666:VIEW ID:1000 NATURE:PeerOf:CWE ID:416:VIEW ID:1000 NATURE:PeerOf:CWE ID:123:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** DFREE - Double-Free Vulnerability
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Double Free
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Doubly freeing memory
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM00-C · **ENTRY NAME** Allocate and free memory in the same module, at the same level of abstraction
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM01-C · **ENTRY NAME** Store a new value in pointers immediately after free()
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM30-C · **ENTRY NAME** Do not acc

## Notes

::TYPE:Relationship:NOTE:This is usually resultant from another weakness, such as an unhandled error or race condition between threads. It could also be primary to weaknesses such as buffer overflows.::TYPE:Theoretical:NOTE:It could be argued that Double Free would be most appropriately located as a child of Use after Free, but Use and Release are considered to be distinct operations within vulnerability theory, therefore this is more accurately Release of a Resource after Expiration or Release, which doesn't exist yet.::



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
