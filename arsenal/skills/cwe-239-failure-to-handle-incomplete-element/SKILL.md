---
name: cwe-239-failure-to-handle-incomplete-element
description: "CWE-239 — Failure to Handle Incomplete Element. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-239 — Failure to Handle Incomplete Element

**ID:** CWE-239  ·  **Category:** cwe  ·  **Tags:** cwe, variant, failure, handle, incomplete, element

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly handle when a particular element is not completely specified.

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

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State

### Observed examples

- **REFERENCE** CVE-2002-1532 · **DESCRIPTION** HTTP GET without rnrn CRLF sequences causes product to wait indefinitely and prevents other users from accessing it. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1532
- **REFERENCE** CVE-2003-0195 · **DESCRIPTION** Partial request is not timed out. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0195
- **REFERENCE** CVE-2005-2526 · **DESCRIPTION** MFV. CPU exhaustion in printer via partial printing request then early termination of connection. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2526
- **REFERENCE** CVE-2002-1906 · **DESCRIPTION** CPU consumption by sending incomplete HTTP requests and leaving the connections open. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1906

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:237:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:404:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Incomplete Element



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
