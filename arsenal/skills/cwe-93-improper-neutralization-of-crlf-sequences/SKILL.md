---
name: cwe-93-improper-neutralization-of-crlf-sequences
description: "CWE-93 — Improper Neutralization of CRLF Sequences. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-93 — Improper Neutralization of CRLF Sequences

**ID:** CWE-93  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, crlf, sequences

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses CRLF (carriage return line feeds) as a special element, e.g. to separate lines or records, but it does not neutralize or incorrectly neutralizes CRLF sequences from inputs.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Alternate terms**

- **TERM** CRLF Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2002-1771 · **DESCRIPTION** CRLF injection enables spam proxy (add mail headers) using email address or name. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1771
- **REFERENCE** CVE-2002-1783 · **DESCRIPTION** CRLF injection in API function arguments modify headers for outgoing requests. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1783
- **REFERENCE** CVE-2004-1513 · **DESCRIPTION** Spoofed entries in web server log file via carriage returns · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1513
- **REFERENCE** CVE-2006-4624 · **DESCRIPTION** Chain: inject fake log entries with fake timestamps using CRLF injection · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-4624
- **REFERENCE** CVE-2005-1951 · **DESCRIPTION** Chain: Application accepts CRLF in an object ID, allowing HTTP response splitting. · **LINK** https://www.cve.org/CVERecord?id=CVE-200

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Avoid using CRLF as a special sequence.
- **PHASE** Implementation · **DESCRIPTION** Appropriately filter or quote CRLF sequences in user-controlled input.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:74:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:117:VIEW ID:1000

**Related attack patterns (CAPEC):** 15 81

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** CRLF Injection
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A2 · **ENTRY NAME** Injection Flaws · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 24 · **ENTRY NAME** HTTP Request Splitting
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command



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
