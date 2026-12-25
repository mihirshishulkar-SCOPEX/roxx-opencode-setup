---
name: cwe-783-operator-precedence-logic-error
description: "CWE-783 — Operator Precedence Logic Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-783 — Operator Precedence Logic Error

**ID:** CWE-783  ·  **Category:** cwe  ·  **Tags:** cwe, base, operator, precedence, logic, error

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses an expression in which operator precedence causes incorrect logic to be used.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Rarely
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Rarely
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Rarely
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Logic errors related to operator precedence may cause problems even during normal operation, so they are probably discovered quickly during the testing phase. If testing is incomplete or there is a strong reliance on manual review of the code, then these errors may not be discovered before the software is deployed.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** While often just a bug, operator precedence logic errors can have serious consequences if they are used in security-critical code, such as making an authentication decision. The consequences will vary based on the context surrounding the incorrect precedence. In a security decision, violations of integrity or confidentiality are the most likely results. Otherwise, a crash may occur due to the software reaching an unexpected state.

### Observed examples

- **REFERENCE** CVE-2026-7270 · **DESCRIPTION** Chain: calculation expression does not use parentheses to address operator precedence (CWE-783), causing an incorrect calculation (CWE-682) leading to a buffer overflow (CWE-787). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-7270
- **REFERENCE** CVE-2008-2516 · **DESCRIPTION** Authentication module allows authentication bypass because it uses (x = call(args) == SUCCESS) instead of ((x = call(args)) == SUCCESS). · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-2516
- **REFERENCE** CVE-2008-0599 · **DESCRIPTION** Chain: Language interpreter calculates wrong buffer size (CWE-131) by using size = ptr ? X : Y instead of size = (ptr ? X : Y) expression. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-0599
- **REFERENCE** CVE-2001-1155 · **DESCRIPTION** Chain: product does not properly check the result of a reverse DNS lookup beca

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Regularly wrap sub-expressions in parentheses, especially in security-critical code.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:670:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP00-C · **ENTRY NAME** Use parentheses for precedence of operation · **MAPPING FIT** Exact
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** EXP04-PL · **ENTRY NAME** Do not mix the early-precedence logical operators with late-precedence logical operators · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0042 · **ENTRY NAME** Ensure Correct Operator Precedence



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
