---
name: cwe-455-non-exit-on-failed-initialization
description: "CWE-455 — Non-exit on Failed Initialization. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-455 — Non-exit on Failed Initialization

**ID:** CWE-455  ·  **Category:** cwe  ·  **Tags:** cwe, class, exit, failed, initialization

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not exit or otherwise modify its operation when security-relevant errors occur during initialization, such as when a configuration file has a format error or a hardware security module (HSM) cannot be activated, which can cause the product to execute in a less secure fashion than intended by the administrator.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Modify Application Data · **IMPACT** Alter Execution Logic · **NOTE** The application could be placed in an insecure state that may allow an attacker to modify sensitive data or allow unintended logic to be executed.

### Observed examples

- **REFERENCE** CVE-2005-1345 · **DESCRIPTION** Product does not trigger a fatal error if missing or invalid ACLs are in a configuration file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1345

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Follow the principle of failing securely when an error occurs. The system should enter a state where it is not vulnerable and will not display sensitive error messages to a potential attacker.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:665:VIEW ID:1000 NATURE:ChildOf:CWE ID:705:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:636:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Non-exit on Failed Initialization

## Notes

::TYPE:Research Gap:NOTE:Under-studied. These issues are not frequently reported, and it is difficult to find published examples.::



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
