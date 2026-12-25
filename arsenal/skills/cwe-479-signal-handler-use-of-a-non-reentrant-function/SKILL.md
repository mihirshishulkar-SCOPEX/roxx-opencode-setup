---
name: cwe-479-signal-handler-use-of-a-non-reentrant-function
description: "CWE-479 — Signal Handler Use of a Non-reentrant Function. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-479 — Signal Handler Use of a Non-reentrant Function

**ID:** CWE-479  ·  **Category:** cwe  ·  **Tags:** cwe, variant, signal, handler, reentrant, function

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product defines a signal handler that calls a non-reentrant function.

### Extended description

The function call syslog() is an example of this. In order to perform its functionality, it allocates a small amount of memory as scratch space. If syslog() is suspended by a signal call and the signal handler calls syslog(), the memory used by both of these functions enters an undefined, and possibly, exploitable state. Implementations of malloc() and free() manage metadata in global structures in order to track which memory is allocated versus which memory is available, but they are non-reentrant. Simultaneous calls to these functions can cause corruption of the metadata.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Non-reentrant functions are functions that cannot safely be called, interrupted, and then recalled before the first call has finished without resulting in memory corruption.

**Modes of introduction**

- **PHASE** Implementation

**Affected resources**

- System Process

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** It may be possible to execute arbitrary code through the use of a write-what-where condition.
- **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Modify Application Data · **NOTE** Many functions are not reentrant, but some of them can result in the corruption of memory if they are used in a signal handler.
- **SCOPE** Availability · **IMPACT** Unexpected State · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** This can lead to an unexpected system state and unpredictable results with a variety of potential consequences depending on context, including program crash.

### Observed examples

- **REFERENCE** CVE-2005-0893 · **DESCRIPTION** signal handler calls function that ultimately uses malloc() · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0893
- **REFERENCE** CVE-2004-2259 · **DESCRIPTION** SIGCHLD signal to FTP server can cause crash under heavy load while executing non-reentrant functions like malloc/free. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2259

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Require languages or libraries that provide reentrant functionality, or otherwise make it easier to avoid this weakness.
- **PHASE** Architecture and Design · **DESCRIPTION** Design signal handlers to only set flags rather than perform complex functionality.
- **PHASE** Implementation · **DESCRIPTION** Ensure that non-reentrant functions are not found in signal handlers.
- **PHASE** Implementation · **DESCRIPTION** Use sanity checks to reduce the timing window for exploitation of race conditions. This is only a partial solution, since many attacks might fail, but other attacks still might work within the narrower window, even accidentally. · **EFFECTIVENESS** Defense in Depth

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:828:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:663:VIEW ID:1000 NATURE:CanPrecede:CWE ID:123:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Unsafe function call from a signal handler
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** SIG30-C · **ENTRY NAME** Call only asynchronous-safe functions within signal handlers · **MAPPING FIT** Exact
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** SIG34-C · **ENTRY NAME** Do not call signal() from within interruptible signal handlers
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** EXP01-J · **ENTRY NAME** Never dereference null pointers
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID*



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
