---
name: cwe-684-incorrect-provision-of-specified-functionality
description: "CWE-684 — Incorrect Provision of Specified Functionality. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-684 — Incorrect Provision of Specified Functionality

**ID:** CWE-684  ·  **Category:** cwe  ·  **Tags:** cwe, class, incorrect, provision, specified, functionality

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The code does not function according to its published specifications, potentially leading to incorrect usage.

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

- **SCOPE** Other · **IMPACT** Quality Degradation · **IMPACT** Unexpected State · **IMPACT** Varies by Context · **NOTE** When providing functionality to an external party, it is important that the product behaves in accordance with the details specified. When requirements of nuances are not documented, the functionality may produce unintended behaviors for the caller, possibly leading to an exploitable state.

### Observed examples

- **REFERENCE** CVE-2002-1446 · **DESCRIPTION** Error checking routine in PKCS#11 library returns OK status even when invalid signature is detected, allowing spoofed messages. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1446
- **REFERENCE** CVE-2001-1559 · **DESCRIPTION** Chain: System call returns wrong value (CWE-393), leading to a resultant NULL dereference (CWE-476). · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1559
- **REFERENCE** CVE-2003-0187 · **DESCRIPTION** Program uses large timeouts on unconfirmed connections resulting from inconsistency in linked lists implementations. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0187
- **REFERENCE** CVE-1999-1446 · **DESCRIPTION** UI inconsistency; visited URLs list not cleared when Clear History option is selected. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1446

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that your code strictly conforms to specifications.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:710:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** PRE09-C · **ENTRY NAME** Do not replace secure functions with less secure functions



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
