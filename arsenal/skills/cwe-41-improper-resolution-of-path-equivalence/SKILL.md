---
name: cwe-41-improper-resolution-of-path-equivalence
description: "CWE-41 — Improper Resolution of Path Equivalence. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-41 — Improper Resolution of Path Equivalence

**ID:** CWE-41  ·  **Category:** cwe  ·  **Tags:** cwe, base, resolution, path, equivalence

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product is vulnerable to file system contents disclosure through path equivalence. Path equivalence involves the use of special characters in file and directory names. The associated manipulations are intended to generate multiple names for the same object.

### Extended description

Path equivalence is usually employed in order to circumvent access controls expressed using an incomplete set of file name or file path representations. This is different from path traversal, wherein the manipulations are performed to generate a name for a different object.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

## Detection methods

- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Bytecode Weakness Analysis - including disassembler + source code weakness analysis · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Binary / Bytecode disassembler - then use manual analysis for vulnerabilities & anomalies · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Automated Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Web Application Scanner Web Services Scanner Database Scanners · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Fuzz Tester Framework-based Fuzzer · **EFFECTIVENESS** SOAR Partial
- **ME

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Access Control · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker may be able to traverse the file system to unintended locations and read or overwrite the contents of unexpected files. If the files are used for a security mechanism than an attacker may be able to bypass the mechanism.

### Observed examples

- **REFERENCE** CVE-2000-1114 · **DESCRIPTION** Source code disclosure using trailing dot · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1114
- **REFERENCE** CVE-2002-1986 · **DESCRIPTION** Source code disclosure using trailing dot · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1986
- **REFERENCE** CVE-2004-2213 · **DESCRIPTION** Source code disclosure using trailing dot (CWE-42) or trailing encoded space %20 (CWE-46) · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2213
- **REFERENCE** CVE-2005-3293 · **DESCRIPTION** Source code disclosure using trailing null (CWE-158) or trailing dot (CWE-42). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3293
- **REFERENCE** CVE-2004-0061 · **DESCRIPTION** Bypass directory access restrictions using trailing dot in URL · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0061
- **REFERENCE** CVE-2000-1133 · **DESCRIPTION** Bypass

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright.
- **PHASE** Implementation · **STRATEGY** Output Encoding · **DESCRIPTION** Use and specify an output encoding that can be handled by the downstream component that is reading the output. Common encodings include ISO-8859-1, UTF-7, and UTF-8. When an encoding is not specified, a downstream component

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:706:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:863:VIEW ID:1000 NATURE:CanPrecede:CWE ID:1390:VIEW ID:1000

**Related attack patterns (CAPEC):** 3

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Path Equivalence
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO02-C · **ENTRY NAME** Canonicalize path names originating from untrusted sources

## Notes

::TYPE:Relationship:NOTE:Some of these manipulations could be effective in path traversal issues, too.::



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
