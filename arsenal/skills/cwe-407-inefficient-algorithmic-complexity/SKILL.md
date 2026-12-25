---
name: cwe-407-inefficient-algorithmic-complexity
description: "CWE-407 — Inefficient Algorithmic Complexity. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-407 — Inefficient Algorithmic Complexity

**ID:** CWE-407  ·  **Category:** cwe  ·  **Tags:** cwe, class, inefficient, algorithmic, complexity

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

An algorithm in a product has an inefficient worst-case computational complexity that may be detrimental to system performance and can be triggered by an attacker, typically using crafted manipulations that ensure that the worst case is being reached.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Functional areas**

- Cryptography

**Alternate terms**

- **TERM** Quadratic Complexity · **DESCRIPTION** Used when the algorithmic complexity is related to the square of the number of inputs (N^2)

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** The typical consequence is CPU consumption, but memory consumption and consumption of other resources can also occur.

### Observed examples

- **REFERENCE** CVE-2021-32617 · **DESCRIPTION** C++ library for image metadata has quadratic complexity issue with unnecessarily repetitive parsing each time an invalid character is encountered · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-32617
- **REFERENCE** CVE-2020-10735 · **DESCRIPTION** Python has quadratic complexity issue when converting string to int with many digits in unexpected bases · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-10735
- **REFERENCE** CVE-2020-5243 · **DESCRIPTION** server allows ReDOS with crafted User-Agent strings, due to overlapping capture groups that cause excessive backtracking. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-5243
- **REFERENCE** CVE-2014-1474 · **DESCRIPTION** Perl-based email address parser has quadratic complexity issue via a string that does not contain a valid address · **LINK** https://www.cve.org/CVERecord?id

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:405:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Algorithmic Complexity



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
