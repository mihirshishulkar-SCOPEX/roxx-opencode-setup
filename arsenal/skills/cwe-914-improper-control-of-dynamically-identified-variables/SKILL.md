---
name: cwe-914-improper-control-of-dynamically-identified-variables
description: "CWE-914 — Improper Control of Dynamically-Identified Variables. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-914 — Improper Control of Dynamically-Identified Variables

**ID:** CWE-914  ·  **Category:** cwe  ·  **Tags:** cwe, base, control, dynamically, identified, variables

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not properly restrict reading from or writing to dynamically-identified variables.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Many languages offer powerful features that allow the programmer to access arbitrary variables that are specified by an input string. While these features can offer significant flexibility and reduce development time, they can be extremely dangerous if attackers can modify unintended variables that have security implications.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** The dynamic identification of variables can be a powerful, time-saving technique for developers. This practice can reduce maintenance costs because new code would not need to be written for each variable that is managed.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** An attacker could modify sensitive data or critical program variables.
- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands
- **SCOPE** Other · **SCOPE** Integrity · **IMPACT** Varies by Context · **IMPACT** Alter Execution Logic

### Observed examples

- **REFERENCE** CVE-2006-7135 · **DESCRIPTION** extract issue enables file inclusion · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-7135
- **REFERENCE** CVE-2006-7079 · **DESCRIPTION** Chain: extract used for register_globals compatibility layer, enables path traversal (CWE-22) · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-7079
- **REFERENCE** CVE-2007-0649 · **DESCRIPTION** extract() buried in include files makes post-disclosure analysis confusing; original report had seemed incorrect. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-0649
- **REFERENCE** CVE-2006-6661 · **DESCRIPTION** extract() enables static code injection · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-6661
- **REFERENCE** CVE-2006-2828 · **DESCRIPTION** import_request_variables() buried in include files makes post-disclosure analysis confusing · **LINK** https://www.cve.org/CVERecord?id=CVE-200

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** For any externally-influenced input, check the input against an allowlist of internal program variables that are allowed to be modified.
- **PHASE** Implementation Architecture and Design · **STRATEGY** Refactoring · **DESCRIPTION** Refactor the code so that internal program variables do not need to be dynamically identified.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:99:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:913:VIEW ID:1000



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
