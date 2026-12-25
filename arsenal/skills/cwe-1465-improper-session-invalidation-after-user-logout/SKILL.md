---
name: cwe-1465-improper-session-invalidation-after-user-logout
description: "CWE-1465 — Improper Session Invalidation after User Logout. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1465 — Improper Session Invalidation after User Logout

**ID:** CWE-1465  ·  **Category:** cwe  ·  **Tags:** cwe, variant, session, invalidation, after, user, logout

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product provides a logout functionality or otherwise attempts to end an active session for a user, but it does not properly invalidate the session upon logout.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Client Server · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Authentication · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Failure to invalidate a session on log out allows an adversary who has compromised the session more time to take action on the compromised session than is necessary.

### Observed examples

- **REFERENCE** CVE-2026-105690 · **DESCRIPTION** Chain: auth-token was cleared on the browser after logout (CWE-602), but not revoked on the server-side (CWE-1465) · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-105690
- **REFERENCE** CVE-2019-12421 · **DESCRIPTION** Chain: log out invalidated the session on the client side (CWE-602), but not the server side (CWE-1465) · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-12421

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that user sessions are invalidated on the server-side after a client logs out or attempts to end their session. It is important that the server-side handles all session invalidation - including multiple tabs or windows, such as within a web browser - and does not rely on the client to remove or delete a session due to the possibility of adversaries capturing session identifiers or cookies for later reuse.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1464:VIEW ID:1000:ORDINAL:Primary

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
