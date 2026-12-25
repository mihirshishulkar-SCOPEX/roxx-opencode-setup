---
name: cwe-1422-exposure-of-sensitive-information-caused-by-incorrect-d
description: "CWE-1422 — Exposure of Sensitive Information caused by Incorrect Data Forwarding during Transient Execution. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1422 — Exposure of Sensitive Information caused by Incorrect Data Forwarding during Transient Execution

**ID:** CWE-1422  ·  **Category:** cwe  ·  **Tags:** cwe, base, exposure, sensitive, information, caused, incorrect, data

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

A processor event or prediction may allow incorrect or stale data to be forwarded to transient operations, potentially exposing data over a covert channel.

### Extended description

Software may use a variety of techniques to preserve the confidentiality of private data that is accessible within the current processor context. For example, the memory safety and type safety properties of some high-level programming languages help to prevent software written in those languages from exposing private data. As a second example, software sandboxes may co-locate multiple users' software within a single process. The processor's Instruction Set Architecture (ISA) may permit one user's software to access another user's data (because the software shares the same address space), but the sandbox prevents these accesses by using software techniques such as bounds checking. If incorrect or stale data can be forwarded (for example, from a cache) to transient operations, then the operations' microarchitectural side effects may correspond to the data. If an attacker can trigger these transient operations and observe their side effects through a covert channel, then the attacker may be able to infer the data. For example, an attacker process may induce transient execution in a victim process that causes the victim to inadvertently access and then expose its private data via a cov

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This weakness can be introduced by data speculation techniques, or when the processor pipeline is designed to check exception conditions concurrently with other operations. This weakness can also persist after a CWE-1421 weakness has been mitigated. For example, suppose that a processor can forward stale data from a shared microarchitectural buffer to dependent transient operations, and furthermore suppose that the processor has been patched to flush the buffer on context switches. This mitigates the CWE-1421 weakness, but the stale-data forwarding behavior may persist as a CWE-1422 weakness unless this behavior is also patched.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** A variety of automated static analysis tools can identify potentially exploitable code sequences in software. These tools may perform the analysis on source code, on binary code, or on an intermediate code representation (for example, during compilation). · **EFFECTIVENESS** Moderate
- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected in hardware by manually inspecting processor specifications. Features that exhibit this weakness may include microarchitectural predictors, access control checks that occur out-of-order, or any other features that can allow operations to execute without committing to architectural state.Hardware designers can also scrutinize aspects of the instruction set architecture that have undefined behavior; these can become a focal point when applying other detection methods. · **EFFECTIVENESS** Moderate
- **METHOD** Automated Analysis · **DESCRIPTION** Software vendors can release tools that detect presence of known weaknesses on a processor. For example, some of these tools can attempt to transiently execute a vulnerable code sequence and detect whether code successfully leaks d

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **LIKELIHOOD** Medium

### Observed examples

- **REFERENCE** CVE-2020-0551 · **DESCRIPTION** A fault, microcode assist, or abort may allow transient load operations to forward malicious stale data to dependent operations executed by a victim, causing the victim to unintentionally access and potentially expose its own data over a covert channel. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-0551
- **REFERENCE** CVE-2020-8698 · **DESCRIPTION** A fast store forwarding predictor may allow store operations to forward incorrect data to transient load operations, potentially exposing data over a covert channel. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8698

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** The hardware designer can attempt to prevent transient execution from causing observable discrepancies in specific covert channels. · **EFFECTIVENESS** Limited
- **PHASE** Requirements · **DESCRIPTION** Processor designers, system software vendors, or other agents may choose to restrict the ability of unprivileged software to access to high-resolution timers that are commonly used to monitor covert channels. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Requirements · **DESCRIPTION** Processor designers may expose instructions or other architectural features that allow software to mitigate the effects of transient execution, but without disabling predictors. These features may also help to limit opportunities for data exposure. · **EFFECTIVENESS** Moderate
- **PHASE** Requirements · **DESCRIPTION** Processor designers may expose registers (for example, control registers or model-specific registers) that allow privileged and/or user software to disable specific predictors or other hardware features that can cause confidential data to be exposed during transient execution. · **EFFECTIVENESS** Limited
- **PHASE** Build and Compilation · **DESCRIPTION** Use software techniques (including the use of serialization instructions) that are intended to reduce the number of instructions that can be executed transiently after a processor event or misprediction. · **EFFECTIVENESS** Incidental
- **PHASE** Build and Compilation · **DE

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1420:VIEW ID:1000:ORDINAL:Primary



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
