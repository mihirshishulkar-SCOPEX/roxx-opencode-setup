---
name: cwe-345-insufficient-verification-of-data-authenticity
description: "CWE-345 — Insufficient Verification of Data Authenticity. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-345 — Insufficient Verification of Data Authenticity

**ID:** CWE-345  ·  **Category:** cwe  ·  **Tags:** cwe, class, verification, data, authenticity

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not sufficiently verify the origin or authenticity of data, in a way that causes it to accept invalid data.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State

### Observed examples

- **REFERENCE** CVE-2022-30260 · **DESCRIPTION** Distributed Control System (DCS) does not sign firmware images and only relies on insecure checksums for integrity checks · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30260
- **REFERENCE** CVE-2022-30267 · **DESCRIPTION** Distributed Control System (DCS) does not sign firmware images and only relies on insecure checksums for integrity checks · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30267
- **REFERENCE** CVE-2022-30272 · **DESCRIPTION** Remote Terminal Unit (RTU) does not use signatures for firmware images and relies on insecure checksums · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30272

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 111 141 142 148 218 384 385 386 387 388 665 701

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Insufficient Verification of Data
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 12 · **ENTRY NAME** Content Spoofing
- **TAXONOMY NAME** PLC Top 20 · **ENTRY ID** 5 · **ENTRY NAME** Use cryptographic and / or checksum integrity checks for PLC code

## Notes

::TYPE:Relationship:NOTE:origin validation could fall under this.::TYPE:Maintenance:NOTE:The specific ways in which the origin is not properly identified should be laid out as separate weaknesses. In some sense, this is more like a category.::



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
