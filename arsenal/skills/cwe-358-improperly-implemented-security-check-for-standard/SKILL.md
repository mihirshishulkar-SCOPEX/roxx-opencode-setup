---
name: cwe-358-improperly-implemented-security-check-for-standard
description: "CWE-358 — Improperly Implemented Security Check for Standard. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-358 — Improperly Implemented Security Check for Standard

**ID:** CWE-358  ·  **Category:** cwe  ·  **Tags:** cwe, base, improperly, implemented, security, check, standard

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not implement or incorrectly implements one or more security-relevant checks as specified by the design of a standardized algorithm, protocol, or technique.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** This is an implementation error, in which the algorithm/technique requires certain security-related behaviors or conditions that are not implemented or checked properly, thus causing a vulnerability.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2002-0862 · **DESCRIPTION** Browser does not verify Basic Constraints of a certificate, even though it is required, allowing spoofing of trusted certificates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0862
- **REFERENCE** CVE-2002-0970 · **DESCRIPTION** Browser does not verify Basic Constraints of a certificate, even though it is required, allowing spoofing of trusted certificates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0970
- **REFERENCE** CVE-2002-1407 · **DESCRIPTION** Browser does not verify Basic Constraints of a certificate, even though it is required, allowing spoofing of trusted certificates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1407
- **REFERENCE** CVE-2005-0198 · **DESCRIPTION** Logic error prevents some required conditions from being enforced during Challenge-Response Authentication Mechanism with MD5 (CRAM-MD5). · *

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:573:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:693:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:345:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:290:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Improperly Implemented Security Check for Standard

## Notes

::TYPE:Relationship:NOTE:This is a missing step error on the product side, which can overlap weaknesses such as insufficient verification and spoofing. It is frequently found in cryptographic and authentication errors. It is sometimes resultant.::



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
