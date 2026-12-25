---
name: cwe-20-improper-input-validation
description: "CWE-20 — Improper Input Validation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-20 — Improper Input Validation

**ID:** CWE-20  ·  **Category:** cwe  ·  **Tags:** cwe, class, input, validation

**Abstraction:** Class · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product receives input or data, but it does not validate or incorrectly validates that the input has the properties that are required to process the data safely and correctly.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic. If a programmer believes that an attacker cannot modify certain inputs, then the programmer might not perform any input validation at all. For example, in web applications, many programmers believe that cookies and hidden form fields can not be modified from a web browser (CWE-472), although they can be altered using a proxy or a custom program. In a client-server architecture, the programmer might assume that client-side security checks cannot be bypassed, even when a custom client could be written that skips those checks (CWE-602).

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Some instances of improper input validation can be detected using automated static analysis. A static analysis tool might allow the user to specify which application-specific methods or functions perform input validation; the tool might also have built-in knowledge of validation frameworks such as Struts. The tool may then suppress or de-prioritize any associated warnings. This allows the analyst to focus on areas of the software in which input validation does not appear to be present. Except in the cases described in the previous paragraph, automated static analysis might not be able to recognize when proper input validation is being performed, leading to false positives - i.e., warnings that do not have any security consequences or require any code changes.
- **METHOD** Manual Static Analysis · **DESCRIPTION** When custom input validation is required, such as when enforcing business rules, manual analysis is necessary to ensure that the validation is properly implemented.
- **METHOD** Fuzzing · **DESCRIPTION** Fuzzing techniques can be useful for detecting input validation errors. When unexpected inputs are provided to the 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **NOTE** An attacker could provide unexpected values and cause a program crash or arbitrary control of resource allocation, leading to excessive consumption of resources such as memory and CPU.
- **SCOPE** Confidentiality · **IMPACT** Read Memory · **IMPACT** Read Files or Directories · **NOTE** An attacker could read confidential data if they are able to control resource references.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** An attacker could use malicious input to modify data or possibly alter control flow in unexpected ways, including arbitrary command execution.

### Observed examples

- **REFERENCE** CVE-2024-37032 · **DESCRIPTION** Large language model (LLM) management tool does not validate the format of a digest value (CWE-1287) from a private, untrusted model registry, enabling relative path traversal (CWE-23), a.k.a. Probllama · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-37032
- **REFERENCE** CVE-2022-45918 · **DESCRIPTION** Chain: a learning management tool debugger uses external input to locate previous session logs (CWE-73) and does not properly validate the given path (CWE-20), allowing for filesystem path traversal using ../ sequences (CWE-24) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-45918
- **REFERENCE** CVE-2021-30860 · **DESCRIPTION** Chain: improper input validation (CWE-20) leads to integer overflow (CWE-190) in mobile OS, as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-30860
- **REFERENCE*

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** Consider using language-theoretic security (LangSec) techniques that characterize inputs using a formal language and build recognizers for that language. This effectively requires parsing to be a distinct layer that effectively enforces a boundary between raw input and internal data representations, instead of allowing parser code to be scattered throughout the program, where it could be subject to errors or inconsistencies that create weaknesses. [REF-1109] [REF-1110] [REF-1111]
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use an input validation framework such as Struts or the OWASP ESAPI Validation API. Note that using a framework does not automatically address all input validation problems; be mindful of weaknesses that could arise from misusing the framework itself (CWE-1173).
- **PHASE** Architecture and Design Implementation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** Understand all the potential areas where untrusted inputs can enter the product, including but not limited to: parameters or arguments, cookies, anything read from the network, environment variables, reverse DNS lookups, query results, request headers, URL components, e-mail, files, filenames, databases, and any external systems that provide data to the application. Remember that such inputs may be obtained indirectly through API calls.
- **PHASE** Imp

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:707:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:1478:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:22:VIEW ID:1000 NATURE:CanPrecede:CWE ID:41:VIEW ID:1000 NATURE:CanPrecede:CWE ID:74:VIEW ID:1000 NATURE:CanPrecede:CWE ID:119:VIEW ID:1000 NATURE:CanPrecede:CWE ID:770:VIEW ID:1000

**Related attack patterns (CAPEC):** 10 101 104 108 109 110 120 13 135 136 14 153 182 209 22 23 230 231 24 250 261 267 28 3 31 42 43 45 46 47 473 52 53 588 63 64 664 67 7 71 72 73 78 79 8 80 81 83 85 88 9

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Input validation and representation
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ERR07-C · **ENTRY NAME** Prefer functions that support error checking over equivalent functions that don't
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO30-C · **ENTRY NAME** Exclude user input from format strings · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ME

## Notes

::TYPE:Relationship:NOTE:CWE-116 and CWE-20 have a close association because, depending on the nature of the structured message, proper input validation can indirectly prevent special characters from changing the meaning of a structured message. For example, by validating that a numeric ID field should only contain the 0-9 characters, the programmer effectively prevents injection attacks. Multiple techniques exist to transform potentially dangerous input into something safe, which is different than validation, which is a technique to check if an input is already safe. CWE users need to be cautious during root cause analysis to ensure that an issue is truly an input-validation problem.::TYPE:Maintenance:NOTE:As of 2020, this entry is used more often than preferred, and it is a source of fre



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
