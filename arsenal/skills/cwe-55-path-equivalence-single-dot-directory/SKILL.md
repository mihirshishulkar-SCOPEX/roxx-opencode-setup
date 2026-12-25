---
name: cwe-55-path-equivalence-single-dot-directory
description: "CWE-55 — Path Equivalence: '/./' (Single Dot Directory). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-55 — Path Equivalence: '/./' (Single Dot Directory)

**ID:** CWE-55  ·  **Category:** cwe  ·  **Tags:** cwe, variant, path, equivalence, single, directory

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product accepts path input in the form of single dot directory exploit ('/./') without appropriate validation, which can lead to ambiguous path resolution and allow an attacker to traverse the file system to unintended locations or access arbitrary files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories

### Observed examples

- **REFERENCE** CVE-2024-6091 · **DESCRIPTION** Chain: AI agent platform does not restrict pathnames containing internal /./ sequences (CWE-55), leading to an incomplete denylist (CWE-184) that does not prevent OS command injection (CWE-78) · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-6091
- **REFERENCE** CVE-2000-0004 · **DESCRIPTION** Server allows remote attackers to read source code for executable files by inserting a . (dot) into the URL. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0004
- **REFERENCE** CVE-2002-0304 · **DESCRIPTION** Server allows remote attackers to read password-protected files via a /./ in the HTTP request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0304
- **REFERENCE** CVE-1999-1083 · **DESCRIPTION** Possibly (could be a cleansing error) · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1083
- **REFERENCE** CVE-2004-0815 · **DESCRIP

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Inputs should be decoded and canonicalized to the application's current internal representation before being validated (CWE-180). Make sure that the application does not decode the same input twice (CWE-174). Such errors could be used to bypass allowlist validation schemes by introducing dangerous inputs after they have been checked.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:41:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** /./ (single dot directory)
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
