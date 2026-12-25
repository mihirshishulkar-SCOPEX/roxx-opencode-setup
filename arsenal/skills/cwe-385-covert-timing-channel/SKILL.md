---
name: cwe-385-covert-timing-channel
description: "CWE-385 — Covert Timing Channel. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-385 — Covert Timing Channel

**ID:** CWE-385  ·  **Category:** cwe  ·  **Tags:** cwe, base, covert, timing, channel

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Covert timing channels convey information by modulating some aspect of system behavior over time, so that the program receiving the information can observe system behavior and infer protected information.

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

- **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** Read Application Data · **IMPACT** Other · **NOTE** In some instances, knowing when data is transmitted between parties can provide a malicious user with privileged information. Also, externally monitoring the timing of operations can potentially reveal sensitive data. For example, a cryptographic operation can expose its internal state if the time it takes to perform the operation varies, based on the state.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Whenever possible, specify implementation strategies that do not introduce time variances in operations.
- **PHASE** Implementation · **DESCRIPTION** Often one can artificially manipulate the time which operations take or -- when operations occur -- can remove information from the attacker.
- **PHASE** Implementation · **DESCRIPTION** It is reasonable to add artificial or random delays so that the amount of CPU time consumed is independent of the action being taken by the application.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:514:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 462

**Taxonomy mappings**

- **TAXONOMY NAME** Landwehr · **ENTRY NAME** Timing
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Covert Timing Channel

## Notes

::TYPE:Maintenance:NOTE:As of CWE 4.9, members of the CWE Hardware SIG are working to improve CWE's coverage of transient execution weaknesses, which include issues related to Spectre, Meltdown, and other attacks that create or exploit covert channels. As a result of that work, this entry might change in CWE 4.10.::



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
