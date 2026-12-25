---
name: cwe-480-use-of-incorrect-operator
description: "CWE-480 — Use of Incorrect Operator. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-480 — Use of Incorrect Operator

**ID:** CWE-480  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, operator

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product accidentally uses the wrong operator, which changes the logic in security-relevant ways.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** These types of errors are generally the result of a typo by the programmer.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can be found easily using static analysis. However in some cases an operator might appear to be incorrect, but is actually correct and reflects unusual logic within the program.
- **METHOD** Manual Static Analysis · **DESCRIPTION** This weakness can be found easily using static analysis. However in some cases an operator might appear to be incorrect, but is actually correct and reflects unusual logic within the program.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Alter Execution Logic · **NOTE** This weakness can cause unintended logic to be executed and other unexpected application behavior.

### Observed examples

- **REFERENCE** CVE-2022-3979 · **DESCRIPTION** Chain: data visualization program written in PHP uses the != operator instead of the type-strict !== operator (CWE-480) when validating hash values, potentially leading to an incorrect type conversion (CWE-704) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-3979
- **REFERENCE** CVE-2021-3116 · **DESCRIPTION** Chain: Python-based HTTP Proxy server uses the wrong boolean operators (CWE-480) causing an incorrect comparison (CWE-697) that identifies an authN failure if all three conditions are met instead of only one, allowing bypass of the proxy authentication (CWE-1390) · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-3116

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:670:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Using the wrong operator
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP45-C · **ENTRY NAME** Do not perform assignments in selection statements · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP46-C · **ENTRY NAME** Do not use a bitwise operator with a Boolean-like operand · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP1 · **ENTRY NAME** Glitch in Computation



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
