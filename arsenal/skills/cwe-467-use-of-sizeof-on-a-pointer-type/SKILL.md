---
name: cwe-467-use-of-sizeof-on-a-pointer-type
description: "CWE-467 — Use of sizeof() on a Pointer Type. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-467 — Use of sizeof() on a Pointer Type

**ID:** CWE-467  ·  **Category:** cwe  ·  **Tags:** cwe, variant, sizeof, pointer, type

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The code calls sizeof() on a pointer type, when the programmer intended to determine the size of the data that is being pointed to.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** The use of sizeof() on a pointer can sometimes generate useful information. An obvious case is to find out the wordsize on a platform. More often than not, the appearance of sizeof(pointer) indicates an incorrect calculation - i.e., a bug.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Modify Memory · **IMPACT** Read Memory · **NOTE** This error can often cause one to allocate a buffer that is much smaller than what is needed, leading to resultant weaknesses such as buffer overflows.

### Observed examples

- **REFERENCE** CVE-2025-33132 · **DESCRIPTION** Database utility uses sizeof() on a pointer type, leading to incorrect size calculation and a crash. · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-33132

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use expressions such as sizeof(*pointer) instead of sizeof(pointer), unless you intend to run sizeof() on a pointer type to gain some platform independence or if you are allocating a variable on the stack.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:131:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Use of sizeof() on a pointer type
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ARR01-C · **ENTRY NAME** Do not apply the sizeof operator to a pointer when taking the size of an array
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM35-C · **ENTRY NAME** Allocate sufficient memory for an object · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP10 · **ENTRY NAME** Incorrect Buffer Length Computation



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
