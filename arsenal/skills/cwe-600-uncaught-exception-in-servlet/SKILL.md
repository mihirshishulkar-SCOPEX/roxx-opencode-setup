---
name: cwe-600-uncaught-exception-in-servlet
description: "CWE-600 — Uncaught Exception in Servlet. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-600 — Uncaught Exception in Servlet

**ID:** CWE-600  ·  **Category:** cwe  ·  **Tags:** cwe, variant, uncaught, exception, servlet

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The Servlet does not catch all exceptions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Missing Catch Block

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Read Application Data · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** When a Servlet throws an exception, the default error response the Servlet container sends back to the user typically includes debugging information. This information is of great value to an attacker. For example, a stack trace might show the attacker a malformed SQL query string, the type of database being used, and the version of the application container. This information enables the attacker to target known vulnerabilities in these components.

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Implement Exception blocks to handle all types of Exceptions.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:248:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:209:VIEW ID:1000 NATURE:PeerOf:CWE ID:390:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR01-J · **ENTRY NAME** Do not allow exceptions to expose sensitive information
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP4 · **ENTRY NAME** Unchecked Status Condition

## Notes

::TYPE:Maintenance:NOTE:The Missing Catch Block concept is probably broader than just Servlets, but the broader concept is not sufficiently covered in CWE.::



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
