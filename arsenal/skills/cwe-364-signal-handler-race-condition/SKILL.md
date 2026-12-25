---
name: cwe-364-signal-handler-race-condition
description: "CWE-364 — Signal Handler Race Condition. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-364 — Signal Handler Race Condition

**ID:** CWE-364  ·  **Category:** cwe  ·  **Tags:** cwe, base, signal, handler, race, condition

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a signal handler that introduces a race condition.

### Extended description

These issues occur when non-reentrant functions, or state-sensitive actions occur in the signal handler, where they may be called at any time. These behaviors can violate assumptions being made by the regular code that is interrupted, or by other signal handlers that may also be invoked. If these functions are called at an inopportune moment - such as while a non-reentrant function is already running - memory corruption could occur that may be exploitable for code execution. Another signal race condition commonly found occurs when free() is called within a signal handler, resulting in a double free and therefore a write-what-where condition. Even if a given pointer is set to NULL after it has been freed, a race condition still exists between the time the memory was freed and the pointer was set to NULL. This is especially problematic if the same signal handler has been set for more than one signal -- since it means that the signal handler itself may be reentered. There are several known behaviors related to signal handlers that have received the label of signal handler race condition: Shared state (e.g. global data or static variables) that are accessible to both a signal handler a

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Sometimes

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Race conditions frequently occur in signal handlers, since signal handlers support asynchronous actions.

**Functional areas**

- Signals
- Interprocess Communication

**Affected resources**

- System Process

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Application Data · **IMPACT** Modify Memory · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Attackers may be able to exploit a signal handler race condition to cause the product state to be corrupted. It may be possible to execute arbitrary code by modifying global variables or data structures at unexpected times, violating the assumptions of code that uses this global data.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** If a signal handler interrupts code that is executing with privileges, it may be possible that the signal handler will also be executed with elevated privileges, possibly making subsequent exploits more severe.

### Observed examples

- **REFERENCE** CVE-1999-0035 · **DESCRIPTION** Signal handler does not disable other signal handlers, allowing it to be interrupted, causing other functionality to access files/etc. with raised privileges · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0035
- **REFERENCE** CVE-2001-0905 · **DESCRIPTION** Attacker can send a signal while another signal handler is already running, leading to crash or execution with root privileges · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0905
- **REFERENCE** CVE-2001-1349 · **DESCRIPTION** unsafe calls to library functions from signal handler · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1349
- **REFERENCE** CVE-2004-0794 · **DESCRIPTION** SIGURG can be used to remotely interrupt signal handler; other variants exist. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0794
- **REFERENCE** CVE-2004-2259 · **DESCRIPTION** SIGCHLD si

## Remediation

- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid.
- **PHASE** Architecture and Design · **DESCRIPTION** Design signal handlers to only set flags, rather than perform complex functionality. These flags can then be checked and acted upon within the main program loop.
- **PHASE** Implementation · **DESCRIPTION** Only use reentrant functions within signal handlers. Also, use validation to ensure that state is consistent while performing asynchronous actions that affect the state of execution.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:362:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:415:VIEW ID:1000 NATURE:CanPrecede:CWE ID:416:VIEW ID:1000 NATURE:CanPrecede:CWE ID:123:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Signal handler race condition
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Signal Handling Race Conditions
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Race condition in signal handler
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP19 · **ENTRY NAME** Missing Lock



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
