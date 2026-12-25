---
name: cwe-244-improper-clearing-of-heap-memory-before-release
description: "CWE-244 — Improper Clearing of Heap Memory Before Release. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-244 — Improper Clearing of Heap Memory Before Release

**ID:** CWE-244  ·  **Category:** cwe  ·  **Tags:** cwe, variant, clearing, heap, memory, before, release

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses realloc() to resize buffers that contain sensitive information.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Background**

- The realloc() function is commonly used to increase the size of a block of allocated memory. This operation often requires copying the contents of the old memory block into a new and larger block.

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Heap Inspection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** Read Memory · **IMPACT** Other · **NOTE** Since realloc() leaves the contents of the original block intact but inaccessible to the program, this prevents the program from being able to scrub sensitive data from memory. When sensitive data such as a password or an encryption key is not removed from memory, an attacker could use heap inspection to read the sensitive data using memory dumps or other methods.

### Observed examples

- **REFERENCE** CVE-2019-3733 · **DESCRIPTION** Cryptography library does not clear heap memory before release · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-3733

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:226:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:669:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Heap Inspection
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM03-C · **ENTRY NAME** Clear sensitive information stored in reusable resources returned for reuse
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data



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
