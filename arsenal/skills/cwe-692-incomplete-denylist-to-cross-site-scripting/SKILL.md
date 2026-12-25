---
name: cwe-692-incomplete-denylist-to-cross-site-scripting
description: "CWE-692 — Incomplete Denylist to Cross-Site Scripting. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-692 — Incomplete Denylist to Cross-Site Scripting

**ID:** CWE-692  ·  **Category:** cwe  ·  **Tags:** cwe, compound, incomplete, denylist, cross, site, scripting

**Abstraction:** Compound · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a denylist-based protection mechanism to defend against XSS attacks, but the denylist is incomplete.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Attackers could create XSS variants that still work. While XSS might seem simple to prevent, web browsers vary so widely in how they parse web pages, that a denylist cannot keep track of all the variations. The XSS Cheat Sheet [REF-714] contains a large number of attacks that are intended to bypass incomplete denylists.

### Observed examples

- **REFERENCE** CVE-2007-5727 · **DESCRIPTION** Denylist only removes <SCRIPT> tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-5727
- **REFERENCE** CVE-2006-3617 · **DESCRIPTION** Denylist only removes <SCRIPT> tag. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-3617
- **REFERENCE** CVE-2006-4308 · **DESCRIPTION** Denylist only checks javascript: tag · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-4308

## Related

**Related weaknesses:** NATURE:StartsWith:CWE ID:184:VIEW ID:709:CHAIN ID:692 NATURE:ChildOf:CWE ID:184:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 120 267 71 80 85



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
