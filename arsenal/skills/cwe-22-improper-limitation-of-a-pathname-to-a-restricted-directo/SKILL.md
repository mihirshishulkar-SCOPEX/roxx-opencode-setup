---
name: cwe-22-improper-limitation-of-a-pathname-to-a-restricted-directo
description: "CWE-22 — Improper Limitation of a Pathname to a Restricted Directory. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-22 — Improper Limitation of a Pathname to a Restricted Directory

**ID:** CWE-22  ·  **Category:** cwe  ·  **Tags:** cwe, base, limitation, pathname, restricted, directory

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product uses external input to construct a pathname that is intended to identify a file or directory that is located underneath a restricted parent directory, but the product does not properly neutralize special elements within the pathname that can cause the pathname to resolve to a location that is outside of the restricted directory.

### Extended description

Many file operations are intended to take place within a restricted directory. By using special elements such as .. and / separators, attackers can escape outside of the restricted location to access files or directories that are elsewhere on the system. One of the most common special elements is the ../ sequence, which in most modern operating systems is interpreted as the parent directory of the current location. This is referred to as relative path traversal. Path traversal also covers the use of absolute pathnames such as /usr/local/bin to access unexpected files. This is referred to as absolute path traversal.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Path traversal · **DESCRIPTION** Path traversal is preferred over directory traversal, but both terms are attack-focused.
- **TERM** Directory traversal
- **TERM** Path transversal · **DESCRIPTION** an alternate phrasing of path traversal

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated techniques can find areas where path traversal weaknesses exist. However, tuning or customization may be required to remove or de-prioritize path-traversal problems that are only exploitable by the product's administrator - or other privileged users - and thus potentially valid behavior or, at worst, a bug instead of a vulnerability. · **EFFECTIVENESS** High
- **METHOD** Manual Static Analysis · **DESCRIPTION** Manual white box techniques may be able to provide sufficient code coverage and reduction of false positives if all file access operations can be assessed within limited time constraints. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Cost effective for partial coverage: Binary Weakness Analysis - including disassembler + source code weakness analysis · **EFFECTIVENESS** High
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [RE

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** The attacker may be able to create or overwrite critical files that are used to execute code, such as programs or libraries.
- **SCOPE** Integrity · **IMPACT** Modify Files or Directories · **NOTE** The attacker may be able to overwrite or create critical files, such as programs, libraries, or important data. If the targeted file is used for a security mechanism, then the attacker may be able to bypass that mechanism. For example, appending a new account at the end of a password file may allow an attacker to bypass authentication.
- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **NOTE** The attacker may be able to read the contents of unexpected files and expose sensitive data. If the targeted file is used for a security mechanism, then the attacker may be able to bypass that mechanism. For example, by reading a password file, the attacker could conduct brute force password guessing attacks in order to break into an account on the system.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** The attacke

### Observed examples

- **REFERENCE** CVE-2024-37032 · **DESCRIPTION** Large language model (LLM) management tool does not validate the format of a digest value (CWE-1287) from a private, untrusted model registry, enabling relative path traversal (CWE-23), a.k.a. Probllama · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-37032
- **REFERENCE** CVE-2024-4315 · **DESCRIPTION** Chain: API for text generation using Large Language Models (LLMs) does not include the Windows folder separator in its denylist (CWE-184) when attempting to prevent Local File Inclusion via path traversal (CWE-22), allowing deletion of arbitrary files on Windows systems. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-4315
- **REFERENCE** CVE-2024-0520 · **DESCRIPTION** Product for managing datasets for AI model training and evaluation allows both relative (CWE-23) and absolute (CWE-36) path traversal to overwrite files via the Co

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright. When validating filenames, use stringent allowlists that limit the character set to be used. If feasible, only allow a single . character in the filename to avoid weaknesses such as CWE-23, and exclude directory separators such as / to avoid CWE-36. Use a list of allowable file extensions, which wi

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:706:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:706:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:668:VIEW ID:1000

**Related attack patterns (CAPEC):** 126 64 76 78 79

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Path Traversal
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A4 · **ENTRY NAME** Insecure Direct Object Reference · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A2 · **ENTRY NAME** Broken Access Control · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO02-C · **ENTRY NAME** Canonicalize path names originating from untrusted sources
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** IDS00-PL · **ENTRY NAME** Canonicalize path names before vali

## Notes

::TYPE:Other:NOTE:In many programming languages, the injection of a null byte (the 0 or NUL) may allow an attacker to truncate a generated filename to apply to a wider range of files. For example, the product may add .txt to any pathname, thus limiting the attacker to text files, but a null injection may effectively remove this restriction.::TYPE:Relationship:NOTE:Pathname equivalence can be regarded as a type of canonicalization error.::TYPE:Relationship:NOTE:Some pathname equivalence issues are not directly related to directory traversal, rather are used to bypass security-relevant checks for whether a file/directory can be accessed by the attacker (e.g. a trailing / on a filename could bypass access rules that don't expect a trailing /, causing a server to provide the file when it norma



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
