---
name: cwe-174-double-decoding-of-the-same-data
description: "CWE-174 — Double Decoding of the Same Data. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-174 — Double Decoding of the Same Data

**ID:** CWE-174  ·  **Category:** cwe  ·  **Tags:** cwe, base, double, decoding, same, data

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product decodes the same input twice.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Varies by Context · **NOTE** Double decoding can limit the effectiveness of any protection mechanism that occurs in between the decoding operations.

### Observed examples

- **REFERENCE** CVE-2004-1315 · **DESCRIPTION** Forum software improperly URL decodes the highlight parameter when extracting text to highlight, which allows remote attackers to execute arbitrary PHP code by double-encoding the highlight value so that special characters are inserted into the result. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1315
- **REFERENCE** CVE-2004-1939 · **DESCRIPTION** XSS protection mechanism attempts to remove / that could be used to close tags, but it can be bypassed using double encoded slashes (%252F) · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1939
- **REFERENCE** CVE-2001-0333 · **DESCRIPTION** Directory traversal using double encoding. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0333
- **REFERENCE** CVE-2004-1938 · **DESCRIPTION** %2527 (double-encoded single quote) used in SQL injection. · **LINK** https://www.cve.org/CVERecor

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Input Validation · **DESCRIPTION** Avoid making decisions based on names of resources (e.g. files) if those resources can have alternate names.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright.
- **PHASE** Implementation · **STRATEGY** Output Encoding · **DESCRIPTION** Use and specify an output en

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:172:VIEW ID:1000 NATURE:ChildOf:CWE ID:675:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Double Encoding

## Notes

::TYPE:Research Gap:NOTE:Probably under-studied.::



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
