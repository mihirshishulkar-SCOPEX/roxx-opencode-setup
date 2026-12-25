---
name: cwe-352-cross-site-request-forgery
description: "CWE-352 — Cross-Site Request Forgery. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-352 — Cross-Site Request Forgery

**ID:** CWE-352  ·  **Category:** cwe  ·  **Tags:** cwe, compound, cross, site, request, forgery

**Abstraction:** Compound · **Status:** Stable · **Category:** CWE Weakness

## What it is

The web application does not, or cannot, sufficiently verify whether a request was intentionally provided by the user who sent the request, which could have originated from an unauthorized actor.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Alternate terms**

- **TERM** Session Riding
- **TERM** Cross Site Reference Forgery
- **TERM** XSRF
- **TERM** CSRF

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. Specifically, manual analysis can be useful for finding this weakness, and for minimizing false positives assuming an understanding of business logic. However, it might not achieve desired code coverage within limited time constraints. For black-box analysis, if credentials are not known for privileged accounts, then the most security-critical portions of the application may not receive sufficient attention. Consider using OWASP CSRFTester to identify potential issues and aid in manual analysis. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** CSRF is currently difficult to detect reliably using automated techniques. This is because each application has its own implicit security policy that dictates which requests can be influenced by an outsider and automatically performed on behalf of a user, versus which requests require strong confidence that the user intends to make the request

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Non-Repudiation · **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** The consequences will vary depending on the nature of the functionality that is vulnerable to CSRF. An attacker could trick a client into making an unintentional request to the web server via a URL, image load, XmlHttpRequest, etc., which would then be treated as an authentic request from the client - effectively performing any operations as the victim, leading to an exposure of data, unintended code execution, etc. If the victim is an administrator or privileged user, the consequences may include obtaining complete control over the web application - deleting or stealing data, uninstalling the product, or using it to launch other attacks against all of the product's users. Because the attacker has the identity of the victim, the scope of CSRF is limited only by the victim's privileges.

### Observed examples

- **REFERENCE** CVE-2004-1703 · **DESCRIPTION** Add user accounts via a URL in an img tag · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1703
- **REFERENCE** CVE-2004-1995 · **DESCRIPTION** Add user accounts via a URL in an img tag · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1995
- **REFERENCE** CVE-2004-1967 · **DESCRIPTION** Arbitrary code execution by specifying the code in a crafted img tag or URL · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1967
- **REFERENCE** CVE-2004-1842 · **DESCRIPTION** Gain administrative privileges via a URL in an img tag · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1842
- **REFERENCE** CVE-2005-1947 · **DESCRIPTION** Delete a victim's information via a URL or an img tag · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1947
- **REFERENCE** CVE-2005-2059 · **DESCRIPTION** Change another user's settings via a URL or an img ta

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid [REF-1482]. For example, use anti-CSRF packages such as the OWASP CSRFGuard. [REF-330] Another example is the ESAPI Session Management control, which includes a component for CSRF. [REF-45]
- **PHASE** Implementation · **DESCRIPTION** Ensure that the application is free of cross-site scripting issues (CWE-79), because most CSRF defenses can be bypassed using attacker-controlled script.
- **PHASE** Architecture and Design · **DESCRIPTION** Generate a unique nonce for each form, place the nonce into the form, and verify the nonce upon receipt of the form. Be sure that the nonce is not predictable (CWE-330). [REF-332]
- **PHASE** Architecture and Design · **DESCRIPTION** Identify especially dangerous operations. When the user performs a dangerous operation, send a separate confirmation request to ensure that the user intended to perform that operation.
- **PHASE** Architecture and Design · **DESCRIPTION** Use the double-submitted cookie method as described by Felten and Zeller: When a user visits a site, the site should generate a pseudorandom value and set it as a cookie on the user's machine. The site should require every form submission to include this value as a form value and also as a cookie value. When a POST request is sent to the site, the r

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:345:VIEW ID:1003:ORDINAL:Primary NATURE:Requires:CWE ID:346:VIEW ID:1000 NATURE:Requires:CWE ID:441:VIEW ID:1000 NATURE:Requires:CWE ID:642:VIEW ID:1000 NATURE:Requires:CWE ID:1462:VIEW ID:1000

**Related attack patterns (CAPEC):** 111 462 467 62

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Cross-Site Request Forgery (CSRF)
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A5 · **ENTRY NAME** Cross Site Request Forgery (CSRF) · **MAPPING FIT** Exact
- **TAXONOMY NAME** WASC · **ENTRY ID** 9 · **ENTRY NAME** Cross-site Request Forgery
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Cross-site Request Forgery

## Notes

::TYPE:Relationship:NOTE:There can be a close relationship between XSS and CSRF (CWE-352). An attacker might use CSRF in order to trick the victim into submitting requests to the server in which the requests contain an XSS payload. A well-known example of this was the Samy worm on MySpace [REF-956]. The worm used XSS to insert malicious HTML sequences into a user's profile and add the attacker as a MySpace friend. MySpace friends of that victim would then execute the payload to modify their own profiles, causing the worm to propagate exponentially. Since the victims did not intentionally insert the malicious script themselves, CSRF was a root cause.::TYPE:Theoretical:NOTE:The CSRF topology is multi-channel: Attacker (as outsider) to intermediary (as user). The interaction point is either a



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
