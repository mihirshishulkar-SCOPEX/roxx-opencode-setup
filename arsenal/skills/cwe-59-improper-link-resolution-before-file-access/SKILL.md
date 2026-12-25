---
name: cwe-59-improper-link-resolution-before-file-access
description: "CWE-59 — Improper Link Resolution Before File Access. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-59 — Improper Link Resolution Before File Access

**ID:** CWE-59  ·  **Category:** cwe  ·  **Tags:** cwe, base, link, resolution, before, file, access

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product attempts to access a file based on the filename, but it does not properly prevent that filename from identifying a link or shortcut that resolves to an unintended resource.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Windows · **OPERATING SYSTEM PREVALENCE** Sometimes
- **OPERATING SYSTEM CLASS** Unix · **OPERATING SYSTEM PREVALENCE** Often
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Soft links are a UNIX term that is synonymous with simple shortcuts on Windows-based platforms.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** insecure temporary file · **DESCRIPTION** Some people use the phrase insecure temporary file when referring to a link following weakness, but other weaknesses can produce insecure temporary files without any symlink involvement at all.
- **TERM** Zip Slip · **DESCRIPTION** Zip slip is an attack that uses file archives (e.g., ZIP, tar, rar, etc.) that contain filenames with path traversal sequences that cause the files to be written outside of the directory under which the archive is expected to be extracted [REF-1282]. It is most commonly used for relative path traversal (CWE-23) and link following (CWE-59).
- **TERM** Link Following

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Access Control · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker may be able to traverse the file system to unintended locations and read or overwrite the contents of unexpected files. If the files are used for a security mechanism then an attacker may be able to bypass the mechanism.
- **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Windows simple shortcuts, sometimes referred to as soft links, can be exploited remotely since a .LNK file can be uploaded like a normal file. This can enable remote execution.

### Observed examples

- **REFERENCE** CVE-1999-1386 · **DESCRIPTION** Some versions of Perl follow symbolic links when running with the -e option, which allows local users to overwrite arbitrary files via a symlink attack. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1386
- **REFERENCE** CVE-2000-1178 · **DESCRIPTION** Text editor follows symbolic links when creating a rescue copy during an abnormal exit, which allows local users to overwrite the files of other users. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1178
- **REFERENCE** CVE-2004-0217 · **DESCRIPTION** Antivirus update allows local users to create or append to arbitrary files via a symlink attack on a logfile. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0217
- **REFERENCE** CVE-2003-0517 · **DESCRIPTION** Symlink attack allows local users to overwrite files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0517
- **REF

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Follow the principle of least privilege when assigning access rights to entities in a software system. Denying access to a file can prevent an attacker from replacing that file with a link to a sensitive file. Ensure good compartmentalization in the system to provide protected areas that can be trusted.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:706:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:706:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 132 17 35 76

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Link Following
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO02-C · **ENTRY NAME** Canonicalize path names originating from untrusted sources
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS01-C · **ENTRY NAME** Check for the existence of links when dealing with files
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** FIO01-PL · **ENTRY NAME** Do not operate on files that can be modified by untrusted users · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP18 · **ENT

## Notes

::TYPE:Theoretical:NOTE:Link following vulnerabilities are Multi-factor Vulnerabilities (MFV). They are the combination of multiple elements: file or directory permissions, filename predictability, race conditions, and in some cases, a design limitation in which there is no mechanism for performing atomic file creation operations. Some potential factors are race conditions, permissions, and predictability.::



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
