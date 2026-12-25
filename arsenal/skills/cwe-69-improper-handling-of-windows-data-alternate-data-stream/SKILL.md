---
name: cwe-69-improper-handling-of-windows-data-alternate-data-stream
description: "CWE-69 — Improper Handling of Windows ::DATA Alternate Data Stream. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-69 — Improper Handling of Windows ::DATA Alternate Data Stream

**ID:** CWE-69  ·  **Category:** cwe  ·  **Tags:** cwe, variant, handling, windows, data, alternate, stream

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not properly prevent access to, or detect usage of, alternate data streams (ADS).

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Windows · **OPERATING SYSTEM PREVALENCE** Undetermined

**Background**

- Alternate data streams (ADS) were first implemented in the Windows NT operating system to provide compatibility between NTFS and the Macintosh Hierarchical File System (HFS). In HFS, data and resource forks are used to store information about a file. The data fork provides information about the contents of the file while the resource fork stores metadata such as file type.

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- File Processing

**Affected resources**

- System Process
- File or Directory

## Detection methods

- **METHOD** Automated Analysis · **DESCRIPTION** Software tools are capable of finding ADSs on your system.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Non-Repudiation · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Hide Activities · **IMPACT** Other · **NOTE** An attacker can use an ADS to hide information about a file (e.g. size, the name of the process) from a system or file browser tools such as Windows Explorer and 'dir' at the command line utility. Alternately, the attacker might be able to bypass intended access restrictions for the associated data fork.

### Observed examples

- **REFERENCE** CVE-1999-0278 · **DESCRIPTION** In IIS, remote attackers can obtain source code for ASP files by appending
- **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0278
- **REFERENCE** CVE-2000-0927 · **DESCRIPTION** Product does not properly record file sizes if they are stored in alternative data streams, which allows users to bypass quota restrictions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0927

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that the source code correctly parses the filename to read or write to the correct stream.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:66:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 168

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Windows
- DATA alternate data stream

## Notes

::TYPE:Theoretical:NOTE:This and similar problems exist because the same resource can have multiple identifiers that dictate which behavior can be performed on the resource.::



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
