---
name: cwe-403-exposure-of-file-descriptor-to-unintended-control-sphere
description: "CWE-403 — Exposure of File Descriptor to Unintended Control Sphere. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-403 — Exposure of File Descriptor to Unintended Control Sphere

**ID:** CWE-403  ·  **Category:** cwe  ·  **Tags:** cwe, base, exposure, file, descriptor, unintended, control, sphere

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A process does not close sensitive file descriptors before invoking a child process, which allows the child to perform unauthorized I/O operations using those descriptors.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Unix · **OPERATING SYSTEM PREVALENCE** Undetermined

**Background**

- When a new process is forked or executed, the child process inherits any open file descriptors and can perform operations on those descriptors.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** When the child process has fewer privileges than the parent process, this might introduce a vulnerability if the child process can access the file descriptor but does not have the privileges to access the associated file.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Functional areas**

- Program Invocation

**Affected resources**

- System Process
- File or Directory

**Alternate terms**

- **TERM** File descriptor leak · **DESCRIPTION** While this issue is frequently called a file descriptor leak, the leak term is often used in two different ways - exposure of a resource, or consumption of a resource. Use of this term could cause confusion.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2003-0740 · **DESCRIPTION** Server leaks a privileged file descriptor, allowing the server to be hijacked. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0740
- **REFERENCE** CVE-2004-1033 · **DESCRIPTION** File descriptor leak allows read of restricted files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1033
- **REFERENCE** CVE-2000-0094 · **DESCRIPTION** Access to restricted resource using modified file descriptor for stderr. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0094
- **REFERENCE** CVE-2002-0638 · **DESCRIPTION** Open file descriptor used as alternate channel in complex race condition. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0638
- **REFERENCE** CVE-2003-0489 · **DESCRIPTION** Program does not fully drop privileges after creating a file descriptor, which allows access to the descriptor via a separate vulnerability. · **LIN

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:402:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** UNIX file descriptor leak
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO42-C · **ENTRY NAME** Ensure files are properly closed when they are no longer needed
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data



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
