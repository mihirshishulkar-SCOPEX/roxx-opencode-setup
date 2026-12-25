---
name: cwe-197-numeric-truncation-error
description: "CWE-197 — Numeric Truncation Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-197 — Numeric Truncation Error

**ID:** CWE-197  ·  **Category:** cwe  ·  **Tags:** cwe, base, numeric, truncation, error

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Truncation errors occur when a primitive is cast to a primitive of a smaller size and data is lost in the conversion.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** While truncation may be employed viably to isolate the low bits of a value, this usage is rare, and truncation usually implies that an implementation error has occurred.

## Detection methods

- **METHOD** Fuzzing · **DESCRIPTION** Fuzz testing (fuzzing) is a powerful technique for generating large numbers of diverse inputs - either randomly or algorithmically - and dynamically invoking the code with those inputs. Even with random inputs, it is often capable of generating unexpected results such as crashes, memory corruption, or resource consumption. Fuzzing effectively produces repeatable test cases that clearly indicate bugs, which helps developers to diagnose the issues. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Varies by Context · **NOTE** When a primitive is cast to a smaller primitive, the high order bits of the large value are lost in the conversion, potentially resulting in an unexpected value that is not equal to the original value. This value may be required as an index into a buffer, a loop iterator, or simply necessary state data. In any case, the value cannot be trusted and the system will be in an undefined state.

### Observed examples

- **REFERENCE** CVE-2020-17087 · **DESCRIPTION** Chain: integer truncation (CWE-197) causes small buffer allocation (CWE-131) leading to out-of-bounds write (CWE-787) in kernel pool, as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-17087
- **REFERENCE** CVE-2009-0231 · **DESCRIPTION** Integer truncation of length value leads to heap-based buffer overflow. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-0231
- **REFERENCE** CVE-2008-3282 · **DESCRIPTION** Size of a particular type changes for 64-bit platforms, leading to an integer truncation in document processor causes incorrect index to be generated. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3282

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that no casts, implicit or explicit, take place that move from a larger size primitive or a smaller size primitive.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:681:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:681:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:681:VIEW ID:1340:ORDINAL:Primary NATURE:CanAlsoBe:CWE ID:195:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:196:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:192:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:194:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Numeric truncation error
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Truncation error
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO34-C · **ENTRY NAME** Distinguish between characters read from a file and EOF or WEOF · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FLP34-C · **ENTRY NAME** Ensure that floating point conversions are within range of the new type · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT02-C · **ENTRY NAME** Understand integer c

## Notes

::TYPE:Research Gap:NOTE:This weakness has traditionally been under-studied and under-reported, although vulnerabilities in popular software have been published in 2008 and 2009.::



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
