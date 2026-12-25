---
name: cwe-200-exposure-of-sensitive-information-to-an-unauthorized-act
description: "CWE-200 — Exposure of Sensitive Information to an Unauthorized Actor. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-200 — Exposure of Sensitive Information to an Unauthorized Actor

**ID:** CWE-200  ·  **Category:** cwe  ·  **Tags:** cwe, class, exposure, sensitive, information, unauthorized, actor

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product exposes sensitive information to an actor that is not explicitly authorized to have access to that information.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Alternate terms**

- **TERM** Information Disclosure · **DESCRIPTION** This term is frequently used in vulnerability advisories to describe a consequence or technical impact, for any vulnerability that has a loss of confidentiality. Often, CWE-200 can be misused to represent the loss of confidentiality, even when the mistake - i.e., the weakness - is not directly related to the mishandling of the information itself, such as an out-of-bounds read that accesses sensitive memory contents; here, the out-of-bounds read is the primary weakness, not the disclosure of the memory. In addition, this phrase is also used frequently in policies and legal documents, but it does not refer to any disclosure of security-relevant information.
- **TERM** Information Leak · **DESCRIPTION** This is a frequently used term, however the leak term has multiple uses within security. In some cases it deals with the accidental exposu

## Detection methods

- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Inter-application Flow Analysis · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Automated Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Web Application Scanner Web Services Scanner Database Scanners · **EFFECTIVENESS** High
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Fuzz Tester Framework-based Fuzzer Automated Monitored Execution Monitored Virtual Environment - run potentially malicious code in sandbox / wrapper / virtual machine, see if it does anything suspicious · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be use

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data

### Observed examples

- **REFERENCE** CVE-2022-31162 · **DESCRIPTION** Rust library leaks Oauth client details in application debug logs · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-31162
- **REFERENCE** CVE-2021-25476 · **DESCRIPTION** Digital Rights Management (DRM) capability for mobile platform leaks pointer information, simplifying ASLR bypass · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-25476
- **REFERENCE** CVE-2001-1483 · **DESCRIPTION** Enumeration of valid usernames based on inconsistent responses · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1483
- **REFERENCE** CVE-2001-1528 · **DESCRIPTION** Account number enumeration via inconsistent responses. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1528
- **REFERENCE** CVE-2004-2150 · **DESCRIPTION** User enumeration via discrepancies in error messages. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2150
- **REFERENCE*

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:668:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 116 13 169 22 224 285 287 290 291 292 293 294 295 296 297 298 299 300 301 302 303 304 305 306 307 308 309 310 312 313 317 318 319 320 321 322 323 324 325 326 327 328 329 330 472 497 508 573 574 575 576 577 59 60 616 643 646 651 79

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Information Leak (information disclosure)
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A6 · **ENTRY NAME** Information Leakage and Improper Error Handling · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 13 · **ENTRY NAME** Information Leakage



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
