---
name: cwe-1335-incorrect-bitwise-shift-of-integer
description: "CWE-1335 — Incorrect Bitwise Shift of Integer. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1335 — Incorrect Bitwise Shift of Integer

**ID:** CWE-1335  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, bitwise, shift, integer

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

An integer value is specified to be shifted by a negative amount or an amount greater than or equal to the number of bits contained in the value.

### Extended description

Specifying a value to be shifted by a negative amount is undefined in various languages. Various computer architectures implement this action in different ways. The compilers and interpreters when generating code to accomplish a shift generally do not do a check for this issue. Specifying an over-shift - a shift greater than or equal to the number of bits contained in a value to be shifted - produces a result that varies by architecture and compiler. In some languages, this action is undefined.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** JavaScript · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** A developer might use shifts without properly verifying the size and sign of the shift amount.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** DoS: Crash, Exit, or Restart
- **SCOPE** Other · **IMPACT** Undefined Behavior · **IMPACT** Unexpected State · **IMPACT** Alter Execution Logic

### Observed examples

- **REFERENCE** CVE-2023-4720 · **DESCRIPTION** multimedia product performs a left shift with a negative value, leading to a crash · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-4720
- **REFERENCE** CVE-2009-4307 · **DESCRIPTION** An unexpected large value in the ext4 filesystem causes an overshift condition resulting in a divide by zero. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-4307
- **REFERENCE** CVE-2012-2100 · **DESCRIPTION** An unexpected large value in the ext4 filesystem causes an overshift condition resulting in a divide by zero - fix of CVE-2009-4307. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-2100
- **REFERENCE** CVE-2020-8835 · **DESCRIPTION** An overshift in a kernel allowed out of bounds reads and writes resulting in a root takeover. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8835
- **REFERENCE** CVE-2015-1607 · **DESCRIPTION** Program 

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Implicitly or explicitly add checks and mitigation for negative or over-shift values.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:682:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0003 · **ENTRY NAME** Use Arithmetic Over Bitwise Operations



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
