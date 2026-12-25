---
name: cwe-349-acceptance-of-extraneous-untrusted-data-with-trusted-dat
description: "CWE-349 — Acceptance of Extraneous Untrusted Data With Trusted Data. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-349 — Acceptance of Extraneous Untrusted Data With Trusted Data

**ID:** CWE-349  ·  **Category:** cwe  ·  **Tags:** cwe, base, acceptance, extraneous, untrusted, data, trusted

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product, when processing trusted data, accepts any untrusted data that is also included with the trusted data, treating the untrusted data as if it were trusted.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Integrity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Modify Application Data · **NOTE** An attacker could package untrusted data with trusted data to bypass protection mechanisms to gain access to and possibly modify sensitive data.

### Observed examples

- **REFERENCE** CVE-2002-0018 · **DESCRIPTION** Does not verify that trusted entity is authoritative for all entities in its response. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0018
- **REFERENCE** CVE-2006-5462 · **DESCRIPTION** use of extra data in a signature allows certificate signature forging · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-5462

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 141 142 75

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Untrusted Data Appended with Trusted Data
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ENV01-J · **ENTRY NAME** Place all security-sensitive code in a single JAR and sign and seal it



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
