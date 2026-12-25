---
name: cwe-187-partial-string-comparison
description: "CWE-187 — Partial String Comparison. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-187 — Partial String Comparison

**ID:** CWE-187  ·  **Category:** cwe  ·  **Tags:** cwe, variant, partial, string, comparison

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product performs a string comparison that only examines a portion of the string before determining whether there is a match.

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

- **SCOPE** Integrity · **SCOPE** Access Control · **IMPACT** Alter Execution Logic · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker might succeed in authentication by providing a small password that matches the associated portion of the larger, correct password.

### Observed examples

- **REFERENCE** CVE-2014-6394 · **DESCRIPTION** Product does not prevent access to restricted directories due to partial string comparison with a public directory · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-6394
- **REFERENCE** CVE-2004-1012 · **DESCRIPTION** Argument parser of an IMAP server treats a partial command body[p as if it is body.peek, leading to index error and out-of-bounds corruption. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1012
- **REFERENCE** CVE-2004-0765 · **DESCRIPTION** Web browser only checks the hostname portion of a certificate when the hostname portion of the URI is not a fully qualified domain name (FQDN), which allows remote attackers to spoof trusted certificates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0765
- **REFERENCE** CVE-2002-1374 · **DESCRIPTION** One-character password by attacker checks only against first character o

## Remediation

- **PHASE** Testing · **DESCRIPTION** Thoroughly test the comparison scheme before deploying code into production. Perform positive testing as well as negative testing.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1023:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Partial Comparison

## Notes

::TYPE:Relationship:NOTE:This is conceptually similar to other weaknesses, such as insufficient verification and regular expression errors. It is primary to some weaknesses.::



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
