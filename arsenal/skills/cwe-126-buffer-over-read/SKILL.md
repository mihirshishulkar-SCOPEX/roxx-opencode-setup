---
name: cwe-126-buffer-over-read
description: "CWE-126 — Buffer Over-read. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-126 — Buffer Over-read

**ID:** CWE-126  ·  **Category:** cwe  ·  **Tags:** cwe, variant, buffer, over, read

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product reads from a buffer using buffer access mechanisms such as indexes or pointers that reference memory locations after the targeted buffer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtime error-checking mechanisms related to memory safety errors, such as AddressSanitizer (ASan) for C/C++ [REF-1518]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory
- **SCOPE** Confidentiality · **IMPACT** Bypass Protection Mechanism · **NOTE** By reading out-of-bounds memory, an attacker might be able to get secret values, such as memory addresses, which can bypass protection mechanisms such as ASLR in order to improve the reliability and likelihood of exploiting a separate weakness to achieve code execution instead of just denial of service.
- **SCOPE** Availability · **SCOPE** Integrity · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** An attacker might be able to cause a crash or other denial of service by causing the product to read a memory location that is not allowed (such as a segmentation fault), or to cause other conditions in which the read operation returns more data than is expected.

### Observed examples

- **REFERENCE** CVE-2026-7320 · **DESCRIPTION** Out-of-bounds read in audio processor used in a common web browser, allowing a read of the global data section · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-7320
- **REFERENCE** CVE-2022-1733 · **DESCRIPTION** Text editor has out-of-bounds read past end of line while indenting C code · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-1733
- **REFERENCE** CVE-2014-0160 · **DESCRIPTION** Chain: Heartbleed bug receives an inconsistent length parameter (CWE-130) enabling an out-of-bounds read (CWE-126), returning memory that could include private cryptographic keys and other sensitive data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-0160
- **REFERENCE** CVE-2009-2523 · **DESCRIPTION** Chain: product does not handle when an input string is not NULL terminated, leading to buffer over-read or heap-based buffer overflow. · **LINK

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:125:VIEW ID:1000 NATURE:ChildOf:CWE ID:788:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Buffer over-read
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP8 · **ENTRY NAME** Faulty Buffer Access

## Notes

::TYPE:Relationship:NOTE:These problems may be resultant from missing sentinel values (CWE-463) or trusting a user-influenced input length variable.::TYPE:Other:NOTE:A buffer over-read typically occurs when the pointer or its index is incremented to a position past the end of the buffer or when pointer arithmetic results in a position after the valid memory location.::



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
