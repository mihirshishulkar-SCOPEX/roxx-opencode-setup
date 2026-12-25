---
name: cwe-1464-improper-session-invalidation
description: "CWE-1464 — Improper Session Invalidation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1464 — Improper Session Invalidation

**ID:** CWE-1464  ·  **Category:** cwe  ·  **Tags:** cwe, base, session, invalidation

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product establishes a session for an authenticated user, but it does not properly invalidate or terminate the session when it is required.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Client Server · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Detection methods

- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** Ensure that application testing includes scenarios that are intended to lead to session invalidation and verify that the session can no longer be used.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2021-38869 · **DESCRIPTION** Session was not invalidated after inactivity · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-38869
- **REFERENCE** CVE-2019-5638 · **DESCRIPTION** Session not invalidated after security relevant account change · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-5638

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that user sessions are invalidated on the server-side for all possible security related events relevant to the application. It is important that the server-side handles all session invalidation and does not rely on the client to remove or delete a session, due to the possibility of adversaries capturing session identifiers or cookies for later reuse.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1462:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 47 · **ENTRY NAME** Insufficient Session Expiration

## Notes

::TYPE:Maintenance:NOTE:This entry was created in CWE 5.0 to address known gaps in CWE coverage. It is not as complete as other new entries that were published in recent years. The CWE Team plans to work with the CWE community to make this entry more complete in later 5.x releases.::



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
