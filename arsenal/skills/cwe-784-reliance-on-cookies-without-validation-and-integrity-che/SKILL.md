---
name: cwe-784-reliance-on-cookies-without-validation-and-integrity-che
description: "CWE-784 — Reliance on Cookies without Validation and Integrity Checking in a Security Decision. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-784 — Reliance on Cookies without Validation and Integrity Checking in a Security Decision

**ID:** CWE-784  ·  **Category:** cwe  ·  **Tags:** cwe, variant, reliance, cookies, validation, integrity, checking, security

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a protection mechanism that relies on the existence or values of a cookie, but it does not properly ensure that the cookie is valid for the associated user.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** It is dangerous to use cookies to set a user's privileges or perform other security-critical actions. Attackers can easily modify cookies, within the browser or by implementing the client-side code outside of the browser. The cookie can be manipulated to claim a high level of authorization, or to claim that successful authentication has occurred.

### Observed examples

- **REFERENCE** CVE-2009-1549 · **DESCRIPTION** Attacker can bypass authentication by setting a cookie to a specific value. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1549
- **REFERENCE** CVE-2009-1619 · **DESCRIPTION** Attacker can bypass authentication and gain admin privileges by setting an admin cookie to 1. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1619
- **REFERENCE** CVE-2009-0864 · **DESCRIPTION** Content management system allows admin privileges by setting a login cookie to OK. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-0864
- **REFERENCE** CVE-2008-5784 · **DESCRIPTION** e-dating application allows admin privileges by setting the admin cookie to 1. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-5784
- **REFERENCE** CVE-2008-6291 · **DESCRIPTION** Web-based email list manager allows attackers to gain admin privileges by setting a login cookie

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Avoid using cookie data for a security-related decision.
- **PHASE** Implementation · **DESCRIPTION** Perform thorough input validation (i.e.: server side validation) on the cookie data if you're going to use it for a security related decision.
- **PHASE** Architecture and Design · **DESCRIPTION** Add integrity checks to detect tampering.
- **PHASE** Architecture and Design · **DESCRIPTION** Protect critical cookies from replay attacks, since cross-site scripting or other attacks may allow attackers to steal a strongly-encrypted cookie that also passes integrity checks. This mitigation applies to cookies that should only be valid during a single transaction or session. By enforcing timeouts, you may limit the scope of an attack. As part of your integrity check, use an unpredictable, server-side value that is not exposed to the client.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:807:VIEW ID:1000 NATURE:ChildOf:CWE ID:565:VIEW ID:1000:ORDINAL:Primary

## Notes

::TYPE:Maintenance:NOTE:A new parent might need to be defined for this entry. This entry is specific to cookies, which reflects the significant number of vulnerabilities being reported for cookie-based authentication in CVE during 2008 and 2009. However, other types of inputs - such as parameters or headers - could also be used for similar authentication or authorization. Similar issues (under the Research view) include CWE-247 and CWE-472.::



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
