---
name: cwe-627-dynamic-variable-evaluation
description: "CWE-627 — Dynamic Variable Evaluation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-627 — Dynamic Variable Evaluation

**ID:** CWE-627  ·  **Category:** cwe  ·  **Tags:** cwe, variant, dynamic, variable, evaluation

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

In a language where the user can influence the name of a variable at runtime, if the variable names are not controlled, an attacker can read or write to arbitrary variables, or access arbitrary functions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Many interpreted languages support the use of a $$varname construct to set a variable whose name is specified by the $varname variable. In PHP, these are referred to as variable variables. Functions might also be invoked using similar syntax, such as $$funcname(arg1, arg2).

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Dynamic evaluation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Modify Application Data · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Varies by Context · **NOTE** An attacker could gain unauthorized read or write access to internal program variables and possibly execute arbitrary code. The resultant vulnerabilities depend on the behavior of the application, both at the crossover point and in any control/data flow that is reachable by the related variables or functions.

### Observed examples

- **REFERENCE** CVE-2009-0422 · **DESCRIPTION** Chain: Dynamic variable evaluation allows resultant remote file inclusion and path traversal. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-0422
- **REFERENCE** CVE-2007-2431 · **DESCRIPTION** Chain: dynamic variable evaluation in PHP program used to modify critical, unexpected $_SERVER variable for resultant XSS. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-2431
- **REFERENCE** CVE-2006-4904 · **DESCRIPTION** Chain: dynamic variable evaluation in PHP program used to conduct remote file inclusion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-4904
- **REFERENCE** CVE-2006-4019 · **DESCRIPTION** Dynamic variable evaluation in mail program allows reading and modifying attachments and preferences of other users. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-4019

## Remediation

- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** Refactor the code to avoid dynamic variable evaluation whenever possible.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Use only allowlists of acceptable variable or function names.
- **PHASE** Implementation · **DESCRIPTION** For function names, ensure that you are only calling functions that accept the proper number of arguments, to avoid unexpected null arguments.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:914:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:183:VIEW ID:1000

## Notes

::TYPE:Research Gap:NOTE:Under-studied, probably under-reported. Few researchers look for this issue; most public reports are for PHP, although other languages are affected. This issue is likely to grow in PHP as developers begin to implement functionality in place of register_globals.::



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
