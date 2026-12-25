---
name: cwe-434-unrestricted-upload-of-file-with-dangerous-type
description: "CWE-434 — Unrestricted Upload of File with Dangerous Type. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-434 — Unrestricted Upload of File with Dangerous Type

**ID:** CWE-434  ·  **Category:** cwe  ·  **Tags:** cwe, base, unrestricted, upload, file, dangerous, type

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product allows the upload or transfer of dangerous file types that are automatically processed within its environment.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** ASP.NET · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Often
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Sometimes
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Unrestricted File Upload · **DESCRIPTION** Used in vulnerability databases and elsewhere, but it is insufficiently precise. The phrase could be interpreted as the lack of restrictions on the size or number of uploaded files, which is a resource consumption issue.

## Detection methods

- **METHOD** Dynamic Analysis with Automated Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Web Application Scanner Web Services Scanner Database Scanners · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Fuzz Tester Framework-based Fuzzer · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Focused Manual Spotcheck - Focused manual analysis of source Manual Source Code Review (not inspections) · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Source code Weakness Analyzer Context-configured Source Code Weakness Analyzer · **EFFECTIVENESS** High
- **METHOD** Architecture or Design Review · **DESCRIP

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Arbitrary code execution is possible if an uploaded file is interpreted and executed as code by the recipient. This is especially true for web-server extensions such as .asp and .php because these file types are often treated as automatically executable, even when file system permissions do not specify execution. For example, in Unix environments, programs typically cannot run unless the execute bit is set, but PHP programs may be executed by the web server without directly invoking them on the operating system.

### Observed examples

- **REFERENCE** CVE-2023-5227 · **DESCRIPTION** PHP-based FAQ management app does not check the MIME type for uploaded images · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-5227
- **REFERENCE** CVE-2001-0901 · **DESCRIPTION** Web-based mail product stores .shtml attachments that could contain SSI · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0901
- **REFERENCE** CVE-2002-1841 · **DESCRIPTION** PHP upload does not restrict file types · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1841
- **REFERENCE** CVE-2005-1868 · **DESCRIPTION** upload and execution of .php file · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1868
- **REFERENCE** CVE-2005-1881 · **DESCRIPTION** upload file with dangerous extension · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1881
- **REFERENCE** CVE-2005-0254 · **DESCRIPTION** program does not restrict file types · **LINK** https://www.c

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Generate a new, unique filename for an uploaded file instead of using the user-supplied filename, so that no external input is used at all.[REF-422] [REF-423]
- **PHASE** Architecture and Design · **STRATEGY** Enforcement by Conversion · **DESCRIPTION** When the set of acceptable objects, such as filenames or URLs, is limited or known, create a mapping from a set of fixed input values (such as numeric IDs) to the actual filenames or URLs, and reject all other inputs.
- **PHASE** Architecture and Design · **DESCRIPTION** Consider storing the uploaded files outside of the web document root entirely. Then, use other mechanisms to deliver the files dynamically. [REF-423]
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:669:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:669:VIEW ID:1003:ORDINAL:Primary NATURE:PeerOf:CWE ID:351:VIEW ID:1000 NATURE:PeerOf:CWE ID:436:VIEW ID:1000 NATURE:PeerOf:CWE ID:430:VIEW ID:1000

**Related attack patterns (CAPEC):** 1

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unrestricted File Upload
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A3 · **ENTRY NAME** Malicious File Execution · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OMG ASCSM · **ENTRY ID** ASCSM-CWE-434

## Notes

::TYPE:Relationship:NOTE:This can have a chaining relationship with incomplete denylist / permissive allowlist errors when the product tries, but fails, to properly limit which types of files are allowed (CWE-183, CWE-184). This can also overlap multiple interpretation errors for intermediaries, e.g. anti-virus products that do not remove or quarantine attachments with certain file extensions that can be processed by client systems.::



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
