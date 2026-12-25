---
name: cwe-82-improper-neutralization-of-script-in-attributes-of-img-ta
description: "CWE-82 — Improper Neutralization of Script in Attributes of IMG Tags in a Web Page. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-82 — Improper Neutralization of Script in Attributes of IMG Tags in a Web Page

**ID:** CWE-82  ·  **Category:** cwe  ·  **Tags:** cwe, variant, neutralization, script, attributes, tags, page

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The web application does not neutralize or incorrectly neutralizes scripting elements within attributes of HTML IMG tags, such as the src attribute.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Read Application Data · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Attackers can embed XSS exploits into the values for IMG attributes (e.g. SRC) that is streamed and then executed in a victim's browser. Note that when the page is loaded into a user's browser, the exploit will automatically execute.

### Observed examples

- **REFERENCE** CVE-2006-3211 · **DESCRIPTION** Stored XSS in a guestbook application using a javascript: URI in a bbcode img tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-3211
- **REFERENCE** CVE-2002-1649 · **DESCRIPTION** javascript URI scheme in IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1649
- **REFERENCE** CVE-2002-1803 · **DESCRIPTION** javascript URI scheme in IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1803
- **REFERENCE** CVE-2002-1804 · **DESCRIPTION** javascript URI scheme in IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1804
- **REFERENCE** CVE-2002-1805 · **DESCRIPTION** javascript URI scheme in IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1805
- **REFERENCE** CVE-2002-1806 · **DESCRIPTION** javascript URI scheme in IMG tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1806
- **REFEREN

## Remediation

- **PHASE** Implementation · **STRATEGY** Output Encoding · **DESCRIPTION** Use and specify an output encoding that can be handled by the downstream component that is reading the output. Common encodings include ISO-8859-1, UTF-7, and UTF-8. When an encoding is not specified, a downstream component may choose a different encoding, either by assuming a default encoding or automatically inferring which encoding is being used, which can be erroneous. When the encodings are inconsistent, the downstream component might treat some character or byte sequences as special, even if they are not special in the original encoding. Attackers might then be able to exploit this discrepancy and conduct injection attacks; they even might be able to bypass protection mechanisms that assume the original encoding is also being used by the downstream component. The problem of inconsistent output encodings often arises in web pages. If an encoding is not specified in an HTTP header, web browsers often guess about which encoding is being used. This can open up the browser to subtle XSS attacks.
- **PHASE** Implementation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** To help mitigate XSS attacks against the user's session cookie, set the session cookie to be HttpOnly. In browsers that support the HttpOnly feature (such as more recent versions of Internet Explorer and Firefox), this attribute can prevent the user's session cookie from being accessible to malicious client-side scripts that 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:83:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Script in IMG tags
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
