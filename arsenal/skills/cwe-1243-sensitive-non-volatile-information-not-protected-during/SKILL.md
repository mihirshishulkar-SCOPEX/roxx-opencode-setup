---
name: cwe-1243-sensitive-non-volatile-information-not-protected-during
description: "CWE-1243 — Sensitive Non-Volatile Information Not Protected During Debug. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1243 — Sensitive Non-Volatile Information Not Protected During Debug

**ID:** CWE-1243  ·  **Category:** cwe  ·  **Tags:** cwe, base, sensitive, volatile, information, protected, during, debug

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Access to security-sensitive information stored in fuses is not limited during debug.

### Extended description

Several security-sensitive values are programmed into fuses to be used during early-boot flows or later at runtime. Examples of these security-sensitive values include root keys, encryption keys, manufacturing-specific information, chip-manufacturer-specific information, and original-equipment-manufacturer (OEM) data. After the chip is powered on, these values are sensed from fuses and stored in temporary locations such as registers and local memories. These locations are typically access-control protected from untrusted agents capable of accessing them. Even to trusted agents, only read-access is provided.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Modify Memory · **IMPACT** Read Memory · **IMPACT** Bypass Protection Mechanism · **NOTE** If these locations are not blocked during debug operations, it can allow a user to access this sensitive information.

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Disable access to security-sensitive information stored in fuses directly and also reflected from temporary storage locations when in debug mode.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1263:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 116 545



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
