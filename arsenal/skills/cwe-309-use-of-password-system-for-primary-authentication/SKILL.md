---
name: cwe-309-use-of-password-system-for-primary-authentication
description: "CWE-309 — Use of Password System for Primary Authentication. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-309 — Use of Password System for Primary Authentication

**ID:** CWE-309  ·  **Category:** cwe  ·  **Tags:** cwe, base, password, system, primary, authentication

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The use of password systems as the primary means of authentication may be subject to several flaws or shortcomings, each reducing the effectiveness of the mechanism.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Password systems are the simplest and most ubiquitous authentication mechanisms. However, they are subject to such well known attacks,and such frequent compromise that their use in the most simple implementation is not practical.

**Modes of introduction**

- **PHASE** Architecture and Design

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** A password authentication mechanism error will almost always result in attackers being authorized as valid users.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** In order to protect password systems from compromise, the following should be noted: Passwords should be stored safely to prevent insider attack and to ensure that -- if a system is compromised -- the passwords are not retrievable. Due to password reuse, this information may be useful in the compromise of other systems these users work with. In order to protect these passwords, they should be stored encrypted, in a non-reversible state, such that the original text password cannot be extracted from the stored value. Password aging should be strictly enforced to ensure that passwords do not remain unchanged for long periods of time. The longer a password remains in use, the higher the probability that it has been compromised. For this reason, passwords should require refreshing periodically, and users should be informed of the risk of passwords which remain in use for too long. Password strength should be enforced intelligently. Rather than restrict passwords to specific content, or specific length, users should be encouraged to use upper and lower case letters, numbers, and symbols in their passwords. The system should also ensure that no passwords are derived from dictionary words.
- **PHASE** Architecture and Design · **DESCRIPTION** Use a zero-knowledge password protocol, such as SRP.
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that passwords are stored safely and are not reversible.
- **PHASE** Architec

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:654:VIEW ID:1000 NATURE:PeerOf:CWE ID:308:VIEW ID:1000

**Related attack patterns (CAPEC):** 16 49 509 55 555 560 561 565 600 652 653 70

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Using password systems
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Authentication and Password Management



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
