---
name: cwe-287-improper-authentication
description: "CWE-287 — Improper Authentication. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-287 — Improper Authentication

**ID:** CWE-287  ·  **Category:** cwe  ·  **Tags:** cwe, class, authentication

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

When an actor claims to have a given identity, the product does not prove or insufficiently proves that the claim is correct.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Functional areas**

- Authentication

**Alternate terms**

- **TERM** authentification · **DESCRIPTION** An alternate term is authentification, which appears to be most commonly used by people from non-English-speaking countries.
- **TERM** AuthN · **DESCRIPTION** AuthN is typically used as an abbreviation of authentication within the web application security community. It is also distinct from AuthZ, which is an abbreviation of authorization. The use of Auth as an abbreviation is discouraged, since it could be used for either authentication or authorization.
- **TERM** AuthC · **DESCRIPTION** AuthC is used as an abbreviation of authentication, but it appears to used less frequently than AuthN.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis is useful for detecting certain types of authentication. A tool may be able to analyze related configuration files, such as .htaccess in Apache web servers, or detect the usage of commonly-used authentication libraries. Generally, automated static analysis tools have difficulty detecting custom authentication schemes. In addition, the software's design may include some functionality that is accessible to any user and does not require an established identity; an automated technique that detects the absence of authentication may report false positives. · **EFFECTIVENESS** Limited
- **METHOD** Manual Static Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. Manual static analysis is useful for evaluating the correctness of custom authentication mechanisms. · **EFFECTIVENESS** High
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detectio

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** This weakness can lead to the exposure of resources or functionality to unintended actors, possibly providing attackers with sensitive information or even execute arbitrary code.

### Observed examples

- **REFERENCE** CVE-2024-11680 · **DESCRIPTION** File-sharing PHP product does not check if user is logged in during requests for PHP library files under an includes/ directory, allowing configuration changes, code execution, and other impacts. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-11680
- **REFERENCE** CVE-2022-35248 · **DESCRIPTION** Chat application skips validation when Central Authentication Service (CAS) is enabled, effectively removing the second factor from two-factor authentication · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-35248
- **REFERENCE** CVE-2022-36436 · **DESCRIPTION** Python-based authentication proxy does not enforce password authentication during the initial handshake, allowing the client to bypass authentication by specifying a 'None' authentication type. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-36436
- **REFERENCE** CVE-2022-300

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use an authentication framework or library such as the OWASP ESAPI Authentication feature.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:284:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 114 115 151 194 22 57 593 633 650 94

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Authentication Error
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A7 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 1 · **ENTRY NAME** Insufficient Authentication
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 1.1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Par

## Notes

::TYPE:Relationship:NOTE:This can be resultant from SQL injection vulnerabilities and other issues.::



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
