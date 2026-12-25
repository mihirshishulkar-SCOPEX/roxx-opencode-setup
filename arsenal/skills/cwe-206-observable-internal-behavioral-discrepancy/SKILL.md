---
name: cwe-206-observable-internal-behavioral-discrepancy
description: "CWE-206 — Observable Internal Behavioral Discrepancy. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-206 — Observable Internal Behavioral Discrepancy

**ID:** CWE-206  ·  **Category:** cwe  ·  **Tags:** cwe, variant, observable, internal, behavioral, discrepancy

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product performs multiple behaviors that are combined to produce a single result, but the individual behaviors are observable separately in a way that allows attackers to reveal internal state or internal decision points.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2002-2031 · **DESCRIPTION** File existence via infoleak monitoring whether onerror handler fires or not. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2031
- **REFERENCE** CVE-2005-2025 · **DESCRIPTION** Valid groupname enumeration via behavioral infoleak (sends response if valid, doesn't respond if not). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2025
- **REFERENCE** CVE-2001-1497 · **DESCRIPTION** Behavioral infoleak in GUI allows attackers to distinguish between alphanumeric and non-alphanumeric characters in a password, thus reducing the search space. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1497
- **REFERENCE** CVE-2003-0190 · **DESCRIPTION** Product immediately sends an error message when user does not exist instead of waiting until the password is provided, allowing username enumeration. · **LINK** https://www.cve.org/CVERecord?id=C

## Remediation

- **PHASE** Requirements Implementation · **DESCRIPTION** Ideally, the product should provide as little information as possible to an attacker. Any hints that the attacker may be making progress can then be used to simplify or optimize the attack. For example, in a login procedure that requires a username and password, ultimately there is only one decision: success or failure. However, internally, two separate actions are performed: determining if the username exists, and checking if the password is correct. If the product behaves differently based on whether the username exists or not, then the attacker only needs to concentrate on the password.
- **PHASE** System Configuration Implementation · **DESCRIPTION** For error pages, set up generic response pages for error conditions. The error page should not disclose information about the success or failure of a sensitive operation. For instance, the login page should not confirm that the login is correct and the password incorrect. The attacker who tries random account names may be able to guess some of them. Confirming that the account exists would make the login page more susceptible to brute force attack, or possibly leak information about the person who has the account.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:205:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Internal behavioral inconsistency infoleak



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
