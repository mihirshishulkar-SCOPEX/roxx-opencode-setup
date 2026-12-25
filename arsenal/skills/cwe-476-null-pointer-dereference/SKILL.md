---
name: cwe-476-null-pointer-dereference
description: "CWE-476 — NULL Pointer Dereference. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-476 — NULL Pointer Dereference

**ID:** CWE-476  ·  **Category:** cwe  ·  **Tags:** cwe, base, null, pointer, dereference

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product dereferences a pointer that it expects to be valid but is NULL.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** NPD · **DESCRIPTION** Common abbreviation for Null Pointer Dereference
- **TERM** null deref · **DESCRIPTION** Common abbreviation for Null Pointer Dereference
- **TERM** NPE · **DESCRIPTION** Common abbreviation for Null Pointer Exception
- **TERM** nil pointer dereference · **DESCRIPTION** used for access of nil in Go programs

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Dynamic Analysis · **DESCRIPTION** Identify error conditions that are not likely to occur during normal usage and trigger them. For example, run the program under low memory conditions, run with insufficient privileges or permissions, interrupt a transaction before it is completed, or disable connectivity to basic network services such as DNS. Monitor the software for any unexpected behavior. If you trigger an unhandled exception or similar error that was discovered and handled by the application's environment, it may still indicate unexpected conditions that were not handled by the application itself.
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** NULL pointer dereferences usually result in the failure of the process unless exception handling (on some platforms) is available and implemented. Even when exception handling is being used, it can still be very difficult to return the software to a safe state of operation.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Read Memory · **IMPACT** Modify Memory · **NOTE** In rare circumstances, when NULL is equivalent to the 0x0 memory address and privileged code can access it, then writing or reading memory is possible, which may lead to code execution.

### Observed examples

- **REFERENCE** CVE-2024-41130 · **DESCRIPTION** C++ library for LLM inference has NULL pointer dereference if a read operation fails · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-41130
- **REFERENCE** CVE-2005-3274 · **DESCRIPTION** race condition causes a table to be corrupted if a timer activates while it is being modified, leading to resultant NULL dereference; also involves locking. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3274
- **REFERENCE** CVE-2002-1912 · **DESCRIPTION** large number of packets leads to NULL dereference · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1912
- **REFERENCE** CVE-2005-0772 · **DESCRIPTION** packet with invalid error status value triggers NULL dereference · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0772
- **REFERENCE** CVE-2009-4895 · **DESCRIPTION** Chain: race condition for an argument value, possibly resulting in NU

## Remediation

- **PHASE** Implementation · **DESCRIPTION** For any pointers that could have been modified or provided from a function that can return NULL, check the pointer for NULL before use. When working with a multithreaded or otherwise asynchronous environment, ensure that proper locking APIs are used to lock before the check, and unlock when it has finished [REF-1484].
- **PHASE** Requirements · **DESCRIPTION** Select a programming language that is not susceptible to these issues.
- **PHASE** Implementation · **DESCRIPTION** Check the results of all functions that return a value and verify that the value is non-null before acting upon it. · **EFFECTIVENESS** Moderate
- **PHASE** Architecture and Design · **DESCRIPTION** Identify all variables and data stores that receive information from external sources, and apply input validation to make sure that they are only initialized to expected values.
- **PHASE** Implementation · **DESCRIPTION** Explicitly initialize all variables and other data stores, either during declaration or just before the first usage.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:710:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:754:VIEW ID:1000 NATURE:ChildOf:CWE ID:754:VIEW ID:1003:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Null Dereference
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Null-pointer dereference
- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Null Dereference (Null Pointer Dereference)
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP34-C · **ENTRY NAME** Do not dereference null pointers · **MAPPING FIT** Exact
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP7 · **ENTRY NAME** Faulty Pointer Use
- 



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
