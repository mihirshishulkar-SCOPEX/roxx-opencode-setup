---
name: cwe-253-incorrect-check-of-function-return-value
description: "CWE-253 — Incorrect Check of Function Return Value. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-253 — Incorrect Check of Function Return Value

**ID:** CWE-253  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, check, function, return, value

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product incorrectly checks a return value from a function, which prevents it from detecting errors or exceptional conditions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Important and common functions will return some value about the success of its actions. This will alert the program whether or not to handle any errors caused by that function.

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

- **SCOPE** Availability · **SCOPE** Integrity · **IMPACT** Unexpected State · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** An unexpected return value could place the system in a state that could lead to a crash or other unintended behaviors.

### Observed examples

- **REFERENCE** CVE-2023-49286 · **DESCRIPTION** Chain: function in web caching proxy does not correctly check a return value (CWE-253) leading to a reachable assertion (CWE-617) · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-49286

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Language Selection · **DESCRIPTION** Use a language or compiler that uses exceptions and requires the catching of those exceptions.
- **PHASE** Implementation · **DESCRIPTION** Properly check all functions which return a value.
- **PHASE** Implementation · **DESCRIPTION** When designing any function make sure you return a value or throw an exception in case of an error.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:573:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:754:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Misinterpreted function return value
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP4 · **ENTRY NAME** Unchecked Status Condition
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ERR33-C · **ENTRY NAME** Detect and handle standard library errors · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS54-C · **ENTRY NAME** Detect and handle POSIX library errors · **MAPPING FIT** Imprecise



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
