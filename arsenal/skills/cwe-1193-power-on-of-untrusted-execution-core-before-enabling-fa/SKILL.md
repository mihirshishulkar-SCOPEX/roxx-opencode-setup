---
name: cwe-1193-power-on-of-untrusted-execution-core-before-enabling-fa
description: "CWE-1193 — Power-On of Untrusted Execution Core Before Enabling Fabric Access Control. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1193 — Power-On of Untrusted Execution Core Before Enabling Fabric Access Control

**ID:** CWE-1193  ·  **Category:** cwe  ·  **Tags:** cwe, base, power, untrusted, execution, core, before, enabling

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product enables components that contain untrusted firmware before memory and fabric access controls have been enabled.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- After initial reset, System-on-Chip (SoC) fabric access controls and other security features need to be programmed by trusted firmware as part of the boot sequence.

**Modes of introduction**

- **PHASE** Architecture and Design

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **LIKELIHOOD** High · **NOTE** If untrusted IPs or peripheral microcontrollers are enabled too soon, then the untrusted component can master transactions on the hardware bus and target memory or other assets to compromise the SoC boot firmware.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** The boot sequence should enable fabric access controls and memory protections before enabling third-party hardware IPs and peripheral microcontrollers that use untrusted firmware.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:696:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 1 180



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
