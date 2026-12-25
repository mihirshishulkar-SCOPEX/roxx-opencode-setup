---
name: cwe-1302-missing-source-identifier-in-entity-transactions-on-a-s
description: "CWE-1302 — Missing Source Identifier in Entity Transactions on a System-On-Chip (SOC). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1302 — Missing Source Identifier in Entity Transactions on a System-On-Chip (SOC)

**ID:** CWE-1302  ·  **Category:** cwe  ·  **Tags:** cwe, base, source, identifier, entity, transactions, system, chip

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product implements a security identifier mechanism to differentiate what actions are allowed or disallowed when a transaction originates from an entity, but the entity does not consistently include the necessary Security Identifier with a security-critical transaction.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- In a System-On-Chip (SoC), various integrated circuits and hardware engines generate transactions such as to access (reads/writes) assets or perform certain actions (e.g., reset, fetch, compute). A typical transaction is comprised of source identity (to identify the originator of the transaction) and a destination identity (to route the transaction to the respective entity) in addition to much more information in the message. Sometimes the transactions are qualified with a Security Identifier. This Security Identifier helps the destination agent decide on the set of allowed or disallowed actions.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** Such issues could be introduced during hardware architecture and design and identified later during Testing or System Configuration phases.
- **PHASE** Implementation · **NOTE** Such issues could be introduced during implementation and identified later during Testing or System Configuration phases.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Modify Memory · **IMPACT** Read Memory · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Execute Unauthorized Code or Commands · **LIKELIHOOD** High · **NOTE** If the Security Identifier is missing, the destination agent might drop the message (resulting in an inadvertent Denial-of-Service (DoS)) or take inappropriate action by default in its attempt to execute the transaction, resulting in privilege escalation or provision of unintended access.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Transaction details must be reviewed for design inconsistency and common weaknesses.
- **PHASE** Implementation · **DESCRIPTION** Security identifier definition and programming flow must be tested in pre-silicon and post-silicon testing.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1294:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 121 681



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
