---
name: cwe-284-improper-access-control
description: "CWE-284 — Improper Access Control. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-284 — Improper Access Control

**ID:** CWE-284  ·  **Category:** cwe  ·  **Tags:** cwe, pillar, access, control

**Abstraction:** Pillar · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not restrict or incorrectly restricts access to a resource from an unauthorized actor.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Often
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Operation

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Authorization · **DESCRIPTION** The terms access control and authorization are often used interchangeably, although many people have distinct definitions. The CWE usage of access control is intended as a general term for the various mechanisms that restrict which users can access which resources, and authorization is more narrowly defined. It is unlikely that there will be community consensus on the use of these terms.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Gain Privileges or Assume Identity · **NOTE** When any mechanism is not applied or otherwise fails, attackers can compromise the security of the product by gaining privileges, reading sensitive information, executing commands, evading detection, etc.

### Observed examples

- **REFERENCE** CVE-2023-26463 · **DESCRIPTION** Chain: IPSec VPN product uses the same variable for multiple purposes in the same function (CWE-1109), leading to incorrect access control (CWE-284) and expired pointer dereference (CWE-825) · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-26463
- **REFERENCE** CVE-2022-24985 · **DESCRIPTION** A form hosting website only checks the session authentication status for a single form, making it possible to bypass authentication when there are multiple forms · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-24985
- **REFERENCE** CVE-2022-29238 · **DESCRIPTION** Access-control setting in web-based document collaboration tool is not properly implemented by the code, which prevents listing hidden directories but does not prevent direct requests to files in those directories. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29238
- **REFE

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** Very carefully manage the setting, management, and handling of privileges. Explicitly manage trust zones in the software.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.

## Related

**Related attack patterns (CAPEC):** 19 441 478 479 502 503 536 546 550 551 552 556 558 562 563 564 578

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Access Control List (ACL) errors
- **TAXONOMY NAME** WASC · **ENTRY ID** 2 · **ENTRY NAME** Insufficient Authorization
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Missing Access Control

## Notes

::TYPE:Maintenance:NOTE:This entry needs more work. Possible sub-categories include: Trusted group includes undesired entities (partially covered by CWE-286) Group can perform undesired actions ACL parse error does not fail closed::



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
