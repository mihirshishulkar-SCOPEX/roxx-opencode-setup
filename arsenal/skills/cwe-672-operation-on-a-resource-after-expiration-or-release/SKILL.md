---
name: cwe-672-operation-on-a-resource-after-expiration-or-release
description: "CWE-672 — Operation on a Resource after Expiration or Release. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-672 — Operation on a Resource after Expiration or Release

**ID:** CWE-672  ·  **Category:** cwe  ·  **Tags:** cwe, class, operation, resource, after, expiration, release

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses, accesses, or otherwise operates on a resource after that resource has been expired, released, or revoked.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Modify Application Data · **IMPACT** Read Application Data · **NOTE** If a released resource is subsequently reused or reallocated, then an attempt to use the original resource might allow access to sensitive data that is associated with a different user or entity.
- **SCOPE** Other · **SCOPE** Availability · **IMPACT** Other · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** When a resource is released it might not be in an expected state, later attempts to access the resource may lead to resultant errors that may lead to a crash.

### Observed examples

- **REFERENCE** CVE-2009-3547 · **DESCRIPTION** Chain: race condition (CWE-362) might allow resource to be released before operating on it, leading to NULL dereference (CWE-476) · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3547

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:666:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP15 · **ENTRY NAME** Faulty Resource Use
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO46-C · **ENTRY NAME** Do not access a closed file · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM30-C · **ENTRY NAME** Do not access freed memory · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** OMG ASCSM · **ENTRY ID** ASCSM-CWE-672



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
