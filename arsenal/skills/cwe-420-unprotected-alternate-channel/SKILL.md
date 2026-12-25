---
name: cwe-420-unprotected-alternate-channel
description: "CWE-420 — Unprotected Alternate Channel. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-420 — Unprotected Alternate Channel

**ID:** CWE-420  ·  **Category:** cwe  ·  **Tags:** cwe, base, unprotected, alternate, channel

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product protects a primary channel, but it does not use the same level of protection for an alternate channel.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Implementation
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2020-8004 · **DESCRIPTION** When the internal flash is protected by blocking access on the Data Bus (DBUS), it can still be indirectly accessed through the Instruction Bus (IBUS). · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8004
- **REFERENCE** CVE-2002-0567 · **DESCRIPTION** DB server assumes that local clients have performed authentication, allowing attacker to directly connect to a process to load libraries and execute commands; a socket interface also exists (another alternate channel), so attack can be remote. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0567
- **REFERENCE** CVE-2002-1578 · **DESCRIPTION** Product does not restrict access to underlying database, so attacker can bypass restrictions by directly querying the database. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1578
- **REFERENCE** CVE-2003-1035 · **DESCRIPTION** User can a

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Identify all alternate channels and use the same protection mechanisms that are used for the primary channels.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:923:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unprotected Alternate Channel

## Notes

::TYPE:Relationship:NOTE:This can be primary to authentication errors, and resultant from unhandled error conditions.::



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
