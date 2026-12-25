---
name: cwe-223-omission-of-security-relevant-information
description: "CWE-223 — Omission of Security-relevant Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-223 — Omission of Security-relevant Information

**ID:** CWE-223  ·  **Category:** cwe  ·  **Tags:** cwe, base, omission, security, relevant, information

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not record or display information that would be important for identifying the source or nature of an attack, or determining if an action is safe.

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

- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** The source of an attack will be difficult or impossible to determine. This can allow attacks to the system to continue without notice.

### Observed examples

- **REFERENCE** CVE-1999-1029 · **DESCRIPTION** Login attempts are not recorded if the user disconnects before the maximum number of tries. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1029
- **REFERENCE** CVE-2002-1839 · **DESCRIPTION** Sender's IP address not recorded in outgoing e-mail. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1839
- **REFERENCE** CVE-2000-0542 · **DESCRIPTION** Failed authentication attempts are not recorded if later attempt succeeds. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0542

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:221:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Omission of Security-relevant Information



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
