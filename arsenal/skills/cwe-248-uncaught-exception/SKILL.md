---
name: cwe-248-uncaught-exception
description: "CWE-248 — Uncaught Exception. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-248 — Uncaught Exception

**ID:** CWE-248  ·  **Category:** cwe  ·  **Tags:** cwe, base, uncaught, exception

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

An exception is thrown from a function, but it is not caught.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Availability · **SCOPE** Confidentiality · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Read Application Data · **NOTE** An uncaught exception could cause the system to be placed in a state that could lead to a crash, exposure of sensitive information, or other unintended behaviors.

### Observed examples

- **REFERENCE** CVE-2023-41151 · **DESCRIPTION** SDK for OPC Unified Architecture (OPC UA) server has uncaught exception when a socket is blocked for writing but the server tries to send an error · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-41151
- **REFERENCE** CVE-2023-21087 · **DESCRIPTION** Java code in a smartphone OS can encounter a boot loop due to an uncaught exception · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-21087

## Remediation

- **PHASE** Requirements · **DESCRIPTION** The choice between a language which has named or unnamed exceptions needs to be done. While unnamed exceptions exacerbate the chance of not properly dealing with an exception, named exceptions suffer from the up call version of the weak base class problem.
- **PHASE** Requirements · **DESCRIPTION** A language can be used which requires, at compile time, to catch all serious exceptions. However, one must make sure to use the most current version of the API as new exceptions could be added.
- **PHASE** Implementation · **DESCRIPTION** Catch all relevant exceptions. This is the recommended solution. Ensure that all exceptions are handled in such a way that you can be sure of the state of your system at any given moment.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:705:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:755:VIEW ID:1000 NATURE:ChildOf:CWE ID:703:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:703:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Often Misused: Exception Handling
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR05-J · **ENTRY NAME** Do not let checked exceptions escape from a finally block
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR06-J · **ENTRY NAME** Do not throw undeclared checked exceptions
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** EXP31-PL · **ENTRY NAME** Do not suppress or ignore exceptions · **MAPPING FIT** Exact
- **TAXONOMY NAME** Soft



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
