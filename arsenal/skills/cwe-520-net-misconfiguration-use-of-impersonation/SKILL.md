---
name: cwe-520-net-misconfiguration-use-of-impersonation
description: "CWE-520 — .NET Misconfiguration: Use of Impersonation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-520 — .NET Misconfiguration: Use of Impersonation

**ID:** CWE-520  ·  **Category:** cwe  ·  **Tags:** cwe, variant, misconfiguration, impersonation

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Allowing a .NET application to run at potentially escalated levels of access to the underlying operating and file systems can be dangerous and result in various forms of attacks.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** ASP.NET · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** VB.NET · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- .NET server applications can optionally execute using the identity of the user authenticated to the client. The intention of this functionality is to bypass authentication and access control checks within the .NET application code. Authentication is done by the underlying web server (Microsoft Internet Information Service IIS), which passes the authenticated token, or unauthenticated anonymous token, to the .NET application. Using the token to impersonate the client, the application then relies on the settings within the NTFS directories and files to control access. Impersonation enables the application, on the server running the .NET application, to both execute code and access resources in the context of the authenticated and authorized user.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity

## Remediation

- **PHASE** Operation · **DESCRIPTION** Run the application with limited privilege to the underlying operating and file system.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:266:VIEW ID:1000:ORDINAL:Primary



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
