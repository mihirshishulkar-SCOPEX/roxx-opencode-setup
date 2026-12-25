---
name: cwe-268-privilege-chaining
description: "CWE-268 — Privilege Chaining. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-268 — Privilege Chaining

**ID:** CWE-268  ·  **Category:** cwe  ·  **Tags:** cwe, base, privilege, chaining

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

Two distinct privileges, roles, capabilities, or rights can be combined in a way that allows an entity to perform unsafe actions that would not be allowed without that combination.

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

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** A user can be given or gain access rights of another user. This can give the user unauthorized access to sensitive information including the access information of another user.

### Observed examples

- **REFERENCE** CVE-2005-1736 · **DESCRIPTION** Chaining of user rights. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1736
- **REFERENCE** CVE-2002-1772 · **DESCRIPTION** Gain certain rights via privilege chaining in alternate channel. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1772
- **REFERENCE** CVE-2005-1973 · **DESCRIPTION** Application is allowed to assign extra permissions to itself. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1973
- **REFERENCE** CVE-2003-0640 · **DESCRIPTION** operator user can overwrite usernames and passwords to gain admin privileges. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0640

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Consider following the principle of separation of privilege. Require multiple conditions to be met before permitting access to a system resource.
- **PHASE** Architecture and Design Operation · **DESCRIPTION** Very carefully manage the setting, management, and handling of privileges. Explicitly manage trust zones in the software.
- **PHASE** Architecture and Design Operation · **STRATEGY** Environment Hardening · **DESCRIPTION** Run your code using the lowest privileges that are required to accomplish the necessary tasks [REF-76]. If possible, create isolated accounts with limited privileges that are only used for a single task. That way, a successful attack will not immediately give the attacker access to the rest of the software or its environment. For example, database applications rarely need to run as the database administrator, especially in day-to-day operations.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:269:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Privilege Chaining

## Notes

::TYPE:Relationship:NOTE:There is some conceptual overlap with Unsafe Privilege.::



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
