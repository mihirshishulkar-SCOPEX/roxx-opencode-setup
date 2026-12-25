---
name: cwe-62-unix-hard-link
description: "CWE-62 — UNIX Hard Link. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-62 — UNIX Hard Link

**ID:** CWE-62  ·  **Category:** cwe  ·  **Tags:** cwe, variant, unix, hard, link

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product, when opening a file or directory, does not sufficiently account for when the name is associated with a hard link to a target that is outside of the intended control sphere. This could allow an attacker to cause the product to operate on unauthorized files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Unix · **OPERATING SYSTEM PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **NOTE** An attacker can escalate their privileges if a file used by a privileged program is replaced with a hard link to a sensitive file (e.g. /etc/passwd). When the process opens the file, the attacker can assume the privileges of that process.

### Observed examples

- **REFERENCE** CVE-2001-1494 · **DESCRIPTION** Hard link attack, file overwrite; interesting because program checks against soft links · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1494
- **REFERENCE** CVE-2002-0793 · **DESCRIPTION** Hard link and possibly symbolic link following vulnerabilities in embedded operating system allow local users to overwrite arbitrary files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0793
- **REFERENCE** CVE-2003-0578 · **DESCRIPTION** Server creates hard links and unlinks files as root, which allows local users to gain privileges by deleting and overwriting arbitrary files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0578
- **REFERENCE** CVE-1999-0783 · **DESCRIPTION** Operating system allows local users to conduct a denial of service by creating a hard link from a device special file to a file on an NFS file system. · **LINK** ht

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Follow the principle of least privilege when assigning access rights to entities in a software system. Denying access to a file can prevent an attacker from replacing that file with a link to a sensitive file. Ensure good compartmentalization in the system to provide protected areas that can be trusted.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:59:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** UNIX hard link
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO05-C · **ENTRY NAME** Identify files using multiple file attributes
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP18 · **ENTRY NAME** Link in resource name resolution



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
