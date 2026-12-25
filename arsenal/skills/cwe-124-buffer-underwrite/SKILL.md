---
name: cwe-124-buffer-underwrite
description: "CWE-124 — Buffer Underwrite. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-124 — Buffer Underwrite

**ID:** CWE-124  ·  **Category:** cwe  ·  **Tags:** cwe, base, buffer, underwrite

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product writes to a buffer using an index or pointer that references a memory location prior to the beginning of the buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This typically occurs when a pointer or its index is decremented to a position before the buffer, when pointer arithmetic results in a position before the beginning of the valid memory location, or when a negative index is used.

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Buffer Underrun · **DESCRIPTION** Some prominent vendors and researchers use the term buffer underrun. Buffer underflow is more commonly used, although both terms are also sometimes used to describe a buffer under-read (CWE-127).
- **TERM** Buffer Underflow

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtime error-checking mechanisms related to memory safety errors, such as AddressSanitizer (ASan) for C/C++ [REF-1518]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Out of bounds memory access will very likely result in the corruption of relevant memory, and perhaps instructions, possibly leading to a crash.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Modify Memory · **IMPACT** Bypass Protection Mechanism · **IMPACT** Other · **NOTE** If the corrupted memory can be effectively controlled, it may be possible to execute arbitrary code. If the corrupted memory is data rather than instructions, the system will continue to function with improper changes, possibly in violation of an implicit or explicit policy. The consequences would only be limited by how the affected data is used, such as an adjacent memory location that is used to specify whether the user has special privileges.
- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Other · **NOTE** When the consequence is arbitrary code execution, this can often be used to subvert any other

### Observed examples

- **REFERENCE** CVE-2021-24018 · **DESCRIPTION** buffer underwrite in firmware verification routine allows code execution via a crafted firmware image · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-24018
- **REFERENCE** CVE-2002-2227 · **DESCRIPTION** Unchecked length of SSLv2 challenge value leads to buffer underflow. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2227
- **REFERENCE** CVE-2007-4580 · **DESCRIPTION** Buffer underflow from a small size value with a large buffer (length parameter inconsistency, CWE-130) · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4580
- **REFERENCE** CVE-2007-1584 · **DESCRIPTION** Buffer underflow from an all-whitespace string, which causes a counter to be decremented before the buffer while looking for a non-whitespace character. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-1584
- **REFERENCE** CVE-2007-0886 · **DESCRIPTION**

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Choose a language that is not susceptible to these issues.
- **PHASE** Implementation · **DESCRIPTION** All calculated values that are used as index or for pointer arithmetic should be validated to ensure that they are within an expected range.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:786:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:787:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** UNDER - Boundary beginning violation ('buffer underflow'?)
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Buffer underwrite
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP8 · **ENTRY NAME** Faulty Buffer Access

## Notes

::TYPE:Relationship:NOTE:This could be resultant from several errors, including a bad offset or an array index that decrements before the beginning of the buffer (see CWE-129).::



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
