---
name: cwe-192-integer-coercion-error
description: "CWE-192 — Integer Coercion Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-192 — Integer Coercion Error

**ID:** CWE-192  ·  **Category:** cwe  ·  **Tags:** cwe, variant, integer, coercion, error

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Integer coercion refers to a set of flaws pertaining to the type casting, extension, or truncation of primitive data types.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Integer coercion often leads to undefined states of execution resulting in infinite loops or crashes.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** In some cases, integer coercion errors can lead to exploitable buffer overflow conditions, resulting in the execution of arbitrary code.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** Integer coercion errors result in an incorrect value being stored for the variable in question, or possible violating integrity of the data.

### Observed examples

- **REFERENCE** CVE-2022-2639 · **DESCRIPTION** Chain: integer coercion error (CWE-192) prevents a return value from indicating an error, leading to out-of-bounds write (CWE-787) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-2639

## Remediation

- **PHASE** Requirements · **DESCRIPTION** A language which throws exceptions on ambiguous data casts might be chosen.
- **PHASE** Architecture and Design · **DESCRIPTION** Design objects and program flow such that multiple or complex casts are unnecessary
- **PHASE** Implementation · **DESCRIPTION** Ensure that any data type casting that you must use is entirely understood in order to reduce the plausibility of error in use.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:681:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Integer coercion error
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT02-C · **ENTRY NAME** Understand integer conversion rules
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT05-C · **ENTRY NAME** Do not use input functions to convert character data if they cannot handle all possible inputs
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT31-C · **ENTRY NAME** Ensure that integer conversions do not result in lost or misinterpreted data · **MAPPING FIT** Exact

## Notes

::TYPE:Maintenance:NOTE:Several flaws may fall under the category of integer coercion errors. Within C, it might be that coercion is semantically different than casting, possibly depending on whether the programmer directly specifies the conversion, or if the compiler does it implicitly. This has implications for the presentation of this entry and others, such as CWE-681, and whether there is enough of a difference for these entries to be split.::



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
