---
name: cwe-342-predictable-exact-value-from-previous-values
description: "CWE-342 — Predictable Exact Value from Previous Values. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-342 — Predictable Exact Value from Previous Values

**ID:** CWE-342  ·  **Category:** cwe  ·  **Tags:** cwe, base, predictable, exact, value, previous, values

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

An exact value or random number can be precisely predicted by observing previous values.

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

- **SCOPE** Other · **IMPACT** Varies by Context

### Observed examples

- **REFERENCE** CVE-2002-1463 · **DESCRIPTION** Firewall generates easily predictable initial sequence numbers (ISN), which allows remote attackers to spoof connections. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1463
- **REFERENCE** CVE-1999-0074 · **DESCRIPTION** Listening TCP ports are sequentially allocated, allowing spoofing attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0074
- **REFERENCE** CVE-1999-0077 · **DESCRIPTION** Predictable TCP sequence numbers allow spoofing. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0077
- **REFERENCE** CVE-2000-0335 · **DESCRIPTION** DNS resolver uses predictable IDs, allowing a local user to spoof DNS query results. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0335

## Remediation

- PHASE
- **DESCRIPTION** Increase the entropy used to seed a PRNG.
- **PHASE** Architecture and Design Requirements · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use products or modules that conform to FIPS 140-2 [REF-267] to avoid obvious entropy problems. Consult FIPS 140-2 Annex C (Approved Random Number Generators).
- **PHASE** Implementation · **DESCRIPTION** Use a PRNG that periodically re-seeds itself using input from high-quality sources, such as hardware devices with high entropy. However, do not re-seed too frequently, or else the entropy source might block.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:340:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Predictable Exact Value from Previous Values

## Notes

::TYPE:Maintenance:NOTE:As of CWE 4.5, terminology related to randomness, entropy, and predictability can vary widely. Within the developer and other communities, randomness is used heavily. However, within cryptography, entropy is distinct, typically implied as a measurement. There are no commonly-used definitions, even within standards documents and cryptography papers. Future versions of CWE will attempt to define these terms and, if necessary, distinguish between them in ways that are appropriate for different communities but do not reduce the usability of CWE for mapping, understanding, or other scenarios.::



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
