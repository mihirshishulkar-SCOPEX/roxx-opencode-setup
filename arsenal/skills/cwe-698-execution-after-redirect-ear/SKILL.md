---
name: cwe-698-execution-after-redirect-ear
description: "CWE-698 — Execution After Redirect (EAR). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-698 — Execution After Redirect (EAR)

**ID:** CWE-698  ·  **Category:** cwe  ·  **Tags:** cwe, base, execution, after, redirect

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The web application sends a redirect to another location, but instead of exiting, it executes additional code.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Sometimes

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Redirect Without Exit

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** This issue might not be detected if testing is performed using a web browser, because the browser might obey the redirect and move the user to a different page before the application has produced outputs that indicate something is amiss.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Alter Execution Logic · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** This weakness could affect the control flow of the application and allow execution of untrusted code.

### Observed examples

- **REFERENCE** CVE-2013-1402 · **DESCRIPTION** Execution-after-redirect allows access to application configuration details. · **LINK** https://www.cve.org/CVERecord?id=CVE-2013-1402
- **REFERENCE** CVE-2009-1936 · **DESCRIPTION** Chain: library file sends a redirect if it is directly requested but continues to execute, allowing remote file inclusion and path traversal. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1936
- **REFERENCE** CVE-2007-2713 · **DESCRIPTION** Remote attackers can obtain access to administrator functionality through EAR. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-2713
- **REFERENCE** CVE-2007-4932 · **DESCRIPTION** Remote attackers can obtain access to administrator functionality through EAR. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4932
- **REFERENCE** CVE-2007-5578 · **DESCRIPTION** Bypass of authentication step through EAR. · **LINK

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:705:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:670:VIEW ID:1000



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
