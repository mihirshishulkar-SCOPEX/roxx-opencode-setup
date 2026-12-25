---
name: cwe-392-missing-report-of-error-condition
description: "CWE-392 — Missing Report of Error Condition. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-392 — Missing Report of Error Condition

**ID:** CWE-392  ·  **Category:** cwe  ·  **Tags:** cwe, base, report, error, condition

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product encounters an error but does not provide a status code or return value to indicate that an error has occurred.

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

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** Errors that are not properly reported could place the system in an unexpected state that could lead to unintended behaviors.

### Observed examples

- **REFERENCE** CVE-2024-52316 · **DESCRIPTION** Web-based product can throw an exception during authentication but does not report the failure in the HTTP status code, allowing authentication bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-52316
- **REFERENCE** [REF-1374] · **DESCRIPTION** Chain: JavaScript-based cryptocurrency library can fall back to the insecure Math.random() function instead of reporting a failure (CWE-392), thus reducing the entropy (CWE-332) and leading to generation of non-unique cryptographic keys for Bitcoin wallets (CWE-1391) · **LINK** https://www.unciphered.com/blog/randstorm-you-cant-patch-a-house-of-cards
- **REFERENCE** CVE-2004-0063 · **DESCRIPTION** Function returns OK even if another function returns a different status code than expected, leading to accepting an invalid PIN number. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0063


## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:755:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:684:VIEW ID:1000 NATURE:ChildOf:CWE ID:703:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:703:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Missing Error Status Code
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** TPS03-J · **ENTRY NAME** Ensure that tasks executing in a thread pool do not fail silently
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP6 · **ENTRY NAME** Incorrect Exception Behavior
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0030 · **ENTRY NAME** Ensure Thread Pool Tasks Do Not Fail Silently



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
