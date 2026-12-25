---
name: cwe-1420-exposure-of-sensitive-information-during-transient-exec
description: "CWE-1420 — Exposure of Sensitive Information during Transient Execution. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1420 — Exposure of Sensitive Information during Transient Execution

**ID:** CWE-1420  ·  **Category:** cwe  ·  **Tags:** cwe, base, exposure, sensitive, information, during, transient, execution

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

A processor event or prediction may allow incorrect operations (or correct operations with incorrect data) to execute transiently, potentially exposing data over a covert channel.

### Extended description

When operations execute but do not commit to the processor's architectural state, this is commonly referred to as transient execution. This behavior can occur when the processor mis-predicts an outcome (such as a branch target), or when a processor event (such as an exception or microcode assist, etc.) is handled after younger operations have already executed. Operations that execute transiently may exhibit observable discrepancies (CWE-203) in covert channels [REF-1400] such as data caches. Observable discrepancies of this kind can be detected and analyzed using timing or power analysis techniques, which may allow an attacker to infer information about the operations that executed transiently. For example, the attacker may be able to infer confidential data that was accessed or used by those operations. Transient execution weaknesses may be exploited using one of two methods. In the first method, the attacker generates a code sequence that exposes data through a covert channel when it is executed transiently (the attacker must also be able to trigger transient execution). Some transient execution weaknesses can only expose data that is accessible within the attacker's processor co

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This weakness can be introduced when a computing unit (such as a CPU, GPU, accelerator, or any other processor) uses out-of-order execution, speculation, or any other microarchitectural feature that can allow microarchitectural operations to execute without committing to architectural state.
- **PHASE** Implementation · **NOTE** This weakness can be introduced when sandboxes or managed runtimes are not properly isolated by using hardware-enforced boundaries. Developers of sandbox or managed runtime software should exercise caution when relying on software techniques (such as bounds checking) to prevent code in one sandbox from accessing confidential data in another sandbox. For example, an attacker sandbox may be able to trigger a processor event or mis-prediction in a manner that allows it to transiently read a victim sandbox's private data

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected in hardware by manually inspecting processor specifications. Features that exhibit this weakness may include microarchitectural predictors, access control checks that occur out-of-order, or any other features that can allow operations to execute without committing to architectural state. Academic researchers have demonstrated that new hardware weaknesses can be discovered by exhaustively analyzing a processor's machine clear (or nuke) conditions ([REF-1427]). · **EFFECTIVENESS** Moderate
- **METHOD** Fuzzing · **DESCRIPTION** Academic researchers have demonstrated that this weakness can be detected in hardware using software fuzzing tools that treat the underlying hardware as a black box ([REF-1428]). · **EFFECTIVENESS** Opportunistic
- **METHOD** Fuzzing · **DESCRIPTION** Academic researchers have demonstrated that this weakness can be detected in software using software fuzzing tools ([REF-1429]). · **EFFECTIVENESS** Opportunistic
- **METHOD** Automated Static Analysis · **DESCRIPTION** A variety of automated static analysis tools can identify potentially exploitable code sequences in software. These too

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **LIKELIHOOD** Medium

### Observed examples

- **REFERENCE** CVE-2017-5753 · **DESCRIPTION** Microarchitectural conditional branch predictors may allow operations to execute transiently after a misprediction, potentially exposing data over a covert channel. · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-5753
- **REFERENCE** CVE-2021-0089 · **DESCRIPTION** A machine clear triggered by self-modifying code may allow incorrect operations to execute transiently, potentially exposing data over a covert channel. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-0089
- **REFERENCE** CVE-2022-0002 · **DESCRIPTION** Microarchitectural indirect branch predictors may allow incorrect operations to execute transiently after a misprediction, potentially exposing data over a covert channel. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-0002

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** The hardware designer can attempt to prevent transient execution from causing observable discrepancies in specific covert channels. · **EFFECTIVENESS** Limited
- **PHASE** Requirements · **DESCRIPTION** Processor designers may expose instructions or other architectural features that allow software to mitigate the effects of transient execution, but without disabling predictors. These features may also help to limit opportunities for data exposure. · **EFFECTIVENESS** Moderate
- **PHASE** Requirements · **DESCRIPTION** Processor designers may expose registers (for example, control registers or model-specific registers) that allow privileged and/or user software to disable specific predictors or other hardware features that can cause confidential data to be exposed during transient execution. · **EFFECTIVENESS** Limited
- **PHASE** Requirements · **DESCRIPTION** Processor designers, system software vendors, or other agents may choose to restrict the ability of unprivileged software to access to high-resolution timers that are commonly used to monitor covert channels. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Build and Compilation · **DESCRIPTION** Isolate sandboxes or managed runtimes in separate address spaces (separate processes). For examples, see [REF-1421]. · **EFFECTIVENESS** High
- **PHASE** Build and Compilation · **DESCRIPTION** Include serialization instructions (for example, LFENCE) that prevent processor e

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:669:VIEW ID:1000:ORDINAL:Primary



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
