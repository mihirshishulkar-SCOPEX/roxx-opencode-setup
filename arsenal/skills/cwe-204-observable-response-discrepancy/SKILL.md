---
name: cwe-204-observable-response-discrepancy
description: "CWE-204 — Observable Response Discrepancy. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-204 — Observable Response Discrepancy

**ID:** CWE-204  ·  **Category:** cwe  ·  **Tags:** cwe, base, observable, response, discrepancy

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product provides different responses to incoming requests in a way that reveals internal state information to an unauthorized actor outside of the intended control sphere.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** An observable response discrepancy frequently occurs during authentication, where a difference in failed-login messages could allow an attacker to determine if the username is valid or not. The discrepancy could be inadvertent (bug) or intentional (design).
- **PHASE** Implementation · **NOTE** An observable response discrepancy frequently occurs during authentication, where a difference in failed-login messages could allow an attacker to determine if the username is valid or not. The discrepancy could be inadvertent (bug) or intentional (design).

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2002-2094 · **DESCRIPTION** This, and others, use .. attacks and monitor error responses, so there is overlap with directory traversal. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2094
- **REFERENCE** CVE-2001-1483 · **DESCRIPTION** Enumeration of valid usernames based on inconsistent responses · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1483
- **REFERENCE** CVE-2001-1528 · **DESCRIPTION** Account number enumeration via inconsistent responses. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1528
- **REFERENCE** CVE-2004-2150 · **DESCRIPTION** User enumeration via discrepancies in error messages. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2150
- **REFERENCE** CVE-2005-1650 · **DESCRIPTION** User enumeration via discrepancies in error messages. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1650
- **REFERENCE** CVE-2004-0294 · **DE

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.
- **PHASE** Implementation · **DESCRIPTION** Ensure that error messages only contain minimal details that are useful to the intended audience and no one else. The messages need to strike the balance between being too cryptic (which can confuse users) or being too detailed (which may reveal more than intended). The messages should not reveal the methods that were used to determine the error. Attackers can use detailed information to refine or optimize their original attack, thereby increasing their chances of success. If errors must be captured in some detail, record them in log messages, but consider what could occur if the log messages can be viewed by attackers. Highly sensitive information such as passwords should never be saved to log files. Avoid inconsistent messaging that might accidentally tip off an attacker about in

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:203:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 331 332 541 580

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Response discrepancy infoleak
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Authentication and Password Management

## Notes

::TYPE:Relationship:NOTE:can overlap errors related to escalated privileges::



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
