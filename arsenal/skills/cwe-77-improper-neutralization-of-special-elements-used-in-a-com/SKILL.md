---
name: cwe-77-improper-neutralization-of-special-elements-used-in-a-com
description: "CWE-77 — Improper Neutralization of Special Elements used in a Command. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-77 — Improper Neutralization of Special Elements used in a Command

**ID:** CWE-77  ·  **Category:** cwe  ·  **Tags:** cwe, class, neutralization, special, elements, used, command

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product constructs all or part of a command using externally-influenced input from an upstream component, but it does not neutralize or incorrectly neutralizes special elements that could modify the intended command when it is sent to a downstream component.

### Extended description

Many protocols and products have their own custom command language. While OS or shell command strings are frequently discovered and targeted, developers may not realize that these other command languages might also be vulnerable to attacks.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Command injection vulnerabilities typically occur when: Data enters the application from an untrusted source. The data is part of a string that is executed as a command by the application.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Alternate terms**

- **TERM** Command injection · **DESCRIPTION** an attack-oriented phrase for this weakness. Note: often used when OS command injection (CWE-78) was intended.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** If a malicious user injects a character (such as a semi-colon) that delimits the end of one command and the beginning of another, it may be possible to then insert an entirely new and unrelated command that was not intended to be executed. This gives an attacker a privilege or capability that they would not otherwise have.

### Observed examples

- **REFERENCE** CVE-2026-27806 · **DESCRIPTION** Device management product allows injection of Tcl/expect commands · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-27806
- **REFERENCE** CVE-2022-1509 · **DESCRIPTION** injection of sed script syntax (sed injection) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-1509
- **REFERENCE** CVE-2024-5184 · **DESCRIPTION** ML-based email analysis product uses an API service that allows a malicious user to inject a direct prompt and take over the service logic, forcing it to leak the standard hard-coded system prompts and/or execute unwanted prompts to leak sensitive data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-5184
- **REFERENCE** CVE-2020-11698 · **DESCRIPTION** anti-spam product allows injection of SNMP commands into configuration file · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-11698
- **REFERENCE** CVE-2019-1292

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** If at all possible, use library calls rather than external processes to recreate the desired functionality.
- **PHASE** Implementation · **DESCRIPTION** If possible, ensure that all external commands called from the program are statically created.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outrigh

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:74:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:74:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 136 15 183 248 40 43 75 76

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Command Injection
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Command injection
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A2 · **ENTRY NAME** Injection Flaws · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A6 · **ENTRY NAME** Injection Flaws · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** 

## Notes

::TYPE:Terminology:NOTE:The command injection phrase carries different meanings, either as an attack or as a technical impact. The most common usage of command injection refers to the more-accurate OS command injection (CWE-78), but there are many command languages. In vulnerability-focused analysis, the phrase may refer to any situation in which the adversary can execute commands of their own choosing, i.e., the focus is on the risk and/or technical impact of exploitation. Many proof-of-concept exploits focus on the ability to execute commands and may emphasize command injection. However, there are dozens of weaknesses that can allow execution of commands. That is, the ability to execute commands could be resultant from another weakness. To some, command injection can include cases in whi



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
