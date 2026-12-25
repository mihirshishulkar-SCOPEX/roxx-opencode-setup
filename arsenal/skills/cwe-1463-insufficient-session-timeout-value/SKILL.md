---
name: cwe-1463-insufficient-session-timeout-value
description: "CWE-1463 — Insufficient Session Timeout Value. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1463 — Insufficient Session Timeout Value

**ID:** CWE-1463  ·  **Category:** cwe  ·  **Tags:** cwe, base, session, timeout, value

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product establishes an authenticated user session, but it does not properly set a timeout for the session. That is, the timeout is set to an excessively large value or is not set at all.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Client Server · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Session Management

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Integrity · **IMPACT** Gain Privileges or Assume Identity · **NOTE** This weakness may improve the likely success of certain attacks. For example, an attacker may intercept a session ID, possibly via a network sniffer or Cross-site Scripting attack. Although short session expiration times do not help if a stolen token is immediately used, they will protect against ongoing replaying of the session ID. In another scenario, a user might access a web site from a shared computer (such as at a library, Internet cafe, or open work environment), but forget to close the pages before leaving. A long expiration could allow an attacker to use the browser's back button to access web pages previously accessed by the victim.

### Observed examples

- **REFERENCE** CVE-2026-107275 · **DESCRIPTION** Bad JWT expiration · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-107275
- **REFERENCE** CVE-2025-46344 · **DESCRIPTION** JavaScript SDK does not set an expiration time for JWE tokens related to a session · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-46344
- **REFERENCE** CVE-2024-8888 · **DESCRIPTION** Web interface for a power quality analyzer uses tokens without an expiration date · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-8888
- **REFERENCE** CVE-2024-35206 · **DESCRIPTION** network traffic analyzer for PROFINET networks does not expire sessions · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-35206
- **REFERENCE** CVE-2024-27782 · **DESCRIPTION** AI/ML monitor for IT operations allows re-use of old session tokens due to insufficient session expiration · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-277

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that user sessions have appropriate absolute timeouts set. The industry standard is between 4 and 8 hours for an absolute timeout [REF-1540].
- **PHASE** Implementation · **DESCRIPTION** Ensure that user sessions have appropriate inactivity timeouts set. 2 to 5 minutes is recommended for high-value applications, and 15-30 minutes for low-risk applications [REF-1540].
- **PHASE** Implementation · **DESCRIPTION** If using an authentication token for a user session, ensure that the token lifetime is configured based on the recommended best practices from the token provider [REF-1563]. There are situations using authentication tokens such as a JWT (Java Web Token) in which the server-side does not handle session timeouts and trusts the values directly from the token. In this case, it is important that the timeout value is set correctly for the token that is granted.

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
