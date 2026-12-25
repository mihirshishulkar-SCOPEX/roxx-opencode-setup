---
name: cwe-1023-incomplete-comparison-with-missing-factors
description: "CWE-1023 — Incomplete Comparison with Missing Factors. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1023 — Incomplete Comparison with Missing Factors

**ID:** CWE-1023  ·  **Category:** cwe  ·  **Tags:** cwe, class, incomplete, comparison, factors

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product performs a comparison between entities that must consider multiple factors or characteristics of each entity, but the comparison does not include one or more of these factors.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Manual Static Analysis · **DESCRIPTION** Thoroughly test the comparison scheme before deploying code into production. Perform positive testing as well as negative testing.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Access Control · **IMPACT** Alter Execution Logic · **IMPACT** Bypass Protection Mechanism · **NOTE** An incomplete comparison can lead to resultant weaknesses, e.g., by operating on the wrong object or making a security decision without considering a required factor.

### Observed examples

- **REFERENCE** CVE-2005-2782 · **DESCRIPTION** PHP remote file inclusion in web application that filters http and https URLs, but not ftp. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2782
- **REFERENCE** CVE-2014-6394 · **DESCRIPTION** Product does not prevent access to restricted directories due to partial string comparison with a public directory · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-6394

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:697:VIEW ID:1000:ORDINAL:Primary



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
