---
name: cwe-366-race-condition-within-a-thread
description: "CWE-366 — Race Condition within a Thread. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-366 — Race Condition within a Thread

**ID:** CWE-366  ·  **Category:** cwe  ·  **Tags:** cwe, base, race, condition, within, thread

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

If two threads of execution use a resource simultaneously, there exists the possibility that resources may be used while invalid, in turn making the state of execution undefined.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Affected resources**

- System Process

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Alter Execution Logic · **IMPACT** Unexpected State · **NOTE** The main problem is that -- if a lock is overcome -- data could be altered in a bad state.

### Observed examples

- **REFERENCE** CVE-2022-2621 · **DESCRIPTION** Chain: two threads in a web browser use the same resource (CWE-366), but one of those threads can destroy the resource before the other has completed (CWE-416). · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-2621

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use locking functionality. This is the recommended solution. Implement some form of locking mechanism around code which alters or reads persistent data in a multithreaded environment.
- **PHASE** Architecture and Design · **DESCRIPTION** Create resource-locking validation checks. If no inherent locking mechanisms exist, use flags and signals to enforce your own blocking scheme when resources are being used by other threads of execution.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:362:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 26 29

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Race condition within a thread
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** CON32-C · **ENTRY NAME** Prevent data races when accessing bit-fields from multiple threads · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** CON40-C · **ENTRY NAME** Do not refer to an atomic variable twice in an expression · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** CON43-C · **ENTRY NAME** Do not allow data races in multithreaded code · **MAPPING FIT** Exact
- **TAXONOMY NAM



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
