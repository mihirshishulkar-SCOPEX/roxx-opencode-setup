---
name: cwe-1272-sensitive-information-uncleared-before-debug-power-stat
description: "CWE-1272 — Sensitive Information Uncleared Before Debug/Power State Transition. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1272 — Sensitive Information Uncleared Before Debug/Power State Transition

**ID:** CWE-1272  ·  **Category:** cwe  ·  **Tags:** cwe, base, sensitive, information, uncleared, before, debug, power

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product performs a power or debug state transition, but it does not clear sensitive information that should no longer be accessible due to changes to information access restrictions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** VHDL · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Verilog · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Hardware Description Language · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- A device or system frequently employs many power and sleep states during its normal operation (e.g., normal power, additional power, low power, hibernate, deep sleep, etc.). A device also may be operating within a debug condition. State transitions can happen from one power or debug state to another.

**Modes of introduction**

- **PHASE** Architecture and Design

**Functional areas**

- Power

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Write a known pattern into each sensitive location. Enter the power/debug state in question. Read data back from the sensitive locations. If the reads are successful, and the data is the same as the pattern that was originally written, the test fails and the device needs to be fixed. Note that this test can likely be automated. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Accountability · **SCOPE** Authentication · **SCOPE** Authorization · **SCOPE** Non-Repudiation · **IMPACT** Read Memory · **IMPACT** Read Application Data · **LIKELIHOOD** High · **NOTE** If there is information available in the previous state which should not be available in the next state and is not properly removed before the transition into the next state, sensitive information may leak from the system. The sensitive information may be used to unlock additional capabilities of the device and take advantage of hidden functionalities which could be used to compromise device security.

### Observed examples

- **REFERENCE** CVE-2020-12926 · **DESCRIPTION** Product software does not set a flag as per TPM specifications, thereby preventing a failed authorization attempt from being recorded after a loss of power. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-12926

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** During state transitions, information not needed in the next state should be removed before the transition to the next state.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:226:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:200:VIEW ID:1000:ORDINAL:Primary NATURE:CanAlsoBe:CWE ID:1239:VIEW ID:1000

**Related attack patterns (CAPEC):** 150 37 545 546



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
