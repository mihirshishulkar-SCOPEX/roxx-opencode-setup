---
name: cwe-37-path-traversal-absolute-pathname-here
description: "CWE-37 — Path Traversal: '/absolute/pathname/here'. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-37 — Path Traversal: '/absolute/pathname/here'

**ID:** CWE-37  ·  **Category:** cwe  ·  **Tags:** cwe, variant, path, traversal, absolute, pathname, here

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product accepts input in the form of a slash absolute path ('/absolute/pathname/here') without appropriate neutralization.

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

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **NOTE** An attacker can traverse the file system to unintended locations to read or modify arbitrary files.

### Observed examples

- **REFERENCE** CVE-2002-1345 · **DESCRIPTION** Multiple FTP clients write arbitrary files via absolute paths in server responses · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1345
- **REFERENCE** CVE-2001-1269 · **DESCRIPTION** ZIP file extractor allows full path · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1269
- **REFERENCE** CVE-2002-1818 · **DESCRIPTION** Path traversal using absolute pathname · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1818
- **REFERENCE** CVE-2002-1913 · **DESCRIPTION** Path traversal using absolute pathname · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1913
- **REFERENCE** CVE-2005-2147 · **DESCRIPTION** Path traversal using absolute pathname · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2147
- **REFERENCE** CVE-2000-0614 · **DESCRIPTION** Arbitrary files may be overwritten via compressed attachments that specify absolute pat

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright. When validating filenames, use stringent allowlists that limit the character set to be used. If feasible, only allow a single . character in the filename to avoid weaknesses such as CWE-23, and exclude directory separators such as / to avoid CWE-36. Use a list of allowable file extensions, which wi

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:36:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:160:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** /absolute/pathname/here
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO05-C · **ENTRY NAME** Identify files using multiple file attributes
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP16 · **ENTRY NAME** Path Traversal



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
