---
name: cwe-220-storage-of-file-with-sensitive-data-under-ftp-root
description: "CWE-220 — Storage of File With Sensitive Data Under FTP Root. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-220 — Storage of File With Sensitive Data Under FTP Root

**ID:** CWE-220  ·  **Category:** cwe  ·  **Tags:** cwe, variant, storage, file, sensitive, data, under, root

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product stores sensitive data under the FTP server root with insufficient access control, which might make it accessible to untrusted parties.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Various Unix FTP servers require a password file that is under the FTP root, due to use of chroot.

**Modes of introduction**

- **PHASE** Operation
- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data

## Remediation

- **PHASE** Implementation System Configuration · **DESCRIPTION** Avoid storing information under the FTP root directory.
- **PHASE** System Configuration · **DESCRIPTION** Access control permissions should be set to prevent reading/writing of sensitive files inside/outside of the FTP directory.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:552:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Sensitive Data Under FTP Root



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
