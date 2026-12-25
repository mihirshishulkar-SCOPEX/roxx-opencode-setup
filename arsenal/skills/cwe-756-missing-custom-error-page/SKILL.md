---
name: cwe-756-missing-custom-error-page
description: "CWE-756 — Missing Custom Error Page. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-756 — Missing Custom Error Page

**ID:** CWE-756  ·  **Category:** cwe  ·  **Tags:** cwe, base, custom, error, page

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not return custom error pages to the user, possibly exposing sensitive information.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Sometimes

**Modes of introduction**

- **PHASE** Installation
- **PHASE** System Configuration
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Attackers can leverage the additional information provided by a default error page to mount attacks targeted on the framework, database, or other resources used by the application.

### Observed examples

- **REFERENCE** CVE-2023-27998 · **DESCRIPTION** analytics platform does not have a custom error page, allowing access to sensitive information · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-27998

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:755:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:209:VIEW ID:1000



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
