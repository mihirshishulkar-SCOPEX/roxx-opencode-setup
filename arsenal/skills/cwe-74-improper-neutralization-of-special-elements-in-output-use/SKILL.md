---
name: cwe-74-improper-neutralization-of-special-elements-in-output-use
description: "CWE-74 — Improper Neutralization of Special Elements in Output Used by a Downstream Component. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-74 — Improper Neutralization of Special Elements in Output Used by a Downstream Component

**ID:** CWE-74  ·  **Category:** cwe  ·  **Tags:** cwe, class, neutralization, special, elements, output, used, downstream

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product constructs all or part of a command, data structure, or record using externally-influenced input from an upstream component, but it does not neutralize or incorrectly neutralizes special elements that could modify how it is parsed or interpreted when it is sent to a downstream component.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Alternate terms**

- **TERM** Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Many injection attacks involve the disclosure of important information -- in terms of both data sensitivity and usefulness in further exploitation.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** In some cases, injectable code controls authentication; this may lead to a remote vulnerability.
- **SCOPE** Other · **IMPACT** Alter Execution Logic · **NOTE** Injection attacks are characterized by the ability to significantly change the flow of a given process, and in some cases, to the execution of arbitrary code.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** Data injection attacks lead to loss of data integrity in nearly all cases as the control-plane data injected is always incidental to data recall or writing.
- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** Often the actions performed by injected control code are unlogged.

### Observed examples

- **REFERENCE** CVE-2024-5184 · **DESCRIPTION** ML-based email analysis product uses an API service that allows a malicious user to inject a direct prompt and take over the service logic, forcing it to leak the standard hard-coded system prompts and/or execute unwanted prompts to leak sensitive data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-5184
- **REFERENCE** CVE-2022-36069 · **DESCRIPTION** Python-based dependency management tool avoids OS command injection when generating Git commands but allows injection of optional arguments with input beginning with a dash (CWE-88), potentially allowing for code execution. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-36069
- **REFERENCE** CVE-1999-0067 · **DESCRIPTION** Canonical example of OS command injection. CGI program does not neutralize | metacharacter when invoking a phonebook program. · **LINK** https://www.cve.org/CVE

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Programming languages and supporting technologies might be chosen which are not subject to these issues.
- **PHASE** Implementation · **DESCRIPTION** Utilize an appropriate mix of allowlist and denylist parsing to filter control-plane syntax from all input.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:707:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 10 101 105 108 120 13 135 14 24 250 267 273 28 3 34 42 43 45 46 47 51 52 53 6 64 67 7 71 72 76 78 79 8 80 83 84 9

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Injection problem ('data' used as something else)
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A6 · **ENTRY NAME** Injection Flaws · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Maintenance:NOTE:For many years, there have been significant subtree overlap challenges between CWE-138 (and descendants) and CWE-74 (and descendants) due to variances in the facets or dimensions of abstraction. Under CWE-138, entries are hierarchically organized around the type of special element that is not neutralized. Under CWE-74, hierarchical organization is around the type of data/command that is affected. This multi-faceted challenge will require extensive research and significant changes that have not been able to be resolved as of CWE 4.19.::TYPE:Other:NOTE:Software or other automated logic has certain assumptions about what constitutes data and control respectively. It is the lack of verification of these assumptions for user-controlled input that leads to injection probl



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
