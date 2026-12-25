---
name: cwe-681-incorrect-conversion-between-numeric-types
description: "CWE-681 — Incorrect Conversion between Numeric Types. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-681 — Incorrect Conversion between Numeric Types

**ID:** CWE-681  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, conversion, between, numeric, types

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

When converting from one data type to another, such as long to integer, data can be omitted or translated in a way that produces unexpected values. If the resulting values are used in a sensitive context, then dangerous behaviors may occur.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Other · **SCOPE** Integrity · **IMPACT** Unexpected State · **IMPACT** Quality Degradation · **NOTE** The program could wind up using the wrong number and generate incorrect results. If the number is used to allocate resources or make a security decision, then this could introduce a vulnerability.

### Observed examples

- **REFERENCE** CVE-2022-2639 · **DESCRIPTION** Chain: integer coercion error (CWE-192) prevents a return value from indicating an error, leading to out-of-bounds write (CWE-787) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-2639
- **REFERENCE** CVE-2021-43537 · **DESCRIPTION** Chain: in a web browser, an unsigned 64-bit integer is forcibly cast to a 32-bit integer (CWE-681) and potentially leading to an integer overflow (CWE-190). If an integer overflow occurs, this can cause heap memory corruption (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-43537
- **REFERENCE** CVE-2007-4268 · **DESCRIPTION** Chain: integer signedness error (CWE-195) passes signed comparison, leading to heap overflow (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4268
- **REFERENCE** CVE-2007-4988 · **DESCRIPTION** Chain: signed short width value in image processor is sign ext

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Avoid making conversion between numeric types. Always check for the allowed ranges.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:704:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:704:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:682:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FLP34-C · **ENTRY NAME** Ensure that floating point conversions are within range of the new type · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT15-C · **ENTRY NAME** Use intmax_t or uintmax_t for formatted IO on programmer-defined integer types
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT31-C · **ENTRY NAME** Ensure that integer conversions do not result in lost or misinterpreted data · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** I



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
