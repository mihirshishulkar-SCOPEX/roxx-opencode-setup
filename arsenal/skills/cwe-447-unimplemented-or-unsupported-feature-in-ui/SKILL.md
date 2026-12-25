---
name: cwe-447-unimplemented-or-unsupported-feature-in-ui
description: "CWE-447 — Unimplemented or Unsupported Feature in UI. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-447 — Unimplemented or Unsupported Feature in UI

**ID:** CWE-447  ·  **Category:** cwe  ·  **Tags:** cwe, base, unimplemented, unsupported, feature

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A UI function for a security feature appears to be supported and gives feedback to the user that suggests that it is supported, but the underlying functionality is not implemented.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State

### Observed examples

- **REFERENCE** CVE-2000-0127 · **DESCRIPTION** GUI configuration tool does not enable a security option when a checkbox is selected, although that option is honored when manually set in the configuration file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0127
- **REFERENCE** CVE-2001-0863 · **DESCRIPTION** Router does not implement a specific keyword when it is used in an ACL, allowing filter bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0863
- **REFERENCE** CVE-2001-0865 · **DESCRIPTION** Router does not implement a specific keyword when it is used in an ACL, allowing filter bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0865
- **REFERENCE** CVE-2004-0979 · **DESCRIPTION** Web browser does not properly modify security setting when the user sets it. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0979

## Remediation

- **PHASE** Testing · **DESCRIPTION** Perform functionality testing before deploying the application.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:446:VIEW ID:1000 NATURE:ChildOf:CWE ID:671:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unimplemented or unsupported feature in UI

## Notes

::TYPE:Research Gap:NOTE:This issue needs more study, as there are not many examples. It is not clear whether it is primary or resultant.::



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
