---
name: cwe-394-unexpected-status-code-or-return-value
description: "CWE-394 — Unexpected Status Code or Return Value. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-394 — Unexpected Status Code or Return Value

**ID:** CWE-394  ·  **Category:** cwe  ·  **Tags:** cwe, base, unexpected, status, code, return, value

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly check when a function or operation returns a value that is legitimate for the function, but is not expected by the product.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Unexpected State · **IMPACT** Alter Execution Logic

### Observed examples

- **REFERENCE** CVE-2004-1395 · **DESCRIPTION** Certain packets (zero byte and other lengths) cause a recvfrom call to produce an unexpected return code that causes a server's listening loop to exit. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1395
- **REFERENCE** CVE-2002-2124 · **DESCRIPTION** Unchecked return code from recv() leads to infinite loop. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2124
- **REFERENCE** CVE-2005-2553 · **DESCRIPTION** Kernel function does not properly handle when a null is returned by a function call, causing it to call another function that it shouldn't. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2553
- **REFERENCE** CVE-2005-1858 · **DESCRIPTION** Memory not properly cleared when read() function call returns fewer bytes than expected. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1858
- **REFERENCE** CVE-2000-0536 · **DES

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:754:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unexpected Status Code or Return Value
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP4 · **ENTRY NAME** Unchecked Status Condition
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** EXP00-PL · **ENTRY NAME** Do not return undef · **MAPPING FIT** Imprecise

## Notes

::TYPE:Relationship:NOTE:Usually primary, but can be resultant from issues such as behavioral change or API abuse. This can produce resultant vulnerabilities.::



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
