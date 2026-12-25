---
name: cwe-601-url-redirection-to-untrusted-site
description: "CWE-601 — URL Redirection to Untrusted Site. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-601 — URL Redirection to Untrusted Site

**ID:** CWE-601  ·  **Category:** cwe  ·  **Tags:** cwe, base, redirection, untrusted, site

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The web application accepts a user-controlled input that specifies a link to an external site, and uses that link in a redirect.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Phishing is a general term for deceptive attempts to coerce private information from users that will be used for identity theft.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Implementation

**Alternate terms**

- **TERM** Open Redirect
- **TERM** Cross-site Redirect
- **TERM** Cross-domain Redirect
- **TERM** Unvalidated Redirect
- **TERM** Drive-by download · **DESCRIPTION** an attack, sometimes enabled by open redirects, which redirects the victim to a site that automatically triggers a download action of malicious software or files

## Detection methods

- **METHOD** Manual Static Analysis · **DESCRIPTION** Since this weakness does not typically appear frequently within a single software package, manual white box techniques may be able to provide sufficient code coverage and reduction of false positives if all potentially-vulnerable operations can be assessed within limited time constraints. · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Automated black box tools that supply URLs to every input may be able to spot Location header modifications, but test case coverage is a factor, and custom redirects may not be detected.
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis tools may not be able to determine whether input influences the beginning of a URL, which is important for reducing false positives.
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for po

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** The user may be redirected to an untrusted page that contains malware which may then compromise the user's system. In some cases, an open redirect can also enable the immediate download of a file without the user's permission, because the redirection to an external site may lead to endpoints on those sites that automatically trigger a download action (drive-by download [REF-1478]). This will expose the user to extensive risk. The user's interaction with the web server may also be compromised if the malware conducts keylogging or other attacks that steal credentials, personally identifiable information (PII), or other important data.
- **SCOPE** Access Control · **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Other · **NOTE** By modifying the URL value to a malicious site, an attacker may successfully launch a phishing scam. The user may be subjected to phishing attacks by being redirected to an untrusted page. The phishing attack may point to an attacker contro

### Observed examples

- **REFERENCE** CVE-2005-4206 · **DESCRIPTION** URL parameter loads the URL into a frame and causes it to appear to be part of a valid page. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-4206
- **REFERENCE** CVE-2008-2951 · **DESCRIPTION** An open redirect vulnerability in the search script in the software allows remote attackers to redirect users to arbitrary web sites and conduct phishing attacks via a URL as a parameter to the proper function. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-2951
- **REFERENCE** CVE-2008-2052 · **DESCRIPTION** Open redirect vulnerability in the software allows remote attackers to redirect users to arbitrary web sites and conduct phishing attacks via a URL in the proper parameter. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-2052
- **REFERENCE** CVE-2020-11053 · **DESCRIPTION** Chain: Go-based Oauth2 reverse proxy can send the authen

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright. Use a list of approved URLs or domains to be used for redirection.
- **PHASE** Architecture and Design · **DESCRIPTION** Use an intermediate disclaimer page that provides the user with a clear warning that they are leaving the current site. Implement a long timeout before the redirect occurs, or fo

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:610:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:610:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 178

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 38 · **ENTRY NAME** URl Redirector Abuse
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Other:NOTE:Whether this issue poses a vulnerability will be subject to the intended behavior of the application. For example, a search engine might intentionally provide redirects to arbitrary URLs.::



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
