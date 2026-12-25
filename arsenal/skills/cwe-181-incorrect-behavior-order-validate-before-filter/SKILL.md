---
name: cwe-181-incorrect-behavior-order-validate-before-filter
description: "CWE-181 — Incorrect Behavior Order: Validate Before Filter. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-181 — Incorrect Behavior Order: Validate Before Filter

**ID:** CWE-181  ·  **Category:** cwe  ·  **Tags:** cwe, variant, incorrect, behavior, order, validate, before, filter

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product validates data before it has been filtered, which prevents the product from detecting data that becomes invalid after the filtering step.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Protection Mechanism

**Alternate terms**

- **TERM** Validate-before-cleanse

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** This prevents the product from detecting data that becomes invalid after the filtering step. An attacker can bypass the validation and launch attacks that expose weaknesses that would otherwise be prevented, such as injection.

### Observed examples

- **REFERENCE** CVE-2002-0934 · **DESCRIPTION** Directory traversal vulnerability allows remote attackers to read or modify arbitrary files via invalid characters between two . (dot) characters, which are filtered and result in a .. sequence. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0934
- **REFERENCE** CVE-2003-0282 · **DESCRIPTION** Directory traversal vulnerability allows attackers to overwrite arbitrary files via invalid characters between two . (dot) characters, which are filtered and result in a .. sequence. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0282

## Remediation

- **PHASE** Implementation Architecture and Design · **DESCRIPTION** Inputs should be decoded and canonicalized to the application's current internal representation before being filtered.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:179:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 120 267 3 43 78 79 80

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Validate-Before-Filter
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific

## Notes

::TYPE:Research Gap:NOTE:This category is probably under-studied.::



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
