---
name: cwe-1007-insufficient-visual-distinction-of-homoglyphs-presented
description: "CWE-1007 — Insufficient Visual Distinction of Homoglyphs Presented to User. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1007 — Insufficient Visual Distinction of Homoglyphs Presented to User

**ID:** CWE-1007  ·  **Category:** cwe  ·  **Tags:** cwe, base, visual, distinction, homoglyphs, presented, user

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product displays information or identifiers to a user, but the display mechanism does not make it easy for the user to distinguish between visually similar or identical glyphs (homoglyphs), which may cause the user to misinterpret a glyph and perform an unintended, insecure action.

### Extended description

Adversaries can exploit this visual similarity for attacks such as phishing, e.g. by providing a link to an attacker-controlled hostname that looks like a hostname that the victim trusts. In a different use of homoglyphs, an adversary may create a back door username that is visually similar to the username of a regular user, which then makes it more difficult for a system administrator to detect the malicious username while reviewing logs.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Sometimes

**Background**

- Some glyphs, pictures, or icons can be semantically distinct to a program, while appearing very similar or identical to a human user. These are referred to as homoglyphs. For example, the lowercase l (ell) and uppercase I (eye) have different character codes, but these characters can be displayed in exactly the same way to a user, depending on the font. This can also occur between different character sets. For example, the Latin capital letter A and the Greek capital letter Α (Alpha) are treated as distinct by programs, but they may be displayed in exactly the same way to a user. Accent marks may also cause letters to appear very similar, such as the Latin capital letter grave mark À and its equivalent Á with the acute accent.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This weakness may occur when characters from various character sets are allowed to be interchanged within a URL, username, email address, etc. without any notification to the user or underlying system being used.
- **PHASE** Implementation

**Alternate terms**

- **TERM** Homograph Attack · **DESCRIPTION** Homograph is often used as a synonym of homoglyph by researchers, but according to Wikipedia, a homograph is a word that has multiple, distinct meanings.

## Detection methods

- **METHOD** Manual Dynamic Analysis · **DESCRIPTION** If utilizing user accounts, attempt to submit a username that contains homoglyphs. Similarly, check to see if links containing homoglyphs can be sent via email, web browsers, or other mechanisms. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Other · **IMPACT** Varies by Context · **IMPACT** Hide Activities · **NOTE** An attacker may ultimately redirect a user to a malicious website, by deceiving the user into believing the URL they are accessing is a trusted domain. However, the attack can also be used to forge log entries by using homoglyphs in usernames. Homoglyph manipulations are often the first step towards executing advanced attacks such as stealing a user's credentials, Cross-Site Scripting (XSS), or log forgery. If an attacker redirects a user to a malicious site, the attacker can mimic a trusted domain to steal account credentials and perform actions on behalf of the user, without the user's knowledge. Similarly, an attacker could create a username for a website that contains homoglyph characters, making it difficult for an admin to review logs and determine which users performed which actions.

### Observed examples

- **REFERENCE** CVE-2013-7236 · **DESCRIPTION** web forum allows impersonation of users with homoglyphs in account names · **LINK** https://www.cve.org/CVERecord?id=CVE-2013-7236
- **REFERENCE** CVE-2012-0584 · **DESCRIPTION** Improper character restriction in URLs in web browser · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-0584
- **REFERENCE** CVE-2009-0652 · **DESCRIPTION** Incomplete denylist does not include homoglyphs of / and ? characters in URLs · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-0652
- **REFERENCE** CVE-2017-5015 · **DESCRIPTION** web browser does not convert hyphens to punycode, allowing IDN spoofing in URLs · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-5015
- **REFERENCE** CVE-2005-0233 · **DESCRIPTION** homoglyph spoofing using punycode in URLs and certificates · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0233
- **REFERENCE** CVE-2005-0

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use a browser that displays Punycode for IDNs in the URL and status bars, or which color code various scripts in URLs. Due to the prominence of homoglyph attacks, several browsers now help safeguard against this attack via the use of Punycode. For example, Mozilla Firefox and Google Chrome will display IDNs as Punycode if top-level domains do not restrict which characters can be used in domain names or if labels mix scripts for different languages.
- **PHASE** Implementation · **DESCRIPTION** Use an email client that has strict filters and prevents messages that mix character sets to end up in a user's inbox. Certain email clients such as Google's GMail prevent the use of non-Latin characters in email addresses or in links contained within emails. This helps prevent homoglyph attacks by flagging these emails and redirecting them to a user's spam folder.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:451:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 632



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
