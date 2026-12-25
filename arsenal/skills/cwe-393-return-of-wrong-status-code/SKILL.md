---
name: cwe-393-return-of-wrong-status-code
description: "CWE-393 — Return of Wrong Status Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-393 — Return of Wrong Status Code

**ID:** CWE-393  ·  **Category:** cwe  ·  **Tags:** cwe, base, return, wrong, status, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A function or operation returns an incorrect return value or status code that does not indicate the true result of execution, causing the product to modify its behavior based on the incorrect result.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Fuzzing · **DESCRIPTION** Fuzz testing (fuzzing) is a powerful technique for generating large numbers of diverse inputs - either randomly or algorithmically - and dynamically invoking the code with those inputs. Even with random inputs, it is often capable of generating unexpected results such as crashes, memory corruption, or resource consumption. Fuzzing effectively produces repeatable test cases that clearly indicate bugs, which helps developers to diagnose the issues. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Unexpected State · **IMPACT** Alter Execution Logic · **NOTE** This weakness can lead to unpredictable behavior. If the function is used to make security-critical decisions or provide security-critical information, then the wrong status code can cause the product to assume that an action is safe or correct, even when it is not. This weakness could place the system in a state that could lead unexpected logic to be executed or other unintended behaviors.

### Observed examples

- **REFERENCE** CVE-2003-1132 · **DESCRIPTION** DNS server returns wrong response code for non-existent AAAA record, which effectively says that the domain is inaccessible. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1132
- **REFERENCE** CVE-2001-1509 · **DESCRIPTION** Hardware-specific implementation of system call causes incorrect results from geteuid. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1509
- **REFERENCE** CVE-2001-1559 · **DESCRIPTION** Chain: System call returns wrong value (CWE-393), leading to a resultant NULL dereference (CWE-476). · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1559
- **REFERENCE** CVE-2014-1266 · **DESCRIPTION** Chain: incorrect goto in Apple SSL product bypasses certificate validation, allowing Adversary-in-the-Middle (AITM) attack (Apple goto fail bug). CWE-705 (Incorrect Control Flow Scoping) -> CWE-561 (Dead Code) -> CWE-295 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:684:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:703:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Wrong Status Code
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP6 · **ENTRY NAME** Incorrect Exception Behavior

## Notes

::TYPE:Relationship:NOTE:This can be primary or resultant, but it is probably most often primary to other issues.::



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
