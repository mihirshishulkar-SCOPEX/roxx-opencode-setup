---
name: cwe-1191-on-chip-debug-and-test-interface-with-improper-access-c
description: "CWE-1191 — On-Chip Debug and Test Interface With Improper Access Control. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1191 — On-Chip Debug and Test Interface With Improper Access Control

**ID:** CWE-1191  ·  **Category:** cwe  ·  **Tags:** cwe, base, chip, debug, test, interface, access, control

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The chip does not implement or does not correctly perform access control to check whether users are authorized to access internal registers and test modes through the physical debug/test interface.

### Extended description

If authorization, authentication, or some other form of access control is not implemented or not implemented correctly, a user may be able to bypass on-chip protection mechanisms through the debug interface.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- A device's internal information may be accessed through a scan chain of interconnected internal registers, usually through a JTAG interface. The JTAG interface provides access to these registers in a serial fashion in the form of a scan chain for the purposes of debugging programs running on a device. Since almost all information contained within a device may be accessed over this interface, device manufacturers typically insert some form of authentication and authorization to prevent unintended use of this sensitive information. This mechanism is implemented in addition to on-chip protections that are already present.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** Sometimes, designers choose not to expose the debug pins on the motherboard. Instead, they choose to hide these pins in the intermediate layers of the board. This is primarily done to work around the lack of debug authorization inside the chip. In such a scenario (without debug authorization), when the debug interface is exposed, chip internals are accessible to an attacker.
- **PHASE** Implementation

## Detection methods

- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** Authentication and authorization of debug and test interfaces should be part of the architecture and design review process. Withholding of private register documentation from the debug and test interface public specification (Security by obscurity) should not be considered as sufficient security.
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** Dynamic tests should be done in the pre-silicon and post-silicon stages to verify that the debug and test interfaces are not open by default.
- **METHOD** Fuzzing · **DESCRIPTION** Tests that fuzz Debug and Test Interfaces should ensure that no access without appropriate authentication and authorization is possible. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **LIKELIHOOD** High
- **SCOPE** Confidentiality · **IMPACT** Read Memory · **LIKELIHOOD** High
- **SCOPE** Authorization · **IMPACT** Execute Unauthorized Code or Commands · **LIKELIHOOD** High
- **SCOPE** Integrity · **IMPACT** Modify Memory · **LIKELIHOOD** High
- **SCOPE** Integrity · **IMPACT** Modify Application Data · **LIKELIHOOD** High
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **LIKELIHOOD** High

### Observed examples

- **REFERENCE** CVE-2019-18827 · **DESCRIPTION** Chain: JTAG interface is not disabled (CWE-1191) during ROM code execution, introducing a race condition (CWE-362) to extract encryption keys · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-18827

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** If feasible, the manufacturer should disable the JTAG interface or implement authentication and authorization for the JTAG interface. If authentication logic is added, it should be resistant to timing attacks. Security-sensitive data stored in registers, such as keys, etc. should be cleared when entering debug mode. · **EFFECTIVENESS** High

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 1 180

## Notes

::TYPE:Relationship:NOTE:CWE-1191 and CWE-1244 both involve physical debug access, but the weaknesses are different. CWE-1191 is effectively about missing authorization for a debug interface, i.e. JTAG. CWE-1244 is about providing internal assets with the wrong debug access level, exposing the asset to untrusted debug agents.::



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
