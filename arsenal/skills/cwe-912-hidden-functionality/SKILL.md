---
name: cwe-912-hidden-functionality
description: "CWE-912 — Hidden Functionality. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-912 — Hidden Functionality

**ID:** CWE-912  ·  **Category:** cwe  ·  **Tags:** cwe, class, hidden, functionality

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product contains functionality that is not documented, not part of the specification, and not accessible through an interface or command sequence that is obvious to the product's users or administrators.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Hidden functionality can take many forms, such as intentionally malicious code, Easter Eggs that contain extraneous functionality such as games, developer-friendly shortcuts, etc.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** Developers might use shortcuts that reduce maintenance or support costs such as hard-coded accounts.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Conduct a code coverage analysis using live testing, then closely inspect any code that is not covered.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **SCOPE** Integrity · **IMPACT** Varies by Context · **IMPACT** Alter Execution Logic · **NOTE** From a security perspective, even when the functionality is not intentionally malicious or damaging, it can increase the product's attack surface and expose additional weaknesses beyond what is already exposed by the intended functionality. Even if it is not easily accessible, the hidden functionality could be useful for attacks that modify the control flow of the application.

### Observed examples

- **REFERENCE** CVE-2022-31260 · **DESCRIPTION** Chain: a digital asset management program has an undisclosed backdoor in the legacy version of a PHP script (CWE-912) that could allow an unauthenticated user to export metadata (CWE-306) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-31260
- **REFERENCE** CVE-2022-3203 · **DESCRIPTION** A wireless access point manual specifies that the only method of configuration is via web interface (CWE-1059), but there is an undisclosed telnet server that was activated by default (CWE-912). · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-3203

## Remediation

- **PHASE** Installation · **DESCRIPTION** Always verify the integrity of the product that is being installed.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:684:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 133 190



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
