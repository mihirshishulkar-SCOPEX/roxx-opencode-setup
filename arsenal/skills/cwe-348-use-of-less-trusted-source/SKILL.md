---
name: cwe-348-use-of-less-trusted-source
description: "CWE-348 — Use of Less Trusted Source. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-348 — Use of Less Trusted Source

**ID:** CWE-348  ·  **Category:** cwe  ·  **Tags:** cwe, base, less, trusted, source

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product has two different sources of the same data or information, but it uses the source that has less support for verification, is less trusted, or is less resistant to attack.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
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

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** An attacker could utilize the untrusted data source to bypass protection mechanisms and gain access to sensitive data.

### Observed examples

- **REFERENCE** CVE-2001-0860 · **DESCRIPTION** Product uses IP address provided by a client, instead of obtaining it from the packet headers, allowing easier spoofing. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0860
- **REFERENCE** CVE-2004-1950 · **DESCRIPTION** Web product uses the IP address in the X-Forwarded-For HTTP header instead of a server variable that uses the connecting IP address, allowing filter bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1950
- **REFERENCE** CVE-2001-0908 · **DESCRIPTION** Product logs IP address specified by the client instead of obtaining it from the packet headers, allowing information hiding. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0908
- **REFERENCE** CVE-2006-1126 · **DESCRIPTION** PHP application uses IP address from X-Forwarded-For HTTP header, instead of REMOTE_ADDR. · **LINK** https://www.cve.org/CVERecord

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 141 142 73 76 85

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Use of Less Trusted Source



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
