---
name: cwe-234-failure-to-handle-missing-parameter
description: "CWE-234 — Failure to Handle Missing Parameter. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-234 — Failure to Handle Missing Parameter

**ID:** CWE-234  ·  **Category:** cwe  ·  **Tags:** cwe, variant, failure, handle, parameter

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

If too few arguments are sent to a function, the function will still pop the expected number of arguments from the stack. Potentially, a variable number of arguments could be exhausted in a function as well.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Gain Privileges or Assume Identity · **NOTE** There is the potential for arbitrary code execution with privileges of the vulnerable program if function parameter list is exhausted.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Potentially a program could fail if it needs more arguments then are available.

### Observed examples

- **REFERENCE** CVE-2004-0276 · **DESCRIPTION** Server earlier allows remote attackers to cause a denial of service (crash) via an HTTP request with a sequence of % characters and a missing Host field. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0276
- **REFERENCE** CVE-2002-1488 · **DESCRIPTION** Chat client allows remote malicious IRC servers to cause a denial of service (crash) via a PART message with (1) a missing channel or (2) a channel that the user is not in. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1488
- **REFERENCE** CVE-2002-1169 · **DESCRIPTION** Proxy allows remote attackers to cause a denial of service (crash) via an HTTP request to helpout.exe with a missing HTTP version numbers. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1169
- **REFERENCE** CVE-2000-0521 · **DESCRIPTION** Web server allows disclosure of CGI source code via an HTTP request 

## Remediation

- **PHASE** Build and Compilation · **DESCRIPTION** This issue can be simply combated with the use of proper build process.
- **PHASE** Implementation · **DESCRIPTION** Forward declare all functions. This is the recommended solution. Properly forward declaration of all used functions will result in a compiler error if too few arguments are sent to a function.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:233:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Missing Parameter Error
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Missing parameter

## Notes

::TYPE:Maintenance:NOTE:This entry will be deprecated in a future version of CWE. The term missing parameter was used in both PLOVER and CLASP, with completely different meanings. However, data from both taxonomies was merged into this entry. In PLOVER, it was meant to cover malformed inputs that do not contain required parameters, such as a missing parameter in a CGI request. This entry's observed examples and classification came from PLOVER. However, the description, demonstrative example, and other information are derived from CLASP. They are related to an incorrect number of function arguments, which is already covered by CWE-685.::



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
