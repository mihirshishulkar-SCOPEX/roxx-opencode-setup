---
name: cwe-1328-security-version-number-mutable-to-older-versions
description: "CWE-1328 — Security Version Number Mutable to Older Versions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1328 — Security Version Number Mutable to Older Versions

**ID:** CWE-1328  ·  **Category:** cwe  ·  **Tags:** cwe, base, security, version, number, mutable, older, versions

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The security version number in the hardware product is mutable, resulting in the ability to downgrade (roll-back) the boot firmware to vulnerable code versions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Security Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- A System-on-Chip (SoC) implements secure boot or verified boot. It might support a security version number, which prevents downgrading the current firmware to a vulnerable version.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** Such issues could be introduced during hardware architecture and design, and can be identified later during testing or system configuration phases.

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Mutability of stored security version numbers and programming with older firmware images should be part of automated testing. · **EFFECTIVENESS** High
- **METHOD** Architecture or Design Review · **DESCRIPTION** Anti-roll-back features should be reviewed as part of Architecture or Design review. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Authentication · **SCOPE** Authorization · **IMPACT** Other · **IMPACT** Alter Execution Logic · **IMPACT** Unexpected State · **LIKELIHOOD** High · **NOTE** If the security version number is modifiable by an adversary, this allows attacks like downgrading to a previous version that contains vulnerabilities. Once downgraded to a previous version, an adversary can launch exploits on the SoC and thus compromise the security of the SoC. These downgrade attacks are also referred to as roll-back attacks.
- **SCOPE** Availability · **IMPACT** Other · **IMPACT** Alter Execution Logic · **IMPACT** Unexpected State · **NOTE** An adversary could prevent upgrades, casing a denial of service.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** The security version number must be stored securely and persistently across power-on resets. When architecting the system, security version data should be designated for storage in registers that are either read-only or have access controls that prevent modification by an untrusted agent.
- **PHASE** Implementation · **DESCRIPTION** During implementation and test, security version data should be demonstrated to be read-only and access controls should be validated.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:285:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:757:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 176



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
