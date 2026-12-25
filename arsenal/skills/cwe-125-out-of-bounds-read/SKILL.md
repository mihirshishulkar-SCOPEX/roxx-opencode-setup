---
name: cwe-125-out-of-bounds-read
description: "CWE-125 — Out-of-bounds Read. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-125 — Out-of-bounds Read

**ID:** CWE-125  ·  **Category:** cwe  ·  **Tags:** cwe, base, bounds, read

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product reads data past the end, or before the beginning, of the intended buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** OOB read · **DESCRIPTION** Shorthand for Out of bounds read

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

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **NOTE** An attacker could get secret values such as cryptographic keys, PII, memory addresses, or other information that could be used in additional attacks.
- **SCOPE** Confidentiality · **IMPACT** Bypass Protection Mechanism · **NOTE** Out-of-bounds memory could contain memory addresses or other information that can be used to bypass ASLR and other protection mechanisms in order to improve the reliability of exploiting a separate weakness for code execution.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** An attacker could cause a segmentation fault or crash by causing memory to be read outside of the bounds of the buffer. This is especially likely when the code reads a variable amount of data and assumes that a sentinel exists to stop the read operation, such as a NUL in a string.
- **SCOPE** Other · **IMPACT** Varies by Context · **NOTE** The read operation could produce other undefined or unexpected results.

### Observed examples

- **REFERENCE** CVE-2026-7320 · **DESCRIPTION** Out-of-bounds read in audio processor used in a common web browser, allowing a read of the global data section · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-7320
- **REFERENCE** CVE-2023-1018 · **DESCRIPTION** The reference implementation code for a Trusted Platform Module does not implement length checks on data, allowing for an attacker to read 2 bytes past the end of a buffer. · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-1018
- **REFERENCE** CVE-2020-11899 · **DESCRIPTION** Out-of-bounds read in IP stack used in embedded systems, as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-11899
- **REFERENCE** CVE-2014-0160 · **DESCRIPTION** Chain: Heartbleed bug receives an inconsistent length parameter (CWE-130) enabling an out-of-bounds read (CWE-126), returning memory that could include 

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright. To reduce the likelihood of introducing an out-of-bounds read, ensure that you validate and ensure correct calculations for any length argument, buffer size calculation, or offset. Be especially careful of relying on a sentinel (i.e. special character such as NUL) in untrusted inputs.
- **PHASE** A

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:119:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 540

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Out-of-bounds Read
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ARR30-C · **ENTRY NAME** Do not form or use out-of-bounds pointers or array subscripts · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ARR38-C · **ENTRY NAME** Guarantee that library functions do not form invalid pointers · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP39-C · **ENTRY NAME** Do not access a variable through a pointer of an incompatible type · **MAPPING FIT** Imprecise
- **TAXONOMY NAME**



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
