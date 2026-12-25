---
name: cwe-210-self-generated-error-message-containing-sensitive-inform
description: "CWE-210 — Self-generated Error Message Containing Sensitive Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-210 — Self-generated Error Message Containing Sensitive Information

**ID:** CWE-210  ·  **Category:** cwe  ·  **Tags:** cwe, base, self, generated, error, message, containing, sensitive

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product identifies an error condition and creates its own diagnostic or error messages that contain sensitive information.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data

### Observed examples

- **REFERENCE** CVE-2005-1745 · **DESCRIPTION** Infoleak of sensitive information in error message (physical access required). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1745

## Remediation

- **PHASE** Implementation Build and Compilation · **STRATEGY** Compilation or Build Hardening · **DESCRIPTION** Debugging information should not make its way into a production release.
- **PHASE** Implementation Build and Compilation · **STRATEGY** Environment Hardening · **DESCRIPTION** Debugging information should not make its way into a production release.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:209:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Product-Generated Error Message Infoleak
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data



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
