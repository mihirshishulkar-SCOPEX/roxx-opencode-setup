---
name: cwe-1233-security-sensitive-hardware-controls-with-missing-lock
description: "CWE-1233 — Security-Sensitive Hardware Controls with Missing Lock Bit Protection. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1233 — Security-Sensitive Hardware Controls with Missing Lock Bit Protection

**ID:** CWE-1233  ·  **Category:** cwe  ·  **Tags:** cwe, base, security, sensitive, hardware, controls, lock, protection

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product uses a register lock bit protection mechanism, but it does not ensure that the lock bit prevents modification of system registers or controls that perform changes to important hardware system configuration.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Integrated circuits and hardware intellectual properties (IPs) might provide device configuration controls that need to be programmed after device power reset by a trusted firmware or software module, commonly set by BIOS/bootloader. After reset, there can be an expectation that the controls cannot be used to perform any further modification. This behavior is commonly implemented using a trusted lock bit, which can be set to disable writes to a protected set of registers or address regions. The lock protection is intended to prevent modification of certain system configuration (e.g., memory/memory protection unit configuration).

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** Such issues could be introduced during hardware architecture and design and identified later during Testing or System Configuration phases.
- **PHASE** Implementation · **NOTE** Such issues could be introduced during implementation and identified later during Testing or System Configuration phases.

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Set the lock bit. Attempt to modify the information protected by the lock bit. If the information is changed, implement a design fix. Retest. Also, attempt to indirectly clear the lock bit or bypass it. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Modify Memory · **NOTE** System Configuration protected by the lock bit can be modified even when the lock is set. If the lock bit does not effectively write-protect all system registers or controls that could modify the protected system configuration, then an adversary may be able to use software to access the registers/controls and modify the protected hardware configuration.

### Observed examples

- **REFERENCE** CVE-2025-61972 · **DESCRIPTION** Processor product does not perform lock bit protection for certain registers. · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-61972
- **REFERENCE** CVE-2018-9085 · **DESCRIPTION** Certain servers leave a write protection lock bit unset after boot, potentially allowing modification of parts of flash memory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-9085
- **REFERENCE** CVE-2014-8273 · **DESCRIPTION** Chain: chipset has a race condition (CWE-362) between when an interrupt handler detects an attempt to write-enable the BIOS (in violation of the lock bit), and when the handler resets the write-enable bit back to 0, allowing attackers to issue BIOS writes during the timing window [REF-1237]. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-8273

## Remediation

- **PHASE** Architecture and Design Implementation Testing · **DESCRIPTION** Security lock bit protections must be reviewed for design inconsistency and common weaknesses. Security lock programming flow and lock properties must be tested in pre-silicon and post-silicon testing.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:667:VIEW ID:1000

**Related attack patterns (CAPEC):** 176 680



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
