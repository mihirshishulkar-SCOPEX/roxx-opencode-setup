---
name: cwe-1291-public-key-re-use-for-signing-both-debug-and-production
description: "CWE-1291 — Public Key Re-Use for Signing both Debug and Production Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1291 — Public Key Re-Use for Signing both Debug and Production Code

**ID:** CWE-1291  ·  **Category:** cwe  ·  **Tags:** cwe, base, public, signing, both, debug, production, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The same public key is used for signing both debug and production code.

### Extended description

A common usage of public-key cryptography is to verify the integrity and authenticity of another entity (for example a firmware binary). If a company wants to ensure that its firmware runs only on its own hardware, before the firmware runs, an encrypted hash of the firmware image will be decrypted with the public key and then verified against the now-computed hash of the firmware image. This means that the public key forms the root of trust, which necessitates that the public key itself must be protected and used properly. During the development phase, debug firmware enables many hardware debug hooks, debug modes, and debug messages for testing. Those debug facilities provide significant, additional views about the firmware's capability and, in some cases, additional capability into the chip or SoC. If compromised, these capabilities could be exploited by an attacker to take full control of the system. Once the product exits the manufacturing stage and enters production, it is good practice to use a different public key. Debug firmware images are known to leak. With the debug key being reused as the production key, the debug image will also work on the production image. Thus, it wi

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Architecture or Design Review · **DESCRIPTION** Compare the debug key with the production key to make sure that they are not the same. · **EFFECTIVENESS** High
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** Compare the debug key with the production key to make sure that they are not the same. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Accountability · **SCOPE** Authentication · **SCOPE** Authorization · **SCOPE** Non-Repudiation · **SCOPE** Other · **IMPACT** Read Memory · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Varies by Context · **LIKELIHOOD** High

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use different keys for Production and Debug.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:321:VIEW ID:1000:ORDINAL:Primary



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
