---
name: cwe-67-improper-handling-of-windows-device-names
description: "CWE-67 — Improper Handling of Windows Device Names. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-67 — Improper Handling of Windows Device Names

**ID:** CWE-67  ·  **Category:** cwe  ·  **Tags:** cwe, variant, handling, windows, device, names

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product constructs pathnames from user input, but it does not handle or incorrectly handles a pathname containing a Windows device name such as AUX or CON. This typically leads to denial of service or an information exposure when the application attempts to process the pathname as a regular file.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Windows · **OPERATING SYSTEM PREVALENCE** Undetermined

**Background**

- Historically, there was a bug in the Windows operating system that caused a blue screen of death. Even after that issue was fixed DOS device names continue to be a factor.

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Operation

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Read Application Data · **IMPACT** Other · **NOTE** Not properly handling virtual filenames (e.g. AUX, CON, PRN, COM1, LPT1) can result in different types of vulnerabilities. In some cases an attacker can request a device via injection of a virtual filename in a URL, which may cause an error that leads to a denial of service or an error page that reveals sensitive information. A product that allows device names to bypass filtering runs the risk of an attacker injecting malicious code in a file with the name of a device.

### Observed examples

- **REFERENCE** CVE-2002-0106 · **DESCRIPTION** Server allows remote attackers to cause a denial of service via a series of requests to .JSP files that contain an MS-DOS device name. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0106
- **REFERENCE** CVE-2002-0200 · **DESCRIPTION** Server allows remote attackers to cause a denial of service via an HTTP request for an MS-DOS device name. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0200
- **REFERENCE** CVE-2002-1052 · **DESCRIPTION** Product allows remote attackers to use MS-DOS device names in HTTP requests to cause a denial of service or obtain the physical path of the server. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1052
- **REFERENCE** CVE-2001-0493 · **DESCRIPTION** Server allows remote attackers to cause a denial of service via a URL that contains an MS-DOS device name. · **LINK** https://www.cve.org/CVERec

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Be familiar with the device names in the operating system where your system is deployed. Check input for these device names.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:66:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Windows MS-DOS device names
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO32-C · **ENTRY NAME** Do not perform operations on devices that are only appropriate for files · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** FIO00-J · **ENTRY NAME** Do not operate on files in shared directories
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
