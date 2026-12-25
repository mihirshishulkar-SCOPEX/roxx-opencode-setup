---
name: cwe-281-improper-preservation-of-permissions
description: "CWE-281 — Improper Preservation of Permissions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-281 — Improper Preservation of Permissions

**ID:** CWE-281  ·  **Category:** cwe  ·  **Tags:** cwe, base, preservation, permissions

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not preserve permissions or incorrectly preserves permissions when copying, restoring, or sharing objects, which can cause them to have less restrictive permissions than intended.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2002-2323 · **DESCRIPTION** Incorrect ACLs used when restoring backups from directories that use symbolic links. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2323
- **REFERENCE** CVE-2001-1515 · **DESCRIPTION** Automatic modification of permissions inherited from another file system. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1515
- **REFERENCE** CVE-2005-1920 · **DESCRIPTION** Permissions on backup file are created with defaults, possibly less secure than original file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1920
- **REFERENCE** CVE-2001-0195 · **DESCRIPTION** File is made world-readable when being cloned. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0195

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:732:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:732:VIEW ID:1003:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Permission preservation failure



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
