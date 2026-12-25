---
name: cwe-414-missing-lock-check
description: "CWE-414 — Missing Lock Check. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-414 — Missing Lock Check

**ID:** CWE-414  ·  **Category:** cwe  ·  **Tags:** cwe, base, lock, check

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A product does not check to see if a lock is present before performing sensitive operations on a resource.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Modify Application Data · **IMPACT** DoS: Instability · **IMPACT** DoS: Crash, Exit, or Restart

### Observed examples

- **REFERENCE** CVE-2026-54906 · **DESCRIPTION** Ruby-based concurrency package does not verify that its calling thread had aquired a write lock. · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-54906
- **REFERENCE** CVE-2023-5447 · **DESCRIPTION** Chain: missing lock check (CWE-414) leads to Use-After-Free (CWE-416) · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-5447
- **REFERENCE** CVE-2004-1056 · **DESCRIPTION** Product does not properly check if a lock is present, allowing other attackers to access functionality. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1056

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Implement a reliable lock mechanism.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:667:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Missing Lock Check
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
