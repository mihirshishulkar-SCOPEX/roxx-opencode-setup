---
name: cwe-1247-improper-protection-against-voltage-and-clock-glitches
description: "CWE-1247 — Improper Protection Against Voltage and Clock Glitches. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1247 — Improper Protection Against Voltage and Clock Glitches

**ID:** CWE-1247  ·  **Category:** cwe  ·  **Tags:** cwe, base, protection, against, voltage, clock, glitches

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The device does not contain or contains incorrectly implemented circuitry or sensors to detect and mitigate voltage and clock glitches and protect sensitive information or software contained on the device.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Power Management Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Clock/Counter Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Sensor Hardware · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- A device might support features such as secure boot, which are supplemented with hardware and firmware support. This involves establishing a chain of trust, starting with an immutable root of trust by checking the signature of the next stage (culminating with the OS and runtime software) against a golden value before transferring control. The intermediate stages typically set up the system in a secure state by configuring several access control settings. Similarly, security logic for exercising a debug or testing interface may be implemented in hardware, firmware, or both.

**Modes of introduction**

- **PHASE** Operation

**Functional areas**

- Power
- Clock

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Put the processor in an infinite loop, which is then followed by instructions that should not ever be executed, since the loop is not expected to exit. After the loop, toggle an I/O bit (for oscilloscope monitoring purposes), print a console message, and reenter the loop. Note that to ensure that the loop exit is actually captured, many NOP instructions should be coded after the loop branch instruction and before the I/O bit toggle and the print statement. Margining the clock consists of varying the clock frequency until an anomaly occurs. This could be a continuous frequency change or it could be a single cycle. The single cycle method is described here. For every 1000th clock pulse, the clock cycle is shortened by 10 percent. If no effect is observed, the width is shortened by 20%. This process is continued in 10% increments up to and including 50%. Note that the cycle time may be increased as well, down to seconds per cycle. Separately, the voltage is margined. Note that the voltage could be increased or decreased. Increasing the voltage has limits, as the circuitry may not be able to withstand a drastically increased voltage. This 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Read Memory · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands

### Observed examples

- **REFERENCE** CVE-2019-17391 · **DESCRIPTION** Lack of anti-glitch protections allows an attacker to launch a physical attack to bypass the secure boot and read protected eFuses. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-17391
- **REFERENCE** CVE-2021-33478 · **DESCRIPTION** IP communication firmware allows access to a boot shell via certain impulses · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-33478

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** A device needs to guard against fault attacks such as voltage glitches and clock glitches that an attacker may employ in an attempt to compromise the system. At the circuit-level, using Tunable Replica Circuits (TRCs) or special flip-flops such as Razor flip-flops helps mitigate glitch attacks. Working at the SoC or platform base, level sensors may be implemented to detect glitches. Implementing redundancy in security-sensitive code (e.g., where checks are performed)also can help with mitigation of glitch attacks.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1384:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 624 625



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
