---
name: cwe-682-incorrect-calculation
description: "CWE-682 — Incorrect Calculation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-682 — Incorrect Calculation

**ID:** CWE-682  ·  **Category:** cwe  ·  **Tags:** cwe, pillar, incorrect, calculation

**Abstraction:** Pillar · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product performs a calculation that generates incorrect or unintended results that are later used in security-critical decisions or resource management.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. Specifically, manual static analysis is useful for evaluating the correctness of allocation calculations. This can be useful for detecting overflow conditions (CWE-190) or similar weaknesses that might have serious security impacts on the program. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)
- **METHOD** Fuzzing · **DESCRIPTION** Fuzz testing (fuzzing) is a powerful technique for generating la

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** If the incorrect calculation causes the program to move into an unexpected state, it may lead to a crash or impairment of service.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** If the incorrect calculation is used in the context of resource allocation, it could lead to an out-of-bounds operation (CWE-119) leading to a crash or even arbitrary code execution. Alternatively, it may result in an integer overflow (CWE-190) and / or a resource consumption problem (CWE-400).
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** In the context of privilege or permissions assignment, an incorrect calculation can provide an attacker with access to sensitive resources.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** If the incorrect calculation leads to an insufficient comparison (CWE-697), it may compromise a protection mechanism such as a validation routine and allow an attac

### Observed examples

- **REFERENCE** CVE-2026-7270 · **DESCRIPTION** Chain: calculation expression does not use parentheses to address operator precedence (CWE-783), causing an incorrect calculation (CWE-682) leading to a buffer overflow (CWE-787). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-7270
- **REFERENCE** CVE-2020-0022 · **DESCRIPTION** Chain: mobile phone Bluetooth implementation does not include offset when calculating packet length (CWE-682), leading to out-of-bounds write (CWE-787) · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-0022
- **REFERENCE** CVE-2017-8932 · **DESCRIPTION** carry propagation bug in cryptography implementation on x86-64 architecture adds a carry bit from a previous unrelated operation. · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-8932
- **REFERENCE** CVE-2010-1378 · **DESCRIPTION** Chain: incorrect calculation (CWE-682) allows attackers to bypass certif

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Understand your programming language's underlying representation and how it interacts with numeric calculation. Pay close attention to byte size discrepancies, precision, signed/unsigned distinctions, truncation, conversion and casting between types, not-a-number calculations, and how your language handles numbers that are too large or too small for its underlying representation.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Perform input validation on any numeric input by ensuring that it is within the expected range. Enforce that the input meets both the minimum and maximum requirements for the expected range.
- **PHASE** Implementation · **DESCRIPTION** Use the appropriate type for the desired action. For example, in C/C++, only use unsigned types for values that could never be negative, such as height, width, or other numbers related to quantity.
- **PHASE** Architecture and Design · **STRATEGY** Language Selection · **DESCRIPTION** Use languages, libraries, or frameworks that make it easier to handle numbers without unexpected consequences. Examples include safe integer handling packages such as SafeInt (C++) or IntegerLib (C or C++).
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use languages, libraries, or frameworks that make it easier to handle numbers without unexpected consequences. Examples include safe integer handling packages such as SafeIn

## Related

**Related weaknesses:** NATURE:CanPrecede:CWE ID:170:VIEW ID:1000

**Related attack patterns (CAPEC):** 128 129

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FLP32-C · **ENTRY NAME** Prevent or detect domain and range errors in math functions · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT07-C · **ENTRY NAME** Use only explicitly signed or unsigned char type for numeric values
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT13-C · **ENTRY NAME** Use bitwise operators only on unsigned operands
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT33-C · **ENTRY NAME** Ensure that division and remainder operations do not result in d

## Notes

::TYPE:Research Gap:NOTE:Weaknesses related to this Pillar appear to be under-studied, especially with respect to classification schemes. Input from academic and other communities could help identify and resolve gaps or organizational difficulties within CWE.::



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
