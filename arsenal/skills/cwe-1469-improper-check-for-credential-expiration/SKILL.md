---
name: cwe-1469-improper-check-for-credential-expiration
description: "CWE-1469 — Improper Check for Credential Expiration. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1469 — Improper Check for Credential Expiration

**ID:** CWE-1469  ·  **Category:** cwe  ·  **Tags:** cwe, base, check, credential, expiration

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product receives a request that includes a credential such as a key, certificate, password, confirmation code, or token, but the product does not check whether the credential is expired.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Developers might check that the credential exists and is known, without checking if it is expired.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **NOTE** The consequences vary depending on how the credential is intended for use within the product. If an attacker steals or guesses the expired credential, then the attacker would have more time than desired in order to conduct malicious activities.

### Observed examples

- **REFERENCE** CVE-2024-8642 · **DESCRIPTION** Data-sharing product does not check token properties including expiry, allowing attackers to bypass the expiration check. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-8642
- **REFERENCE** CVE-2023-48220 · **DESCRIPTION** Product does not ensure that a pending invitation is processed before the specified expiry period. · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-48220
- **REFERENCE** CVE-2026-66400 · **DESCRIPTION** Chain: product compares an array to a scalar value (CWE-1024), effectively bypassing an expiry check for a token (CWE-xxxx). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-66400
- **REFERENCE** CVE-2026-67242 · **DESCRIPTION** Product checks expiry for integer values, but not for floats. · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-67242

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When receiving a credential, look up its expiration to ensure that the credential is still active. If the incoming credential states its own expiration, do not trust this value as it may be part of untrusted input.
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that, for any flow that generates or resets credentials, the expiration is clearly recorded for the credential. Also, ensure that mechanisms exist (such as error handling) for implementations to easily check for expiration, or build in the expiration check as part of the design.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:672:VIEW ID:1000:ORDINAL:Primary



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
