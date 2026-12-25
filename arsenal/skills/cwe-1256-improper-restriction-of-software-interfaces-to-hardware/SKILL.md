---
name: cwe-1256-improper-restriction-of-software-interfaces-to-hardware
description: "CWE-1256 — Improper Restriction of Software Interfaces to Hardware Features. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1256 — Improper Restriction of Software Interfaces to Hardware Features

**ID:** CWE-1256  ·  **Category:** cwe  ·  **Tags:** cwe, base, restriction, software, interfaces, hardware, features

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product provides software-controllable device functionality for capabilities such as power and clock management, but it does not properly limit functionality that can lead to modification of hardware memory or register bits, or the ability to observe physical side channels.

### Extended description

It is frequently assumed that physical attacks such as fault injection and side-channel analysis require an attacker to have physical access to the target device. This assumption may be false if the device has improperly secured power management features, or similar features. For mobile devices, minimizing power consumption is critical, but these devices run a wide variety of applications with different performance requirements. Software-controllable mechanisms to dynamically scale device voltage and frequency and monitor power consumption are common features in today's chipsets, but they also enable attackers to mount fault injection and side-channel attacks without having physical access to the device. Fault injection attacks involve strategic manipulation of bits in a device to achieve a desired effect such as skipping an authentication step, elevating privileges, or altering the output of a cryptographic operation. Manipulation of the device clock and voltage supply is a well-known technique to inject faults and is cheap to implement with physical device access. Poorly protected power management features allow these attacks to be performed from software. Other features, such as

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Memory Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Power Management Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Clock/Counter Hardware · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** An architect may initiate introduction of this weakness via exacting requirements for software accessible power/clock management requirements
- **PHASE** Implementation · **NOTE** An implementer may introduce this weakness by assuming there are no consequences to unbounded power and clock management for secure components from untrusted ones.

**Functional areas**

- Power
- Clock

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Perform a security evaluation of system-level architecture and design with software-aided physical attacks in scope.
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use custom software to change registers that control clock settings or power settings to try to bypass security locks, or repeatedly write DRAM to try to change adjacent locations. This can be effective in extracting or changing data. The drawback is that it cannot be run before manufacturing, and it may require specialized software. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Modify Application Data · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2019-11157 · **DESCRIPTION** Plundervolt: Improper conditions check in voltage settings for some Intel(R) Processors may allow a privileged user to potentially enable escalation of privilege and/or information disclosure via local access [REF-1081]. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-11157
- **REFERENCE** CVE-2020-8694 · **DESCRIPTION** PLATYPUS Attack: Insufficient access control in the Linux kernel driver for some Intel processors allows information disclosure. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8694
- **REFERENCE** CVE-2020-8695 · **DESCRIPTION** Observable discrepancy in the RAPL interface for some Intel processors allows information disclosure. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8695
- **REFERENCE** CVE-2020-12912 · **DESCRIPTION** AMD extension to a Linux service does not require privileged access to the RAPL

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Ensure proper access control mechanisms protect software-controllable features altering physical operating conditions such as clock frequency and voltage.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:285:VIEW ID:1000:ORDINAL:Primary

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
