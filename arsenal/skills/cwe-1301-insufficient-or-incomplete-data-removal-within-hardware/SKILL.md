---
name: cwe-1301-insufficient-or-incomplete-data-removal-within-hardware
description: "CWE-1301 — Insufficient or Incomplete Data Removal within Hardware Component. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1301 — Insufficient or Incomplete Data Removal within Hardware Component

**ID:** CWE-1301  ·  **Category:** cwe  ·  **Tags:** cwe, base, incomplete, data, removal, within, hardware, component

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product's data removal process does not completely delete all data and potentially sensitive information within hardware components.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **IMPACT** Read Application Data · **NOTE** Recovering data after erasure or overwriting is possible due to a phenomenon called data remanence. For example, if the same value is written repeatedly to a memory location, the corresponding memory cells can become physically altered to a degree such that even after the original data is erased, that data can still be recovered through physical characterization of the memory cells. Physical properties of hardware devices, such as remanence of magnetic media, residual charge of ROMs/RAMs, or screen burn-in, may still retain sensitive data after a data removal process has taken place and power is removed.

### Observed examples

- **REFERENCE** CVE-2019-8575 · **DESCRIPTION** Firmware Data Deletion Vulnerability in which a base station factory reset might not delete all user information. The impact of this enables a new owner of a used device that has been factory-default reset with a vulnerable firmware version can still retrieve, at least, the previous owner's wireless network name, and the previous owner's wireless security (such as WPA2) key. This issue was addressed with improved, data deletion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-8575

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Apply blinding or masking techniques to implementations of cryptographic algorithms.
- **PHASE** Implementation · **DESCRIPTION** Alter the method of erasure, add protection of media, or destroy the media to protect the data.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:226:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 37

## Notes

::TYPE:Maintenance:NOTE:This entry is still under development and will continue to see updates and content improvements.::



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
