---
name: cwe-120-buffer-copy-without-checking-size-of-input
description: "CWE-120 — Buffer Copy without Checking Size of Input. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-120 — Buffer Copy without Checking Size of Input

**ID:** CWE-120  ·  **Category:** cwe  ·  **Tags:** cwe, base, buffer, copy, checking, size, input

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product copies an input buffer to an output buffer without verifying that the size of the input buffer is less than the size of the output buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often
- **LANGUAGE CLASS** Assembly · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Classic Buffer Overflow · **DESCRIPTION** This term was frequently used by vulnerability researchers during approximately 1995 to 2005 to differentiate buffer copies without length checks (which had been known about for decades) from other emerging weaknesses that still involved invalid accesses of buffers, as vulnerability researchers began to develop advanced exploitation techniques.
- **TERM** Unbounded Transfer

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives. Automated static analysis generally does not account for environmental considerations when reporting out-of-bounds memory operations. This can make it difficult for users to determine which warnings should be investigated first. For example, an analysis tool might report buffer overflows that originate from command line arguments in a program that is not expected to run with setuid or other special privileges. · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results.
- **METHOD** Manual Analysis · **DESCRIPTION** Manual analysis can be useful for finding this weakness, but it might not ac

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Buffer overflows often can be used to execute arbitrary code, which is usually outside the scope of the product's implicit security policy. This can often be used to subvert any other security service.
- **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **NOTE** Buffer overflows generally lead to crashes. Other attacks leading to lack of availability are possible, including putting the product into an infinite loop.

### Observed examples

- **REFERENCE** CVE-2000-1094 · **DESCRIPTION** buffer overflow using command with long argument · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1094
- **REFERENCE** CVE-1999-0046 · **DESCRIPTION** buffer overflow in local program using long environment variable · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0046
- **REFERENCE** CVE-2002-1337 · **DESCRIPTION** buffer overflow in comment characters, when product increments a counter for a > but does not decrement for < · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1337
- **REFERENCE** CVE-2003-0595 · **DESCRIPTION** By replacing a valid cookie value with an extremely long string of characters, an attacker may overflow the application's buffers. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0595
- **REFERENCE** CVE-2001-0191 · **DESCRIPTION** By replacing a valid cookie value with an extremely long string of charac

## Remediation

- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, many languages that perform their own memory management, such as Java and Perl, are not subject to buffer overflows. Other languages, such as Ada and C#, typically provide overflow protection, but the protection can be disabled by the programmer. Be wary that a language's interface to native code may still be subject to overflows, even if the language itself is theoretically safe.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. Examples include the Safe C String Library (SafeStr) by Messier and Viega [REF-57], and the Strsafe.h library from Microsoft [REF-56]. These libraries provide safer versions of overflow-prone string-handling functions.
- **PHASE** Operation Build and Compilation · **STRATEGY** Environment Hardening · **DESCRIPTION** Use automatic buffer overflow detection mechanisms that are offered by certain compilers or compiler extensions. Examples include: the Microsoft Visual Studio /GS flag, Fedora/Red Hat FORTIFY_SOURCE GCC flag, StackGuard, and ProPolice, which provide various mechanisms including canary-based detection and range/index checking. D3-SFCV (Stack Frame Can

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:787:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:787:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:787:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:123:VIEW ID:1000 NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary

**Related attack patterns (CAPEC):** 10 100 14 24 42 44 45 46 47 67 8 9 92

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unbounded Transfer ('classic overflow')
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Buffer Overflow
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Buffer overflow
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A5 · **ENTRY NAME** Buffer Overflows · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** STR31-C · **ENTRY NAME** Guarantee that storage for strings has suffici

## Notes

::TYPE:Other:NOTE:A buffer overflow condition exists when a product attempts to put more data in a buffer than it can hold, or when it attempts to put data in a memory area outside of the boundaries of a buffer. The simplest type of error, and the most common cause of buffer overflows, is the classic case in which the product copies the buffer without restricting how much data is copied. Other variants exist, but the existence of a classic overflow strongly suggests that the programmer is not considering even the most basic of security protections.::TYPE:Relationship:NOTE:At the code level, stack-based and heap-based overflows do not differ significantly, so there usually is not a need to distinguish them. From the attacker perspective, they can be quite different, since different techniqu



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
