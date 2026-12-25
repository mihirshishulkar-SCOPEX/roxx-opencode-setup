---
name: cwe-1292-incorrect-conversion-of-security-identifiers
description: "CWE-1292 — Incorrect Conversion of Security Identifiers. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1292 — Incorrect Conversion of Security Identifiers

**ID:** CWE-1292  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, conversion, security, identifiers

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product implements a conversion mechanism to map certain bus-transaction signals to security identifiers, but this conversion between protocols is incorrectly implemented.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Bus/Interface Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- In a System-On-Chip (SoC), various integrated circuits and hardware engines generate transactions such as to access (reads/writes) assets or perform certain actions (e.g., reset, fetch, compute, etc.). Among various types of message information, a typical transaction is comprised of source identity (to identify the originator of the transaction) and a destination identity (to route the transaction to the respective entity). Sometimes the transactions are qualified with a security identifier. This security identifier helps the destination agent decide on the set of allowed actions (e.g., access an asset for read and writes). A typical bus connects several leader and follower agents. Some follower agents implement bus protocols differently from leader agents. A protocol conversion happens at a bridge to seamlessly connect different protocols on the bus. One example is a system that imple

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** Such issues could be introduced during hardware architecture and design, then identified later during Testing or System Configuration phases.
- **PHASE** Implementation · **NOTE** Such issues could be introduced during hardware implementation, then identified later during Testing or System Configuration phases.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Modify Memory · **IMPACT** Read Memory · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Quality Degradation · **LIKELIHOOD** High · **NOTE** An untrusted agent may gain unauthorized access to an asset

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Security identifier decoders must be reviewed for design inconsistency and common weaknesses.
- **PHASE** Implementation · **DESCRIPTION** Access and programming flows must be tested in pre-silicon and post-silicon testing.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1294:VIEW ID:1000:ORDINAL:Primary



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
