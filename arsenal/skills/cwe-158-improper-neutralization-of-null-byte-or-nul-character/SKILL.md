---
name: cwe-158-improper-neutralization-of-null-byte-or-nul-character
description: "CWE-158 — Improper Neutralization of Null Byte or NUL Character. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-158 — Improper Neutralization of Null Byte or NUL Character

**ID:** CWE-158  ·  **Category:** cwe  ·  **Tags:** cwe, variant, neutralization, null, byte, character

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product receives input from an upstream component, but it does not neutralize or incorrectly neutralizes NUL characters or null bytes when they are sent to a downstream component.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Unexpected State · **NOTE** As data is parsed, an injected NUL character or null byte may cause the product to believe the input is terminated earlier than it actually is, or otherwise cause the input to be misinterpreted. This could then be used to inject potentially dangerous input that occurs after the null byte or otherwise bypass validation routines and other protection mechanisms.

### Observed examples

- **REFERENCE** CVE-2008-1284 · **DESCRIPTION** NUL byte in theme name causes directory traversal impact to be worse · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-1284
- **REFERENCE** CVE-2005-2008 · **DESCRIPTION** Source code disclosure using trailing null. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2008
- **REFERENCE** CVE-2005-3293 · **DESCRIPTION** Source code disclosure using trailing null (CWE-158) or trailing dot (CWE-42). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3293
- **REFERENCE** CVE-2005-2061 · **DESCRIPTION** Trailing null allows file include. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2061
- **REFERENCE** CVE-2002-1774 · **DESCRIPTION** Null character in MIME header allows detection bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1774
- **REFERENCE** CVE-2000-0149 · **DESCRIPTION** Web server allows remote attackers to vi

## Remediation

- PHASE
- **DESCRIPTION** Developers should anticipate that null characters or null bytes will be injected/removed/manipulated in the input vectors of their product. Use an appropriate combination of denylists and allowlists to ensure only valid, expected and appropriate input is processed by the system.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected out

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:138:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 52 53

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Null Character / Null Byte
- **TAXONOMY NAME** WASC · **ENTRY ID** 28 · **ENTRY NAME** Null Byte Injection
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Relationship:NOTE:This can be a factor in multiple interpretation errors, other interaction errors, filename equivalence, etc.::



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
