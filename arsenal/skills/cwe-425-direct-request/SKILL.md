---
name: cwe-425-direct-request
description: "CWE-425 — Direct Request. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-425 — Direct Request

**ID:** CWE-425  ·  **Category:** cwe  ·  **Tags:** cwe, base, direct, request

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The web application does not adequately enforce appropriate authorization on all restricted URLs, scripts, or files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Web applications susceptible to direct request attacks often make the false assumption that such resources can only be reached through a given navigation path and so only apply authorization at certain points in the path.
- **PHASE** Operation

**Alternate terms**

- **TERM** Forced Browsing · **DESCRIPTION** The forced browsing term could be misinterpreted to include weaknesses such as CSRF or XSS, so its use is discouraged.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Gain Privileges or Assume Identity

### Observed examples

- **REFERENCE** CVE-2022-29238 · **DESCRIPTION** Access-control setting in web-based document collaboration tool is not properly implemented by the code, which prevents listing hidden directories but does not prevent direct requests to files in those directories. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29238
- **REFERENCE** CVE-2004-2144 · **DESCRIPTION** Bypass authentication via direct request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2144
- **REFERENCE** CVE-2005-1892 · **DESCRIPTION** Infinite loop or infoleak triggered by direct requests. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1892
- **REFERENCE** CVE-2004-2257 · **DESCRIPTION** Bypass auth/auth via direct request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2257
- **REFERENCE** CVE-2005-1688 · **DESCRIPTION** Direct request leads to infoleak by error. · **LINK** https://www.cve.org/CV

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** Apply appropriate access control authorizations for each access to all restricted URLs, scripts or files.
- **PHASE** Architecture and Design · **DESCRIPTION** Consider using MVC based frameworks such as Struts.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:862:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:862:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:288:VIEW ID:1000 NATURE:ChildOf:CWE ID:424:VIEW ID:1000 NATURE:CanPrecede:CWE ID:471:VIEW ID:1000 NATURE:CanPrecede:CWE ID:98:VIEW ID:1000

**Related attack patterns (CAPEC):** 127 143 144 668 87

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Direct Request aka 'Forced Browsing'
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A10 · **ENTRY NAME** Failure to Restrict URL Access · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A2 · **ENTRY NAME** Broken Access Control · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 34 · **ENTRY NAME** Predictable Resource Location
- **TAXONOMY NAME** Softwar

## Notes

::TYPE:Relationship:NOTE:Overlaps Modification of Assumed-Immutable Data (MAID), authorization errors, container errors; often primary to other weaknesses such as XSS and SQL injection.::TYPE:Theoretical:NOTE:Forced browsing is a step-based manipulation involving the omission of one or more steps, whose order is assumed to be immutable. The application does not verify that the first step was performed successfully before the second step. The consequence is typically authentication bypass or path disclosure, although it can be primary to all kinds of weaknesses, especially in languages such as PHP, which allow external modification of assumed-immutable variables.::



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
