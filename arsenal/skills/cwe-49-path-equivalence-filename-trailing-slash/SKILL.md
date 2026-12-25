---
name: cwe-49-path-equivalence-filename-trailing-slash
description: "CWE-49 — Path Equivalence: 'filename/' (Trailing Slash). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-49 — Path Equivalence: 'filename/' (Trailing Slash)

**ID:** CWE-49  ·  **Category:** cwe  ·  **Tags:** cwe, variant, path, equivalence, filename, trailing, slash

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product accepts path input in the form of trailing slash ('filedir/') without appropriate validation, which can lead to ambiguous path resolution and allow an attacker to traverse the file system to unintended locations or access arbitrary files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories

### Observed examples

- **REFERENCE** CVE-2002-0253 · **DESCRIPTION** Overlaps infoleak · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0253
- **REFERENCE** CVE-2001-0446 · **DESCRIPTION** Application server allows remote attackers to read source code for .jsp files by appending a / to the requested URL. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0446
- **REFERENCE** CVE-2004-0334 · **DESCRIPTION** Bypass Basic Authentication for files using trailing / · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0334
- **REFERENCE** CVE-2001-0893 · **DESCRIPTION** Read sensitive files with trailing / · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0893
- **REFERENCE** CVE-2001-0892 · **DESCRIPTION** Web server allows remote attackers to view sensitive files under the document root (such as .htpasswd) via a GET request with a trailing /. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0892
- *

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:41:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:162:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** filedir/ (trailing slash, trailing /)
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
