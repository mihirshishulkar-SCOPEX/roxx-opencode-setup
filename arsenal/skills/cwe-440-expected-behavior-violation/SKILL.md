---
name: cwe-440-expected-behavior-violation
description: "CWE-440 — Expected Behavior Violation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-440 — Expected Behavior Violation

**ID:** CWE-440  ·  **Category:** cwe  ·  **Tags:** cwe, base, expected, behavior, violation

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A feature, API, or function does not perform according to its specification.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Quality Degradation · **IMPACT** Varies by Context

### Observed examples

- **REFERENCE** CVE-2003-0187 · **DESCRIPTION** Program uses large timeouts on unconfirmed connections resulting from inconsistency in linked lists implementations. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0187
- **REFERENCE** CVE-2003-0465 · **DESCRIPTION** strncpy in Linux kernel acts different than libc on x86, leading to expected behavior difference - sort of a multiple interpretation error? · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0465
- **REFERENCE** CVE-2005-3265 · **DESCRIPTION** Buffer overflow in product stems the use of a third party library function that is expected to have internal protection against overflows, but doesn't. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3265

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:684:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Expected behavior violation

## Notes

::TYPE:Theoretical:NOTE:The behavior of an application that is not consistent with the expectations of the developer may lead to incorrect use of the software.::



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
