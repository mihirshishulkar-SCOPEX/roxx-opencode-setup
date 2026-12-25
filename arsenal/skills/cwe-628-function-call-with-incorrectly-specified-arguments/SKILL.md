---
name: cwe-628-function-call-with-incorrectly-specified-arguments
description: "CWE-628 — Function Call with Incorrectly Specified Arguments. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-628 — Function Call with Incorrectly Specified Arguments

**ID:** CWE-628  ·  **Category:** cwe  ·  **Tags:** cwe, base, function, call, incorrectly, specified, arguments

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product calls a function, procedure, or routine with arguments that are not correctly specified.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Other · **DESCRIPTION** Since these bugs typically introduce incorrect behavior that is obvious to users, they are found quickly, unless they occur in rarely-tested code paths. Managing the correct number of arguments can be made more difficult in cases where format strings are used, or when variable numbers of arguments are supported.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **SCOPE** Access Control · **IMPACT** Quality Degradation · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Unexpected State · **IMPACT** Varies by Context · **NOTE** This weakness can cause unintended, always-incorrect behavior. It can lead to additional weaknesses such as allowing an attacker to gain unintended access to system resources.

### Observed examples

- **REFERENCE** CVE-2006-7049 · **DESCRIPTION** The method calls the functions with the wrong argument order, which allows remote attackers to bypass intended access restrictions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-7049

## Remediation

- **PHASE** Build and Compilation · **DESCRIPTION** Once found, these issues are easy to fix. Use code inspection tools and relevant compiler features to identify potential violations. Pay special attention to code that is not likely to be exercised heavily during QA.
- **PHASE** Architecture and Design · **DESCRIPTION** Make sure your API's are stable before you use them in production code.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:573:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** DCL10-C · **ENTRY NAME** Maintain the contract between the writer and caller of variadic functions
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP37-C · **ENTRY NAME** Call functions with the correct number and type of arguments · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** DCL00-PL · **ENTRY NAME** Do not use subroutine prototypes · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** EXP33-PL · **ENTRY NAME** Do not invoke a 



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
