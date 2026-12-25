---
name: cwe-252-unchecked-return-value
description: "CWE-252 — Unchecked Return Value. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-252 — Unchecked Return Value

**ID:** CWE-252  ·  **Category:** cwe  ·  **Tags:** cwe, base, unchecked, return, value

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not check the return value from a method or function.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Many functions will return some value about the success of their actions. This will alert the program whether or not to handle any errors caused by that function.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Two common programmer assumptions are this function call can never fail and it doesn't matter if this function call fails. If an attacker can force the function to fail or otherwise return a value that is not expected, then the subsequent program logic could lead to a vulnerability.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **SCOPE** Integrity · **IMPACT** Unexpected State · **IMPACT** Varies by Context · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** The product could be prevented from detecting unexpected states and conditions, placing the product into a state that could lead to a crash or other unintended behaviors.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** If the method/function is used for a protection mechanism, then an unchecked return value could prevent the code from being able to see if the protection mechanism fails. For example, if the program calls a function to drop privileges but does not check the return code to ensure that privileges were successfully dropped, then the program will continue to operate with the higher privileges.

### Observed examples

- **REFERENCE** CVE-2020-17533 · **DESCRIPTION** Chain: unchecked return value (CWE-252) of some functions for policy enforcement leads to authorization bypass (CWE-862) · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-17533
- **REFERENCE** CVE-2020-6078 · **DESCRIPTION** Chain: The return value of a function returning a pointer is not checked for success (CWE-252) resulting in the later use of an uninitialized variable (CWE-456) and a null pointer dereference (CWE-476) · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-6078
- **REFERENCE** CVE-2019-15900 · **DESCRIPTION** Chain: sscanf() call is used to check if a username and group exists, but the return value of sscanf() call is not checked (CWE-252), causing an uninitialized variable to be checked (CWE-457), returning success to allow authorization bypass for executing a privileged (CWE-863). · **LINK** https://www.cve.org/CVER

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Check the results of all functions that return a value and verify that the value is expected. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** For any pointers that could have been modified or provided from a function that can return NULL, check the pointer for NULL before use. When working with a multithreaded or otherwise asynchronous environment, ensure that proper locking APIs are used to lock before the check, and unlock when it has finished [REF-1484].
- **PHASE** Implementation · **DESCRIPTION** Ensure that you account for all possible return values from the function.
- **PHASE** Implementation · **DESCRIPTION** When designing a function, make sure you return a value or throw an exception in case of an error.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:754:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:754:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:476:VIEW ID:1000:CHAIN ID:690

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Unchecked Return Value
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Ignored function return value
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A7 · **ENTRY NAME** Improper Error Handling · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ERR33-C · **ENTRY NAME** Detect and handle standard library errors · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS54-C · **ENTRY NAME** Detect and handle POSIX library errors · **MAPPING FIT** Imprecise
- **TAXONOMY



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
