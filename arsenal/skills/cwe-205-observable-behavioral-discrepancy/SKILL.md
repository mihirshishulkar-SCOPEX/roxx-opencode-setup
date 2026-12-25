---
name: cwe-205-observable-behavioral-discrepancy
description: "CWE-205 — Observable Behavioral Discrepancy. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-205 — Observable Behavioral Discrepancy

**ID:** CWE-205  ·  **Category:** cwe  ·  **Tags:** cwe, base, observable, behavioral, discrepancy

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product's behaviors indicate important differences that may be observed by unauthorized actors in a way that reveals (1) its internal state or decision process, or (2) differences from other products with equivalent functionality.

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

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Bypass Protection Mechanism · **NOTE** Attackers could use knowledge of these internal operations to simplify or optimize their attack. In some cases, behavioral discrepancies can be used by attackers to form a side channel.

### Observed examples

- **REFERENCE** CVE-2002-0208 · **DESCRIPTION** Product modifies TCP/IP stack and ICMP error messages in unusual ways that show the product is in use. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0208
- **REFERENCE** CVE-2004-2252 · **DESCRIPTION** Behavioral infoleak by responding to SYN-FIN packets. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2252

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ideally, a product should provide as little information about its internal operations as possible.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:203:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:514:VIEW ID:1000

**Related attack patterns (CAPEC):** 541 580

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Behavioral Discrepancy Infoleak
- **TAXONOMY NAME** WASC · **ENTRY ID** 45 · **ENTRY NAME** Fingerprinting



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
