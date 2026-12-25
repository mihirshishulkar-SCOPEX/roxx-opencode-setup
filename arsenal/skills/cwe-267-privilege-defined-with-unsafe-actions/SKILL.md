---
name: cwe-267-privilege-defined-with-unsafe-actions
description: "CWE-267 — Privilege Defined With Unsafe Actions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-267 — Privilege Defined With Unsafe Actions

**ID:** CWE-267  ·  **Category:** cwe  ·  **Tags:** cwe, base, privilege, defined, unsafe, actions

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

A particular privilege, role, capability, or right can be used to perform unsafe actions that were not intended, even when it is assigned to the correct entity.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** A user can access restricted functionality and/or sensitive information that may include administrative functionality and user accounts.

### Observed examples

- **REFERENCE** CVE-2002-1981 · **DESCRIPTION** Roles have access to dangerous procedures (Accessible entities). · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1981
- **REFERENCE** CVE-2002-1671 · **DESCRIPTION** Untrusted object/method gets access to clipboard (Accessible entities). · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1671
- **REFERENCE** CVE-2004-2204 · **DESCRIPTION** Gain privileges using functions/tags that should be restricted (Accessible entities). · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2204
- **REFERENCE** CVE-2000-0315 · **DESCRIPTION** Traceroute program allows unprivileged users to modify source address of packet (Accessible entities). · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0315
- **REFERENCE** CVE-2004-0380 · **DESCRIPTION** Bypass domain restrictions using a particular file that references unsafe URI schemes (Accessible enti

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** Very carefully manage the setting, management, and handling of privileges. Explicitly manage trust zones in the software.
- **PHASE** Architecture and Design Operation · **STRATEGY** Environment Hardening · **DESCRIPTION** Run your code using the lowest privileges that are required to accomplish the necessary tasks [REF-76]. If possible, create isolated accounts with limited privileges that are only used for a single task. That way, a successful attack will not immediately give the attacker access to the rest of the software or its environment. For example, database applications rarely need to run as the database administrator, especially in day-to-day operations.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:269:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 58 634 637 643 648

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unsafe Privilege

## Notes

::TYPE:Maintenance:NOTE:Note: there are 2 separate sub-categories here: - privilege incorrectly allows entities to perform certain actions - object is incorrectly accessible to entities with a given privilege::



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
