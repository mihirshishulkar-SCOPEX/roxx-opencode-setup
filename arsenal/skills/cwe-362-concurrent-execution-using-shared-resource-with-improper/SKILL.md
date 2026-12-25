---
name: cwe-362-concurrent-execution-using-shared-resource-with-improper
description: "CWE-362 — Concurrent Execution using Shared Resource with Improper Synchronization. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-362 — Concurrent Execution using Shared Resource with Improper Synchronization

**ID:** CWE-362  ·  **Category:** cwe  ·  **Tags:** cwe, class, concurrent, execution, shared, resource, synchronization

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product contains a concurrent code sequence that requires temporary, exclusive access to a shared resource, but a timing window exists in which the shared resource can be modified by another code sequence operating concurrently.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- A race condition occurs within concurrent environments, and it is effectively a property of a code sequence. Depending on the context, a code sequence may be in the form of a function call, a small number of instructions, a series of program invocations, etc.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** Programmers may assume that certain code sequences execute too quickly to be affected by an interfering code sequence; when they are not, this violates atomicity. For example, the single x++ statement may appear atomic at the code layer, but it is actually non-atomic at the instruction layer, since it involves a read (the original value of x), followed by a computation (x+1), followed by a write (save the result to x).

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Race Condition

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** Black box methods may be able to identify evidence of race conditions via methods such as multiple simultaneous connections, which may cause the software to become instable or crash. However, race conditions with very narrow timing windows would not be detectable.
- **METHOD** White Box · **DESCRIPTION** Common idioms are detectable in white box analysis, such as time-of-check-time-of-use (TOCTOU) file operations (CWE-367), or double-checked locking (CWE-609).
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results. Race conditions may be detected with a stress-test by calling the software simultaneously from a large number of threads or processes, and looking for evidence of any unexpected behavior. Insert breakpoints or delays in between relevant code statements to artificially expand the race window so that it 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** When a race condition makes it possible to bypass a resource cleanup routine or trigger multiple initialization routines, it may lead to resource exhaustion.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Instability · **NOTE** When a race condition allows multiple control flows to access a resource simultaneously, it might lead the product(s) into unexpected states, possibly resulting in a crash.
- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Read Application Data · **NOTE** When a race condition is combined with predictable resource names and loose permissions, it may be possible for an attacker to overwrite or access confidential data (CWE-59).
- **SCOPE** Access Control · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **NOTE** This can have security implications when the expected synchronization is in security-critical cod

### Observed examples

- **REFERENCE** CVE-2024-38106 · **DESCRIPTION** OS kernel stores sensitive data in improperly locked memory, allowing local users to gain privileges by winning a race condition · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-38106
- **REFERENCE** CVE-2022-29527 · **DESCRIPTION** Go application for cloud management creates a world-writable sudoers file that allows local attackers to inject sudo rules and escalate privileges to root by winning a race condition. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29527
- **REFERENCE** CVE-2021-1782 · **DESCRIPTION** Chain: improper locking (CWE-667) leads to race condition (CWE-362), as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-1782
- **REFERENCE** CVE-2021-0920 · **DESCRIPTION** Chain: mobile platform race condition (CWE-362) leading to use-after-free (CWE-416), as exploited in the wild

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** In languages that support it, use synchronization primitives. Only wrap these around critical code to minimize the impact on performance.
- **PHASE** Architecture and Design · **DESCRIPTION** Use thread-safe capabilities such as the data access abstraction in Spring.
- **PHASE** Architecture and Design · **DESCRIPTION** Minimize the usage of shared resources in order to remove as much complexity as possible from the control flow and to reduce the likelihood of unexpected conditions occurring. Additionally, this will minimize the amount of synchronization necessary and may even help to reduce the likelihood of a denial of service where an attacker may be able to repeatedly trigger a critical section (CWE-400).
- **PHASE** Implementation · **DESCRIPTION** When using multithreading and operating on shared variables, only use thread-safe functions.
- **PHASE** Implementation · **DESCRIPTION** Use atomic operations on shared variables. Be wary of innocent-looking constructs such as x++. This may appear atomic at the code layer, but it is actually non-atomic at the instruction layer, since it involves a read, followed by a computation, followed by a write.
- **PHASE** Implementation · **DESCRIPTION** Use a mutex if available, but be sure to avoid related weaknesses such as CWE-412.
- **PHASE** Implementation · **DESCRIPTION** Avoid double-checked locking (CWE-609) and other implementation errors that arise when trying to avoid t

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:662:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:416:VIEW ID:1000 NATURE:CanPrecede:CWE ID:476:VIEW ID:1000

**Related attack patterns (CAPEC):** 26 29

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Race Conditions
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** VNA03-J · **ENTRY NAME** Do not assume that a group of calls to independently atomic methods is atomic
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0027 · **ENTRY NAME** Prevent Race Conditions

## Notes

::TYPE:Maintenance:NOTE:The relationship between race conditions and synchronization problems (CWE-662) needs to be further developed. They are not necessarily two perspectives of the same core concept, since synchronization is only one technique for avoiding race conditions, and synchronization can be used for other purposes besides race condition prevention.::TYPE:Research Gap:NOTE:Race conditions in web applications are under-studied and probably under-reported. However, in 2008 there has been growing interest in this area.::TYPE:Research Gap:NOTE:Much of the focus of race condition research has been in Time-of-check Time-of-use (TOCTOU) variants (CWE-367), but many race conditions are related to synchronization problems that do not necessarily require a time-of-check.::TYPE:Research Ga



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
