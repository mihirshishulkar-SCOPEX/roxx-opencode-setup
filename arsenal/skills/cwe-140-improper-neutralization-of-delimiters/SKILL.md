---
name: cwe-140-improper-neutralization-of-delimiters
description: "CWE-140 — Improper Neutralization of Delimiters. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-140 — Improper Neutralization of Delimiters

**ID:** CWE-140  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, delimiters

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not neutralize or incorrectly neutralizes delimiters.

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

- **SCOPE** Integrity · **IMPACT** Unexpected State

### Observed examples

- **REFERENCE** CVE-2003-0307 · **DESCRIPTION** Attacker inserts field separator into input to specify admin privileges. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0307
- **REFERENCE** CVE-2000-0293 · **DESCRIPTION** Multiple internal space, insufficient quoting - program does not use proper delimiter between values. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0293
- **REFERENCE** CVE-2001-0527 · **DESCRIPTION** Attacker inserts carriage returns and | field separator characters to add new user/privileges. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0527
- **REFERENCE** CVE-2002-0267 · **DESCRIPTION** Linebreak in field of PHP script allows admin privileges when written to data file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0267

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Developers should anticipate that delimiters will be injected/removed/manipulated in the input vectors of their product. Use an appropriate combination of denylists and allowlists to ensure only valid, expected and appropriate input is processed by the system.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:138:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 15

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Delimiter Problems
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
