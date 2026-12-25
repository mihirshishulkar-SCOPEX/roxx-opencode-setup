---
name: cwe-395-use-of-nullpointerexception-catch-to-detect-null-pointer
description: "CWE-395 — Use of NullPointerException Catch to Detect NULL Pointer Dereference. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-395 — Use of NullPointerException Catch to Detect NULL Pointer Dereference

**ID:** CWE-395  ·  **Category:** cwe  ·  **Tags:** cwe, variant, nullpointerexception, catch, detect, null, pointer, dereference

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

Catching NullPointerException should not be used as an alternative to programmatic checks to prevent dereferencing a null pointer.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Programmers typically catch NullPointerException under three circumstances: The program contains a null pointer dereference. Catching the resulting exception was easier than fixing the underlying problem. The program explicitly throws a NullPointerException to signal an error condition. The code is part of a test harness that supplies unexpected input to the classes under test. Of these three circumstances, only the last is acceptable.

## Detection methods

- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Binary Weakness Analysis - including disassembler + source code weakness analysis · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Framework-based Fuzzer · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Manual Source Code Review (not inspections) · **EFFECTIVENESS** SOAR Partial
- **METHOD** Automated Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Source code Weakness Analyzer Context-configured Source Code Weakness Analyzer · **EFFECTIVENESS** High
- **METHOD

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU)
- **SCOPE** Other · **IMPACT** Quality Degradation

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Do not extensively rely on catching exceptions (especially for validating user input) to handle errors. Handling exceptions can decrease the performance of an application.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:705:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:755:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Catching NullPointerException
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR08-J · **ENTRY NAME** Do not catch NullPointerException or any of its ancestors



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
