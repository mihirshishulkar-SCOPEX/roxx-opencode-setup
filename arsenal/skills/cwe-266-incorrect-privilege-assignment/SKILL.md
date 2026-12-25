---
name: cwe-266-incorrect-privilege-assignment
description: "CWE-266 — Incorrect Privilege Assignment. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-266 — Incorrect Privilege Assignment

**ID:** CWE-266  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, privilege, assignment

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A product incorrectly assigns a privilege to a particular actor, creating an unintended sphere of control for that actor.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Affected resources**

- System Process

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** A user can access restricted functionality and/or sensitive information that may include administrative functionality and user accounts.

### Observed examples

- **REFERENCE** CVE-1999-1193 · **DESCRIPTION** untrusted user placed in unix wheel group · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1193
- **REFERENCE** CVE-2005-2741 · **DESCRIPTION** Product allows users to grant themselves certain rights that can be used to escalate privileges. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2741
- **REFERENCE** CVE-2005-2496 · **DESCRIPTION** Product uses group ID of a user instead of the group, causing it to run with different privileges. This is resultant from some other unknown issue. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2496
- **REFERENCE** CVE-2004-0274 · **DESCRIPTION** Product mistakenly assigns a particular status to an entity, leading to increased privileges. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0274

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** Very carefully manage the setting, management, and handling of privileges. Explicitly manage trust zones in the software.
- **PHASE** Architecture and Design Operation · **STRATEGY** Environment Hardening · **DESCRIPTION** Run your code using the lowest privileges that are required to accomplish the necessary tasks [REF-76]. If possible, create isolated accounts with limited privileges that are only used for a single task. That way, a successful attack will not immediately give the attacker access to the rest of the software or its environment. For example, database applications rarely need to run as the database administrator, especially in day-to-day operations.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:269:VIEW ID:1000:ORDINAL:Primary NATURE:CanAlsoBe:CWE ID:286:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Incorrect Privilege Assignment
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC00-J · **ENTRY NAME** Do not allow privileged blocks to leak sensitive information across a trust boundary
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC01-J · **ENTRY NAME** Do not allow tainted variables in privileged blocks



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
