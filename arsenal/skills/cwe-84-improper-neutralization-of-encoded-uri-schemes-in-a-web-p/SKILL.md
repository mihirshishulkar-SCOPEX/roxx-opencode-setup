---
name: cwe-84-improper-neutralization-of-encoded-uri-schemes-in-a-web-p
description: "CWE-84 — Improper Neutralization of Encoded URI Schemes in a Web Page. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-84 — Improper Neutralization of Encoded URI Schemes in a Web Page

**ID:** CWE-84  ·  **Category:** cwe  ·  **Tags:** cwe, variant, neutralization, encoded, schemes, page

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The web application improperly neutralizes user-controlled input for executable script disguised with URI encodings.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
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

- **SCOPE** Integrity · **IMPACT** Unexpected State

### Observed examples

- **REFERENCE** CVE-2005-0563 · **DESCRIPTION** Cross-site scripting (XSS) vulnerability in Microsoft Outlook Web Access (OWA) component in Exchange Server 5.5 allows remote attackers to inject arbitrary web script or HTML via an email message with an encoded javascript: URL (jav&#X41sc&#0010;ript:) in an IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0563
- **REFERENCE** CVE-2005-2276 · **DESCRIPTION** Cross-site scripting (XSS) vulnerability in Novell Groupwise WebAccess 6.5 before July 11, 2005 allows remote attackers to inject arbitrary web script or HTML via an e-mail message with an encoded javascript URI (e.g. j&#X41vascript in an IMG tag). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2276
- **REFERENCE** CVE-2005-0692 · **DESCRIPTION** Encoded script within BBcode IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0692
- **REFERENCE** CVE-2002-01

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Resolve all URIs to absolute or canonical representations before processing.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Carefully check each input parameter against a rigorous positive specification (allowlist) defining the specific characters and format allowed. All input should be neutralized, not just parameters that the user is supposed to specify, but all data in the request, including tag attributes, hidden fields, cookies, headers, the URL itself, and so forth. A common mistake that leads to continuing XSS vulnerabilities is to validate only fields that are expected to be redisplayed by the site. We often encounter data from the request that is reflected by the application server or the application that the development team did not anticipate. Also, a field that is not currently reflected may be used by a future developer. Therefore, validating ALL parts of the HTTP request is recommended.
- **PHASE** Implementation · **STRATEGY** Output Encoding · **DESCRIPTION** Use and specify an output encoding that can be handled by the downstream component that is reading the output. Common encodings include ISO-8859-1, UTF-7, and UTF-8. When an encoding is not specified, a downstream component may choose a different encoding, either by assuming a default encoding or automatically inferring which encoding is being used, which can be erroneous. When the encodings are inco

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:79:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** XSS using Script Via Encoded URI Schemes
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
