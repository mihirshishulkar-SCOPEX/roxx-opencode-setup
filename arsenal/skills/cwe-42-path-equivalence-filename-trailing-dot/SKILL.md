---
name: cwe-42-path-equivalence-filename-trailing-dot
description: "CWE-42 — Path Equivalence: 'filename.' (Trailing Dot). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-42 — Path Equivalence: 'filename.' (Trailing Dot)

**ID:** CWE-42  ·  **Category:** cwe  ·  **Tags:** cwe, variant, path, equivalence, filename, trailing

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product accepts path input in the form of trailing dot ('filedir.') without appropriate validation, which can lead to ambiguous path resolution and allow an attacker to traverse the file system to unintended locations or access arbitrary files.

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

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2000-1114 · **DESCRIPTION** Source code disclosure using trailing dot · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1114
- **REFERENCE** CVE-2002-1986 · **DESCRIPTION** Source code disclosure using trailing dot · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1986
- **REFERENCE** CVE-2004-2213 · **DESCRIPTION** Source code disclosure using trailing dot (CWE-42) or trailing encoded space %20 (CWE-46) · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2213
- **REFERENCE** CVE-2005-3293 · **DESCRIPTION** Source code disclosure using trailing null (CWE-158) or trailing dot (CWE-42). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3293
- **REFERENCE** CVE-2004-0061 · **DESCRIPTION** Bypass directory access restrictions using trailing dot in URL · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0061
- **REFERENCE** CVE-2000-1133 · **DESCRIPTION** Bypass

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:41:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:162:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Trailing Dot - 'filedir.'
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
