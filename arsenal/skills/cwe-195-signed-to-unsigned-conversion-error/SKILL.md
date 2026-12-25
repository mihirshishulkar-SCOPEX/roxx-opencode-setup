---
name: cwe-195-signed-to-unsigned-conversion-error
description: "CWE-195 — Signed to Unsigned Conversion Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-195 — Signed to Unsigned Conversion Error

**ID:** CWE-195  ·  **Category:** cwe  ·  **Tags:** cwe, variant, signed, unsigned, conversion, error

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a signed primitive and performs a cast to an unsigned primitive, which can produce an unexpected value if the value of the signed primitive can not be represented using an unsigned primitive.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** It is dangerous to rely on implicit casts between signed and unsigned numbers because the result can take on an unexpected value and violate assumptions made by the program.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Unexpected State · **IMPACT** Modify Memory · **IMPACT** Read Memory · **NOTE** Conversion between signed and unsigned values can lead to a variety of errors, but from a security standpoint is most commonly associated with integer overflow and buffer overflow vulnerabilities. Often, functions will return negative values to indicate a failure. When the result of a function is to be used as a size parameter, using these negative return values can have unexpected results. For example, if negative size values are passed to the standard memory copy or allocation functions, they will be implicitly cast to a large unsigned value. This may lead to an exploitable buffer overflow or underflow condition.

### Observed examples

- **REFERENCE** CVE-2025-27363 · **DESCRIPTION** Font rendering library does not properly handle assigning a signed short value to an unsigned long (CWE-195), leading to an integer wraparound (CWE-190), causing too small of a buffer (CWE-131), leading to an out-of-bounds write (CWE-787). · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-27363
- **REFERENCE** CVE-2007-4268 · **DESCRIPTION** Chain: integer signedness error (CWE-195) passes signed comparison, leading to heap overflow (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4268

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:681:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:681:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:681:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:119:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Signed to unsigned conversion error
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP1 · **ENTRY NAME** Glitch in computation
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT31-C · **ENTRY NAME** Ensure that integer conversions do not result in lost or misinterpreted data · **MAPPING FIT** CWE More Specific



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
