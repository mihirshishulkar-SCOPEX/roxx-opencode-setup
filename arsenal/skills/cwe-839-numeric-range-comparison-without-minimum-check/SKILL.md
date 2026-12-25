---
name: cwe-839-numeric-range-comparison-without-minimum-check
description: "CWE-839 — Numeric Range Comparison Without Minimum Check. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-839 — Numeric Range Comparison Without Minimum Check

**ID:** CWE-839  ·  **Category:** cwe  ·  **Tags:** cwe, base, numeric, range, comparison, minimum, check

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product checks a value to ensure that it is less than or equal to a maximum, but it does not also verify that the value is greater than or equal to the minimum.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Some products use signed integers or floats even when their values are only expected to be positive or 0. An input validation check might assume that the value is positive, and only check for the maximum value.

**Alternate terms**

- **TERM** Signed comparison · **DESCRIPTION** The signed comparison term is often used to describe when the product uses a signed variable and checks it to ensure that it is less than a maximum value (typically a maximum buffer size), but does not verify that it is greater than 0.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Read Memory · **NOTE** If a negative value is used to access memory, buffers, or other indexable structures, it could access memory outside the bounds of the buffer.
- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** In some contexts, a negative value could lead to resource consumption, e.g., if the negative value is used for memory allocation.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Application Data · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** An attacker could modify the structure of the message or data being sent to the downstream component, possibly injecting commands.
- **SCOPE** Integrity · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** The use of a negative number in a positive-only context could have security implications for other types of resources. For example, a shopping cart might check that the user is not requesting more than 10 items, but a request for -3 items could cause the application to calculate a ne

### Observed examples

- **REFERENCE** CVE-2010-1866 · **DESCRIPTION** Chain: integer overflow (CWE-190) causes a negative signed value, which later bypasses a maximum-only check (CWE-839), leading to heap-based buffer overflow (CWE-122). · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-1866
- **REFERENCE** CVE-2009-1099 · **DESCRIPTION** Chain: 16-bit counter can be interpreted as a negative value, compared to a 32-bit maximum value, leading to buffer under-write. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1099
- **REFERENCE** CVE-2011-0521 · **DESCRIPTION** Chain: kernel's lack of a check for a negative value leads to memory corruption. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-0521
- **REFERENCE** CVE-2010-3704 · **DESCRIPTION** Chain: parser uses atoi() but does not check for a negative value, which can happen on some platforms, leading to buffer under-write. · **LINK** https://www

## Remediation

- **PHASE** Implementation · **STRATEGY** Enforcement by Conversion · **DESCRIPTION** If the number to be used is always expected to be positive, change the variable type from signed to unsigned or size_t.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** If the number to be used could have a negative value based on the specification (thus requiring a signed value), but the number should only be positive to preserve code correctness, then include a check to ensure that the value is positive.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1023:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:1284:VIEW ID:1000 NATURE:CanPrecede:CWE ID:195:VIEW ID:1000 NATURE:CanPrecede:CWE ID:682:VIEW ID:1000 NATURE:CanPrecede:CWE ID:119:VIEW ID:1000 NATURE:CanPrecede:CWE ID:124:VIEW ID:1000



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
