---
name: cwe-1209-failure-to-disable-reserved-bits
description: "CWE-1209 — Failure to Disable Reserved Bits. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1209 — Failure to Disable Reserved Bits

**ID:** CWE-1209  ·  **Category:** cwe  ·  **Tags:** cwe, base, failure, disable, reserved, bits

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The reserved bits in a hardware design are not disabled prior to production.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Reserved bits are labeled as such so they can be allocated for a later purpose. Typically, reserved bits are used for future capabilities and should not support any functional logic in the design. They are not supposed to do anything in the current design.

**Modes of introduction**

- **PHASE** Architecture and Design Implementation · **NOTE** The Designer and Implementer have to make a conscious choice to do this. Designers might covertly use reserved bits to debug or further develop new capabilities in production hardware. Designers might want to use these bits to debug or control/configure a future capability to help minimize time to market (TTM).
- **PHASE** Documentation · **NOTE** If documentation labels anything for future use, reserved, or the like, such labeling could indicate to an attacker a potential attack point.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Accountability · **SCOPE** Authentication · **SCOPE** Authorization · **SCOPE** Non-Repudiation · **IMPACT** Varies by Context · **NOTE** If the logic being controlled by these bits is still enabled in production, an adversary could use the logic to induce unwanted/unsupported behavior in the hardware. Adversaries with access to these bits will write to them in hopes of compromising hardware state. This type of weakness all depends on the capabilities of the logic being controlled or configured by the reserved bits.

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Include a feature to disable reserved bits.
- **PHASE** Integration · **DESCRIPTION** Any writes to these reserve bits are blocked (e.g., ignored, access-protected, etc.), or an exception can be asserted.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:710:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 121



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
