---
name: cwe-430-deployment-of-wrong-handler
description: "CWE-430 — Deployment of Wrong Handler. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-430 — Deployment of Wrong Handler

**ID:** CWE-430  ·  **Category:** cwe  ·  **Tags:** cwe, base, deployment, wrong, handler

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The wrong handler is assigned to process an object or request.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This can happen when the product automatically determines the type of the object even if it is contradictory to an explicitly specified type.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** An example of deploying the wrong handler would be calling a servlet to reveal source code of a .JSP file, or

### Observed examples

- **REFERENCE** CVE-2001-0004 · **DESCRIPTION** Source code disclosure via manipulated file extension that causes parsing by wrong DLL. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0004
- **REFERENCE** CVE-2002-0025 · **DESCRIPTION** Web browser does not properly handle the Content-Type header field, causing a different application to process the document. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0025
- **REFERENCE** CVE-2000-1052 · **DESCRIPTION** Source code disclosure by directly invoking a servlet. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1052
- **REFERENCE** CVE-2002-1742 · **DESCRIPTION** Arbitrary Perl functions can be loaded by calling a non-existent function that activates a handler. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1742

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Perform a type check before interpreting an object.
- **PHASE** Architecture and Design · **DESCRIPTION** Reject any inconsistent types, such as a file with a .GIF extension that appears to consist of PHP code.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:691:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:433:VIEW ID:1000 NATURE:PeerOf:CWE ID:434:VIEW ID:1000

**Related attack patterns (CAPEC):** 11

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Improper Handler Deployment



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
