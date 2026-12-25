---
name: cwe-449-the-ui-performs-the-wrong-action
description: "CWE-449 — The UI Performs the Wrong Action. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-449 — The UI Performs the Wrong Action

**ID:** CWE-449  ·  **Category:** cwe  ·  **Tags:** cwe, base, performs, wrong, action

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The UI performs the wrong action with respect to the user's request.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Perform extensive functionality testing of the UI. The UI should behave as specified.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Quality Degradation · **IMPACT** Varies by Context

### Observed examples

- **REFERENCE** CVE-2001-1387 · **DESCRIPTION** Network firewall accidentally implements one command line option as if it were another, possibly leading to behavioral infoleak. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1387
- **REFERENCE** CVE-2001-0081 · **DESCRIPTION** Command line option correctly suppresses a user prompt but does not properly disable a feature, although when the product prompts the user, the feature is properly disabled. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0081
- **REFERENCE** CVE-2002-1977 · **DESCRIPTION** Product does not time out according to user specification, leaving sensitive data available after it has expired. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1977

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:446:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** The UI performs the wrong action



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
