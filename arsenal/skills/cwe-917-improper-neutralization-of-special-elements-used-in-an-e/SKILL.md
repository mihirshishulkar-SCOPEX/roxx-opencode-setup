---
name: cwe-917-improper-neutralization-of-special-elements-used-in-an-e
description: "CWE-917 — Improper Neutralization of Special Elements used in an Expression Language Statement. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-917 — Improper Neutralization of Special Elements used in an Expression Language Statement

**ID:** CWE-917  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, special, elements, used, expression, language

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product constructs all or part of an expression language (EL) statement in a framework such as a Java Server Page (JSP) using externally-influenced input from an upstream component, but it does not neutralize or incorrectly neutralizes special elements that could modify the intended EL statement before it is executed.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Frameworks such as Java Server Page (JSP) allow a developer to insert executable expressions within otherwise-static content.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Alternate terms**

- **TERM** EL Injection
- **TERM** Expression Language Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** An attacker could insert an expression that references private data, which is then included in the output.
- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** An attacker could execute arbitrary expressions.

### Observed examples

- **REFERENCE** CVE-2021-44228 · **DESCRIPTION** Product does not neutralize ${xyz} style expressions, allowing remote code execution. (log4shell vulnerability in log4j) · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-44228

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Avoid adding user-controlled data into an expression interpreter when possible.
- **PHASE** Implementation · **DESCRIPTION** If user-controlled data must be added to an expression interpreter, one or more of the following should be performed: Validate that the user input will not evaluate as an expression Encode the user input in a way that ensures it is not evaluated as an expression
- **PHASE** System Configuration Operation · **DESCRIPTION** The framework or tooling might allow the developer to disable or deactivate the processing of EL expressions, such as setting the isELIgnored attribute for a JSP page to true.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:77:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:1336:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:74:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:77:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:77:VIEW ID:1340:ORDINAL:Primary

## Notes

::TYPE:Maintenance:NOTE:The interrelationships and differences between CWE-917 and CWE-1336 need to be further clarified.::TYPE:Relationship:NOTE:In certain versions of Spring 3.0.5 and earlier, there was a vulnerability (CVE-2011-2730) in which Expression Language tags would be evaluated twice, which effectively exposed any application to EL injection. However, even for later versions, this weakness is still possible depending on configuration.::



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
