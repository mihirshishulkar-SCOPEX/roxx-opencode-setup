---
name: cwe-290-authentication-bypass-by-spoofing
description: "CWE-290 — Authentication Bypass by Spoofing. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-290 — Authentication Bypass by Spoofing

**ID:** CWE-290  ·  **Category:** cwe  ·  **Tags:** cwe, base, authentication, bypass, spoofing

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

This attack-focused weakness is caused by incorrectly implemented authentication schemes that are subject to spoofing attacks.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Architecture and Design

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** This weakness can allow an attacker to access resources which are not otherwise accessible without proper authentication.

### Observed examples

- **REFERENCE** CVE-2022-30319 · **DESCRIPTION** S-bus functionality in a home automation product performs access control using an IP allowlist, which can be bypassed by a forged IP address. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30319
- **REFERENCE** CVE-2009-1048 · **DESCRIPTION** VOIP product allows authentication bypass using 127.0.0.1 in the Host header. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1048

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:287:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 21 22 459 461 473 476 59 60 667 94

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Authentication bypass by spoofing

## Notes

::TYPE:Relationship:NOTE:This can be resultant from insufficient verification.::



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
