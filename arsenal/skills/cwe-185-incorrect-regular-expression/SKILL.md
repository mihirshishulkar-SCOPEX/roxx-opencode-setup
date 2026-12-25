---
name: cwe-185-incorrect-regular-expression
description: "CWE-185 — Incorrect Regular Expression. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-185 — Incorrect Regular Expression

**ID:** CWE-185  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, regular, expression

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product specifies a regular expression in a way that causes data to be improperly matched or compared.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Other · **IMPACT** Unexpected State · **IMPACT** Varies by Context · **NOTE** When the regular expression is not correctly specified, data might have a different format or type than the rest of the program expects, producing resultant weaknesses or errors.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** When the regular expression is used in protection mechanisms such as filtering or validation, this may allow an attacker to bypass the intended restrictions on the incoming data.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** In PHP, regular expression checks can sometimes be bypassed with a null byte, leading to any number of weaknesses.

### Observed examples

- **REFERENCE** CVE-2002-2109 · **DESCRIPTION** Regexp isn't anchored to the beginning or end, which allows spoofed values that have trusted values as substrings. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2109
- **REFERENCE** CVE-2005-1949 · **DESCRIPTION** Regexp for IP address isn't anchored at the end, allowing appending of shell metacharacters. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1949
- **REFERENCE** CVE-2001-1072 · **DESCRIPTION** Bypass access restrictions via multiple leading slash, which causes a regular expression to fail. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1072
- **REFERENCE** CVE-2000-0115 · **DESCRIPTION** Local user DoS via invalid regular expressions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0115
- **REFERENCE** CVE-2002-1527 · **DESCRIPTION** Chain: Malformed input generates a regular expression error that leads to 

## Remediation

- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** Regular expressions can become error prone when defining a complex language even for those experienced in writing grammars. Determine if several smaller regular expressions simplify one large regular expression. Also, subject the regular expression to thorough testing techniques such as equivalence partitioning, boundary value analysis, and robustness. After testing and a reasonable confidence level is achieved, a regular expression may not be foolproof. If an exploit is allowed to slip through, then record the exploit and refactor the regular expression.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:697:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:187:VIEW ID:1000 NATURE:CanPrecede:CWE ID:182:VIEW ID:1000

**Related attack patterns (CAPEC):** 15 6 79

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Regular Expression Error

## Notes

::TYPE:Relationship:NOTE:While there is some overlap with allowlist/denylist problems, this entry is intended to deal with incorrectly written regular expressions, regardless of their intended use. Not every regular expression is intended for use as an allowlist or denylist. In addition, allowlists and denylists can be implemented using other mechanisms besides regular expressions.::TYPE:Research Gap:NOTE:Regexp errors are likely a primary factor in many MFVs, especially those that require multiple manipulations to exploit. However, they are rarely diagnosed at this level of detail.::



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
