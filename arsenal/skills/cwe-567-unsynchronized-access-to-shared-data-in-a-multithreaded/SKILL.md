---
name: cwe-567-unsynchronized-access-to-shared-data-in-a-multithreaded
description: "CWE-567 — Unsynchronized Access to Shared Data in a Multithreaded Context. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-567 — Unsynchronized Access to Shared Data in a Multithreaded Context

**ID:** CWE-567  ·  **Category:** cwe  ·  **Tags:** cwe, base, unsynchronized, access, shared, data, multithreaded, context

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly synchronize shared data, such as static variables across threads, which can lead to undefined behavior and unpredictable data changes.

### Extended description

Within servlets, shared static variables are not protected from concurrent access, but servlets are multithreaded. This is a typical programming mistake in J2EE applications, since the multithreading is handled by the framework. When a shared variable can be influenced by an attacker, one thread could wind up modifying the variable to contain data that is not valid for a different thread that is also using the data within the variable. Note that this weakness is not unique to servlets.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **IMPACT** DoS: Instability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** If the shared variable contains sensitive data, it may be manipulated or displayed in another user session. If this data is used to control the application, its value can be manipulated to cause the application to crash or perform poorly.

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Remove the use of static variables used between servlets. If this cannot be avoided, use synchronized access for these variables.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:820:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:488:VIEW ID:1000

**Related attack patterns (CAPEC):** 25

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** VNA00-J · **ENTRY NAME** Ensure visibility when accessing shared primitive variables
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** VNA02-J · **ENTRY NAME** Ensure that compound operations on shared variables are atomic
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP19 · **ENTRY NAME** Missing Lock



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
