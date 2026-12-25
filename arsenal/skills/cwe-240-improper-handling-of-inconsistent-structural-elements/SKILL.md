---
name: cwe-240-improper-handling-of-inconsistent-structural-elements
description: "CWE-240 — Improper Handling of Inconsistent Structural Elements. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-240 — Improper Handling of Inconsistent Structural Elements

**ID:** CWE-240  ·  **Category:** cwe  ·  **Tags:** cwe, class, handling, inconsistent, structural, elements

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not handle or incorrectly handles when two or more structural elements should be consistent, but are not.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** If multiple structural elements are inconsistent, then using these elements could place the system into an unexpected state that could lead to a crash, consume available resources, or other unintended behaviors.

### Observed examples

- **REFERENCE** CVE-2014-0160 · **DESCRIPTION** Chain: Heartbleed bug receives an inconsistent length parameter (CWE-130) enabling an out-of-bounds read (CWE-126), returning memory that could include private cryptographic keys and other sensitive data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-0160
- **REFERENCE** CVE-2009-2299 · **DESCRIPTION** Web application firewall consumes excessive memory when an HTTP request contains a large Content-Length value but no POST data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2299

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:237:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:707:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Inconsistent Elements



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
