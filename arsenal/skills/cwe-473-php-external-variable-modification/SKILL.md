---
name: cwe-473-php-external-variable-modification
description: "CWE-473 — PHP External Variable Modification. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-473 — PHP External Variable Modification

**ID:** CWE-473  ·  **Category:** cwe  ·  **Tags:** cwe, variant, external, variable, modification

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

A PHP application does not properly protect against the modification of variables from external sources, such as query parameters or cookies. This can expose the application to numerous weaknesses that would not exist otherwise.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2000-0860 · **DESCRIPTION** File upload allows arbitrary file read by setting hidden form variables to match internal variable names. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0860
- **REFERENCE** CVE-2001-0854 · **DESCRIPTION** Mistakenly trusts $PHP_SELF variable to determine if include script was called by its parent. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0854
- **REFERENCE** CVE-2002-0764 · **DESCRIPTION** PHP remote file inclusion by modified assumed-immutable variable. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0764
- **REFERENCE** CVE-2001-1025 · **DESCRIPTION** Modify key variable when calling scripts that don't load a library that initializes it. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1025
- **REFERENCE** CVE-2003-0754 · **DESCRIPTION** Authentication bypass by modifying array used for authentication. · **LINK

## Remediation

- **PHASE** Requirements Implementation · **DESCRIPTION** Carefully identify which variables can be controlled or influenced by an external user, and consider adopting a naming convention to emphasize when externally modifiable variables are being used. An application should be reluctant to trust variables that have been initialized outside of its trust boundary. Ensure adequate checking is performed when relying on input from outside a trust boundary. Do not allow your application to run with register_globals enabled. If you implement a register_globals emulator, be extremely careful of variable extraction, dynamic evaluation, and similar issues, since weaknesses in your emulation could allow external variable modification to take place even without register_globals.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:471:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:98:VIEW ID:1000

**Related attack patterns (CAPEC):** 77

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** PHP External Variable Modification

## Notes

::TYPE:Relationship:NOTE:This is a language-specific instance of Modification of Assumed-Immutable Data (MAID). This can be resultant from direct request (alternate path) issues. It can be primary to weaknesses such as PHP file inclusion, SQL injection, XSS, authentication bypass, and others.::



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
