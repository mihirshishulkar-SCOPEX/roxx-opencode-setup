---
name: cwe-1390-weak-authentication
description: "CWE-1390 — Weak Authentication. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1390 — Weak Authentication

**ID:** CWE-1390  ·  **Category:** cwe  ·  **Tags:** cwe, class, weak, authentication

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses an authentication mechanism to restrict access to specific users or identities, but the mechanism does not sufficiently prove that the claimed identity is correct.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Attackers may be able to bypass weak authentication faster and/or with less effort than expected. This weakness can lead to the exposure of resources or functionality to unintended actors, possibly providing attackers with sensitive information or even execute arbitrary code.

### Observed examples

- **REFERENCE** CVE-2024-48445 · **DESCRIPTION** Chain: e-commerce app relies on an easily-guessable timestamp (CWE-341) in a weak authentication algorithm (CWE-1390) · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-48445
- **REFERENCE** CVE-2022-30034 · **DESCRIPTION** Chain: Web UI for a Python RPC framework does not use regex anchors to validate user login emails (CWE-777), potentially allowing bypass of OAuth (CWE-1390). · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30034
- **REFERENCE** CVE-2022-35248 · **DESCRIPTION** Chat application skips validation when Central Authentication Service (CAS) is enabled, effectively removing the second factor from two-factor authentication · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-35248
- **REFERENCE** CVE-2021-3116 · **DESCRIPTION** Chain: Python-based HTTP Proxy server uses the wrong boolean operators (CWE-480) causing an in

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:287:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Authentication and Password Management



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
