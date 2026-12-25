---
name: cwe-1221-incorrect-register-defaults-or-module-parameters
description: "CWE-1221 — Incorrect Register Defaults or Module Parameters. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1221 — Incorrect Register Defaults or Module Parameters

**ID:** CWE-1221  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, register, defaults, module, parameters

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Hardware description language code incorrectly defines register defaults or hardware Intellectual Property (IP) parameters to insecure values.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Verilog · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** VHDL · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Integrated circuits and hardware IP software programmable controls and settings are commonly stored in register circuits. These register contents have to be initialized at hardware reset to defined default values that are hard coded in the hardware description language (HDL) code of the hardware unit. Hardware description languages also support definition of parameter variables, which can be defined in code during instantiation of the hardware IP module. Such parameters are generally used to configure a specific instance of a hardware IP in the design.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Such issues could be introduced during implementation of hardware design, since IP parameters and defaults are defined in HDL code and identified later during Testing or System Configuration phases.

## Detection methods

- **METHOD** Automated Analysis · **DESCRIPTION** Use automated tools to test that values are configured per design specifications. Hardware designs can have a large number of such parameters and register defaults settings, and it is important to have design tool support to check these settings in an automated way and be able to identify which settings are security sensitive.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Varies by Context · **NOTE** The system security settings of a hardware design can be affected by incorrectly defined default values or IP parameters. The hardware IP would be in an insecure state at power reset, and this can be exposed or exploited by untrusted software running on the system. Degradation of system functionality or loss of access control enforcement can occur.
- **SCOPE** Other · **IMPACT** Reduce Maintainability · **NOTE** Both register defaults and parameters are hardcoded values, which cannot be changed using software or firmware patches but must be changed in hardware silicon. Thus, such security issues are considerably more difficult to address later in the lifecycle.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** During hardware design, all the system parameters and register defaults must be reviewed to identify security sensitive settings.
- **PHASE** Implementation · **DESCRIPTION** The default values of these security sensitive settings need to be defined as part of the design review phase.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1419:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 166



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
