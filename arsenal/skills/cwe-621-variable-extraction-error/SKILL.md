---
name: cwe-621-variable-extraction-error
description: "CWE-621 — Variable Extraction Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-621 — Variable Extraction Error

**ID:** CWE-621  ·  **Category:** cwe  ·  **Tags:** cwe, variant, variable, extraction, error

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses external input to determine the names of variables into which information is extracted, without verifying that the names of the specified variables are valid.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Variable overwrite

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** An attacker could cause the program to overwrite unintended variables.
- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** When using PHP, calling extract() or import_request_variables() without the proper arguments could allow arbitrary global variables to be overwritten, including superglobals.

### Observed examples

- **REFERENCE** CVE-2026-28411 · **DESCRIPTION** Chain: extract() of $_REQUEST variables (CWE-621) allows overwrite f variables used for authentication checks (CWE-305) · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-28411
- **REFERENCE** CVE-2006-7135 · **DESCRIPTION** extract issue enables file inclusion · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-7135
- **REFERENCE** CVE-2006-7079 · **DESCRIPTION** Chain: PHP app uses extract for register_globals compatibility layer (CWE-621), enabling path traversal (CWE-22) · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-7079
- **REFERENCE** CVE-2007-0649 · **DESCRIPTION** extract() buried in include files makes post-disclosure analysis confusing; original report had seemed incorrect. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-0649
- **REFERENCE** CVE-2006-6661 · **DESCRIPTION** extract() enables static code injection · 

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Use allowlists of variable names that can be extracted.
- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** Consider refactoring your code to avoid extraction routines altogether.
- **PHASE** Implementation · **DESCRIPTION** In PHP, call extract() with options such as EXTR_SKIP and EXTR_PREFIX_ALL; call import_request_variables() with a prefix argument. Note that these capabilities are not present in all PHP versions.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:914:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:471:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Research Gap:NOTE:Probably under-reported for PHP. Seems under-studied for other interpreted languages.::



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
