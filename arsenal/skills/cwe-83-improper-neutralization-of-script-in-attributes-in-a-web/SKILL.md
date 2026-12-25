---
name: cwe-83-improper-neutralization-of-script-in-attributes-in-a-web
description: "CWE-83 — Improper Neutralization of Script in Attributes in a Web Page. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-83 — Improper Neutralization of Script in Attributes in a Web Page

**ID:** CWE-83  ·  **Category:** cwe  ·  **Tags:** cwe, variant, neutralization, script, attributes, page

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not neutralize or incorrectly neutralizes javascript: or other URIs from dangerous attributes within tags, such as onmouseover, onload, onerror, or style.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Read Application Data · **IMPACT** Execute Unauthorized Code or Commands

### Observed examples

- **REFERENCE** CVE-2001-0520 · **DESCRIPTION** Bypass filtering of SCRIPT tags using onload in BODY, href in A, BUTTON, INPUT, and others. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0520
- **REFERENCE** CVE-2002-1493 · **DESCRIPTION** guestbook XSS in STYLE or IMG SRC attributes. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1493
- **REFERENCE** CVE-2002-1965 · **DESCRIPTION** Javascript in onerror attribute of IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1965
- **REFERENCE** CVE-2002-1495 · **DESCRIPTION** XSS in web-based email product via onmouseover event. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1495
- **REFERENCE** CVE-2002-1681 · **DESCRIPTION** XSS via script in <P> tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1681
- **REFERENCE** CVE-2004-1935 · **DESCRIPTION** Onload, onmouseover, and other events in an e-mail attachme

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Carefully check each input parameter against a rigorous positive specification (allowlist) defining the specific characters and format allowed. All input should be neutralized, not just parameters that the user is supposed to specify, but all data in the request, including tag attributes, hidden fields, cookies, headers, the URL itself, and so forth. A common mistake that leads to continuing XSS vulnerabilities is to validate only fields that are expected to be redisplayed by the site. We often encounter data from the request that is reflected by the application server or the application that the development team did not anticipate. Also, a field that is not currently reflected may be used by a future developer. Therefore, validating ALL parts of the HTTP request is recommended.
- **PHASE** Implementation · **STRATEGY** Output Encoding · **DESCRIPTION** Use and specify an output encoding that can be handled by the downstream component that is reading the output. Common encodings include ISO-8859-1, UTF-7, and UTF-8. When an encoding is not specified, a downstream component may choose a different encoding, either by assuming a default encoding or automatically inferring which encoding is being used, which can be erroneous. When the encodings are inconsistent, the downstream component might treat some character or byte sequences as special, even if they are not special in the original encoding. Attackers might then be able to exploit

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:79:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 243 244 588

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** XSS using Script in Attributes
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command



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
