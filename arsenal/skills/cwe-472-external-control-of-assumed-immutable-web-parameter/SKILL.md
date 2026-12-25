---
name: cwe-472-external-control-of-assumed-immutable-web-parameter
description: "CWE-472 — External Control of Assumed-Immutable Web Parameter. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-472 — External Control of Assumed-Immutable Web Parameter

**ID:** CWE-472  ·  **Category:** cwe  ·  **Tags:** cwe, base, external, control, assumed, immutable, parameter

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The web application does not sufficiently verify inputs that are assumed to be immutable but are actually externally controllable, such as hidden form fields.

### Extended description

For example, custom cookies commonly store session data or persistent data across sessions. This kind of session data is normally involved in security related decisions on the server side, such as user authentication and access control. Thus, the cookies might contain sensitive data such as user credentials and privileges. This is a dangerous practice, as it can often lead to improper reliance on the value of the client-provided cookie by the server side application.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Web application developers often mistakenly assume that data cannot be modified when it has been passed in hidden fields, cookies, or headers.
- **PHASE** Implementation · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.

**Alternate terms**

- **TERM** Assumed-Immutable Parameter Tampering

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** Without appropriate protection mechanisms, the client can easily tamper with cookies and similar web data. Reliance on the cookies without detailed validation can lead to problems such as SQL injection. If you use cookie values for security related decisions on the server side, manipulating the cookies might lead to violations of security policies such as authentication bypassing, user impersonation and privilege escalation. In addition, storing sensitive data in the cookie without appropriate protection can also lead to disclosure of sensitive user data, especially data stored in persistent cookies.
- **SCOPE** Integrity · **IMPACT** Bypass Protection Mechanism · **NOTE** If cookie values are used for security related decisions on the server side, manipulating the cookies might lead to violations of security policies such as authentication bypassing, user impersonation, and privilege escalation.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Storing sensitive data in the cookie without appropriate protection can also lead to disclosure of sensitive user data, especially data stored in 

### Observed examples

- **REFERENCE** CVE-2002-0108 · **DESCRIPTION** Forum product allows spoofed messages of other users via hidden form fields for name and e-mail address. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0108
- **REFERENCE** CVE-2000-0253 · **DESCRIPTION** Shopping cart allows price modification via hidden form field. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0253
- **REFERENCE** CVE-2000-0254 · **DESCRIPTION** Shopping cart allows price modification via hidden form field. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0254
- **REFERENCE** CVE-2000-0926 · **DESCRIPTION** Shopping cart allows price modification via hidden form field. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0926
- **REFERENCE** CVE-2000-0101 · **DESCRIPTION** Shopping cart allows price modification via hidden form field. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0101
- **REFERENCE

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Inputs should be decoded and canonicalized to the application's current internal representation before being validated (CWE-180). Make sure that the application does not decode the same input twice (CWE-174). Such errors c

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:642:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:471:VIEW ID:1000

**Related attack patterns (CAPEC):** 146 226 31 39

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Web Parameter Tampering
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A4 · **ENTRY NAME** Insecure Direct Object Reference · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0055 · **ENTRY NAME** Determine Access on Server Side

## Notes

::TYPE:Relationship:NOTE:This is a primary weakness for many other weaknesses and functional consequences, including XSS, SQL injection, path disclosure, and file inclusion.::TYPE:Theoretical:NOTE:This is a technology-specific MAID problem.::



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
