---
name: cwe-837-improper-enforcement-of-a-single-unique-action
description: "CWE-837 — Improper Enforcement of a Single, Unique Action. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-837 — Improper Enforcement of a Single, Unique Action

**ID:** CWE-837  ·  **Category:** cwe  ·  **Tags:** cwe, base, enforcement, single, unique, action

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product requires that an actor should only be able to perform an action once, or to have only one unique action, but the product does not enforce or incorrectly enforces this restriction.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- In various applications, a user is only expected to perform a certain action once, such as voting, requesting a refund, or making a purchase. When this restriction is not enforced, sometimes this can have security implications.

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **NOTE** An attacker might be able to gain advantage over other users by performing the action multiple times, or affect the correctness of the product.

### Observed examples

- **REFERENCE** CVE-2008-0294 · **DESCRIPTION** Ticket-booking web application allows a user to lock a seat more than once. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-0294
- **REFERENCE** CVE-2005-4051 · **DESCRIPTION** CMS allows people to rate downloads by voting more than once. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-4051
- **REFERENCE** CVE-2002-216 · **DESCRIPTION** Polling software allows people to vote more than once by setting a cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-216
- **REFERENCE** CVE-2003-1433 · **DESCRIPTION** Chain: lack of validation of a challenge key in a game allows a player to register multiple times and lock other players out of the game. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1433
- **REFERENCE** CVE-2002-1018 · **DESCRIPTION** Library feature allows attackers to check out the same e-book multiple times, p

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:799:VIEW ID:1000:ORDINAL:Primary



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
