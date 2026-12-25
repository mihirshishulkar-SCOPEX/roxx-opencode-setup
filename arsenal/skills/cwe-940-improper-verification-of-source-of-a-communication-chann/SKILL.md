---
name: cwe-940-improper-verification-of-source-of-a-communication-chann
description: "CWE-940 — Improper Verification of Source of a Communication Channel. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-940 — Improper Verification of Source of a Communication Channel

**ID:** CWE-940  ·  **Category:** cwe  ·  **Tags:** cwe, base, verification, source, communication, channel

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product establishes a communication channel to handle an incoming request that has been initiated by an actor, but it does not properly verify that the request is coming from the expected origin.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Varies by Context · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker from an untrusted origin could successfully establish a communication channel. The attacker could then gain privileges and access unexpected functionality that was only intended for trusted sources.

### Observed examples

- **REFERENCE** CVE-2025-3651 · **DESCRIPTION** desktop product does not properly verify the source of a communication channel, allowing command execution · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-3651
- **REFERENCE** CVE-2000-1218 · **DESCRIPTION** DNS server can accept DNS updates from hosts that it did not query, leading to cache poisoning · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1218
- **REFERENCE** CVE-2005-0877 · **DESCRIPTION** DNS server can accept DNS updates from hosts that it did not query, leading to cache poisoning · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0877
- **REFERENCE** CVE-2001-1452 · **DESCRIPTION** DNS server caches glue records received from non-delegated name servers · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1452

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use a mechanism that can validate the identity of the source, such as a certificate, and validate the integrity of data to ensure that it cannot be modified in transit using an Adversary-in-the-Middle (AITM) attack. When designing functionality of actions in the URL scheme, consider whether the action should be accessible to all mobile applications, or if an allowlist of applications to interface with is appropriate.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:923:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:346:VIEW ID:1000

**Related attack patterns (CAPEC):** 500 594 595 596

## Notes

::TYPE:Relationship:NOTE:While many access control issues involve authenticating the user, this weakness is more about authenticating the actual source of the communication channel itself; there might not be any user in such cases.::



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
