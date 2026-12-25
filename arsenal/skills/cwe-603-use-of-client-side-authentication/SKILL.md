---
name: cwe-603-use-of-client-side-authentication
description: "CWE-603 — Use of Client-Side Authentication. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-603 — Use of Client-Side Authentication

**ID:** CWE-603  ·  **Category:** cwe  ·  **Tags:** cwe, base, client, side, authentication

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A client/server product performs authentication within client code but not in server code, allowing server-side authentication to be bypassed via a modified client that omits the authentication check.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Client-side authentication is extremely weak and may be breached easily. An attacker may read the source code or otherwise reverse-engineer the authentication mechanism, then modify the client or otherwise to access parts of the application that would otherwise be protected.

### Observed examples

- **REFERENCE** CVE-2022-33139 · **DESCRIPTION** SCADA system only uses client-side authentication, allowing adversaries to impersonate other users. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-33139
- **REFERENCE** CVE-2006-0230 · **DESCRIPTION** Client-side check for a password allows access to a server using crafted XML requests from a modified client. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-0230

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Do not rely on client side data. Always perform server side authentication.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:602:VIEW ID:1000 NATURE:PeerOf:CWE ID:300:VIEW ID:1000 NATURE:PeerOf:CWE ID:656:VIEW ID:1000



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
