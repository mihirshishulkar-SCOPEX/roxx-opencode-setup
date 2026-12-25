---
name: cwe-270-privilege-context-switching-error
description: "CWE-270 — Privilege Context Switching Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-270 — Privilege Context Switching Error

**ID:** CWE-270  ·  **Category:** cwe  ·  **Tags:** cwe, base, privilege, context, switching, error

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly manage privileges while it is switching between different contexts that have different privileges or spheres of control.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** A user can assume the identity of another user with separate privileges in another context. This will give the user unauthorized access that may allow them to acquire the access information of other users.

### Observed examples

- **REFERENCE** CVE-2002-1688 · **DESCRIPTION** Web browser cross domain problem when user hits back button. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1688
- **REFERENCE** CVE-2003-1026 · **DESCRIPTION** Web browser cross domain problem when user hits back button. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1026
- **REFERENCE** CVE-2002-1770 · **DESCRIPTION** Cross-domain issue - third party product passes code to web browser, which executes it in unsafe zone. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1770
- **REFERENCE** CVE-2005-2263 · **DESCRIPTION** Run callback in different security context after it has been changed from untrusted to trusted. * note that context switch before actions are completed is one type of problem that happens frequently, espec. in browsers. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2263

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** Very carefully manage the setting, management, and handling of privileges. Explicitly manage trust zones in the software.
- **PHASE** Architecture and Design Operation · **STRATEGY** Environment Hardening · **DESCRIPTION** Run your code using the lowest privileges that are required to accomplish the necessary tasks [REF-76]. If possible, create isolated accounts with limited privileges that are only used for a single task. That way, a successful attack will not immediately give the attacker access to the rest of the software or its environment. For example, database applications rarely need to run as the database administrator, especially in day-to-day operations.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Consider following the principle of separation of privilege. Require multiple conditions to be met before permitting access to a system resource.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:269:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 17 30 35

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Privilege Context Switching Error

## Notes

::TYPE:Research Gap:NOTE:This concept needs more study.::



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
