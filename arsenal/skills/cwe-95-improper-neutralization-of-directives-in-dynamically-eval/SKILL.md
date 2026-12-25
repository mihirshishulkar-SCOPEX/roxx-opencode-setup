---
name: cwe-95-improper-neutralization-of-directives-in-dynamically-eval
description: "CWE-95 — Improper Neutralization of Directives in Dynamically Evaluated Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-95 — Improper Neutralization of Directives in Dynamically Evaluated Code

**ID:** CWE-95  ·  **Category:** cwe  ·  **Tags:** cwe, variant, neutralization, directives, dynamically, evaluated, code

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product receives input from an upstream component, but it does not neutralize or incorrectly neutralizes code syntax before using the input in a dynamic evaluation call (e.g. eval).

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** JavaScript · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Ruby · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Implementation · **NOTE** This weakness is prevalent in handler/dispatch procedures that might want to invoke a large number of functions, or set a large number of variables.

**Alternate terms**

- **TERM** Eval Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **IMPACT** Read Application Data · **NOTE** The injected code could access restricted data / files.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** In some cases, injectable code controls authentication; this may lead to a remote vulnerability.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Injected code can access resources that the attacker is directly prevented from accessing.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Code injection attacks can lead to loss of data integrity in nearly all cases as the control-plane data injected is always incidental to data recall or writing. Additionally, code injection can often result in the execution of arbitrary code or at least modify what code can be executed.
- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** Often the actions performed by injected control code are unlogged.

### Observed examples

- **REFERENCE** CVE-2024-4181 · **DESCRIPTION** Framework for LLM applications allows eval injection via a crafted response from a hosting provider. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-4181
- **REFERENCE** CVE-2022-2054 · **DESCRIPTION** Python compiler uses eval() to execute malicious strings as Python code. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-2054
- **REFERENCE** CVE-2021-22204 · **DESCRIPTION** Chain: regex in EXIF processor code does not correctly determine where a string ends (CWE-625), enabling eval injection (CWE-95), as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-22204
- **REFERENCE** CVE-2021-22205 · **DESCRIPTION** Chain: backslash followed by a newline can bypass a validation step (CWE-20), leading to eval injection (CWE-95), as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVER

## Remediation

- **PHASE** Architecture and Design Implementation · **STRATEGY** Refactoring · **DESCRIPTION** If possible, refactor your code so that it does not need to use eval() at all.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright.
- **PHASE** Implementation · **DESCRIPTION** Inputs should be decoded and canonicalized to the application's current interna

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:94:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 35

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Direct Dynamic Code Evaluation ('Eval Injection')
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A3 · **ENTRY NAME** Malicious File Execution · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A6 · **ENTRY NAME** Injection Flaws · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** IDS35-PL · **ENTRY NAME** Do not invoke the eval form with a string argum

## Notes

::TYPE:Other:NOTE:Factors: special character errors can play a role in increasing the variety of code that can be injected, although some vulnerabilities do not require special characters at all, e.g. when a single function without arguments can be referenced and a terminator character is not necessary.::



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
