---
name: cwe-323-reusing-a-nonce-key-pair-in-encryption
description: "CWE-323 — Reusing a Nonce, Key Pair in Encryption. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-323 — Reusing a Nonce, Key Pair in Encryption

**ID:** CWE-323  ·  **Category:** cwe  ·  **Tags:** cwe, base, reusing, nonce, pair, encryption

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Nonces should be used for the present occasion and only once.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Nonces are often bundled with a key in a communication exchange to produce a new session key for each exchange.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Potentially a replay attack, in which an attacker could send the same data twice, could be crafted if nonces are allowed to be reused. This could allow a user to send a message which masquerades as a valid message from a valid user.

### Observed examples

- **REFERENCE** CVE-2024-36289 · **DESCRIPTION** social networking app reuses a nonce/key pair, allowing MITM attackers to manipulate direct messages · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-36289
- **REFERENCE** CVE-2024-21530 · **DESCRIPTION** Rust package reuses a nonce/key pair when an object is cloned, which resets the random number generation · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-21530

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Refuse to reuse nonce values.
- **PHASE** Implementation · **DESCRIPTION** Use techniques such as requiring incrementing, time based and/or challenge response to assure uniqueness of nonces.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:344:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Reusing a nonce, key pair in encryption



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
