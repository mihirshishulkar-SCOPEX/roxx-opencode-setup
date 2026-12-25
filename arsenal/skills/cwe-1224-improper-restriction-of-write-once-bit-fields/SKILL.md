---
name: cwe-1224-improper-restriction-of-write-once-bit-fields
description: "CWE-1224 — Improper Restriction of Write-Once Bit Fields. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1224 — Improper Restriction of Write-Once Bit Fields

**ID:** CWE-1224  ·  **Category:** cwe  ·  **Tags:** cwe, base, restriction, write, once, fields

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The hardware design control register sticky bits or write-once bit fields are improperly implemented, such that they can be reprogrammed by software.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Verilog · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** VHDL · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Integrated circuits and hardware IP software programmable controls and settings are commonly stored in register circuits. These register contents have to be initialized at hardware reset to define default values that are hard coded in the hardware description language (HDL) code of the hardware unit. A common security protection mechanism used to protect register settings from modification by software is to make the settings write-once or sticky. This allows writing to such registers only once, whereupon they become read-only. This is useful to allow initial boot software to configure systems settings to secure values while blocking runtime software from modifying such hardware settings.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** Such issues could be introduced during implementation of hardware design, since IP parameters and defaults are defined in HDL code and identified later during Testing or System Configuration phases.

## Detection methods

- **METHOD** Automated Analysis · **DESCRIPTION** Use automated tools to test that values are not reprogrammable and that write-once fields lock on writing zeros.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Varies by Context · **IMPACT** Modify Memory · **NOTE** System configuration cannot be programmed in a secure way. Failure to implement write-once restrictions in hardware design can expose such registers to being re-programmed by software and written multiple times. For example, write-once fields could be implemented to only be write-protected if they have been set to value 1, wherein they would work as write-1-once and not write-once.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** During hardware design, all register write-once or sticky fields must be evaluated for proper configuration.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 680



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
