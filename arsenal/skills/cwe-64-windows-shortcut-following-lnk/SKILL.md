---
name: cwe-64-windows-shortcut-following-lnk
description: "CWE-64 — Windows Shortcut Following (.LNK). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-64 — Windows Shortcut Following (.LNK)

**ID:** CWE-64  ·  **Category:** cwe  ·  **Tags:** cwe, variant, windows, shortcut, following

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product, when opening a file or directory, does not sufficiently handle when the file is a Windows shortcut (.LNK) whose target is outside of the intended control sphere. This could allow an attacker to cause the product to operate on unauthorized files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Windows · **OPERATING SYSTEM PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Operation

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Windows symbolic link following
- **TERM** symlink

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **NOTE** The shortcut (file with the .lnk extension) can permit an attacker to read/write a file that they originally did not have permissions to access.

### Observed examples

- **REFERENCE** CVE-2019-19793 · **DESCRIPTION** network access control service executes program with high privileges and allows symlink to invoke another executable or perform DLL injection. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-19793
- **REFERENCE** CVE-2000-0342 · **DESCRIPTION** Mail client allows remote attackers to bypass the user warning for executable attachments such as .exe, .com, and .bat by using a .lnk file that refers to the attachment, aka Stealth Attachment. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0342
- **REFERENCE** CVE-2001-1042 · **DESCRIPTION** FTP server allows remote attackers to read arbitrary files and directories by uploading a .lnk (link) file that points to the target file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1042
- **REFERENCE** CVE-2001-1043 · **DESCRIPTION** FTP server allows remote attackers to read arbitrary fi

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Follow the principle of least privilege when assigning access rights to entities in a software system. Denying access to a file can prevent an attacker from replacing that file with a link to a sensitive file. Ensure good compartmentalization in the system to provide protected areas that can be trusted.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:59:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Windows Shortcut Following (.LNK)
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO05-C · **ENTRY NAME** Identify files using multiple file attributes
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP18 · **ENTRY NAME** Link in resource name resolution

## Notes

::TYPE:Research Gap:NOTE:Under-studied. Windows .LNK files are more portable than Unix symlinks and have been used in remote exploits. Some Windows API's will access LNK's as if they are regular files, so one would expect that they would be reported more frequently.::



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
