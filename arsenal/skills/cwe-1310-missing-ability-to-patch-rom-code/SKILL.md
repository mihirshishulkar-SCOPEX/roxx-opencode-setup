---
name: cwe-1310-missing-ability-to-patch-rom-code
description: "CWE-1310 — Missing Ability to Patch ROM Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1310 — Missing Ability to Patch ROM Code

**ID:** CWE-1310  ·  **Category:** cwe  ·  **Tags:** cwe, base, ability, patch, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

Missing an ability to patch ROM code may leave a System or System-on-Chip (SoC) in a vulnerable state.

### Extended description

A System or System-on-Chip (SoC) that implements a boot process utilizing security mechanisms such as Root-of-Trust (RoT) typically starts by executing code from a Read-only-Memory (ROM) component.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This issue could be introduced during hardware architecture and design and can be identified later during Testing.
- **PHASE** Implementation · **NOTE** This issue could be introduced during implementation and can be identified later during Testing.
- **PHASE** Integration · **NOTE** This issue could be introduced during integration and can be identified later during Testing.
- **PHASE** Manufacturing · **NOTE** This issue could be introduced during manufacturing and can be identified later during Testing.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Reduce Maintainability · **LIKELIHOOD** High · **NOTE** Because the code in ROM is immutable, the ROM does not have the ability to patch after the system gets shipped. Hence any security vulnerabilities discovered in the ROM code can never be fixed for the systems that are already in use. Thus the system can be left in a vulnerable state where an adversary can compromise the SoC..

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Secure patch support to allow ROM code to be patched on the next boot. · **EFFECTIVENESS** Moderate
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Support patches that can be programmed in-field or during manufacturing through hardware fuses. This feature can be used for limited patching of devices after shipping, or for the next batch of silicon devices manufactured, without changing the full device ROM. · **EFFECTIVENESS** Moderate

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1329:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 682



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
