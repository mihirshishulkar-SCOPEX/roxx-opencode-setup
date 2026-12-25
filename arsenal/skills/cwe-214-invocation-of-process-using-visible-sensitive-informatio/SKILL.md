---
name: cwe-214-invocation-of-process-using-visible-sensitive-informatio
description: "CWE-214 — Invocation of Process Using Visible Sensitive Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-214 — Invocation of Process Using Visible Sensitive Information

**ID:** CWE-214  ·  **Category:** cwe  ·  **Tags:** cwe, base, invocation, process, visible, sensitive, information

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

A process is invoked with sensitive command-line arguments, environment variables, or other elements that can be seen by other processes on the operating system.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Many operating systems allow a user to list information about processes that are owned by other users, possibly including command line arguments or environment variable settings.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Operation

**Functional areas**

- Program Invocation

**Affected resources**

- System Process

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** When this data contains sensitive information such as credentials, it might allow other users to launch an attack against the product or related resources.

### Observed examples

- **REFERENCE** CVE-2023-38994 · **DESCRIPTION** IAM product includes LDAP password in a process call, allowing local users to obtain the password · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-38994
- **REFERENCE** CVE-2005-1387 · **DESCRIPTION** password passed on command line · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1387
- **REFERENCE** CVE-2005-2291 · **DESCRIPTION** password passed on command line · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2291
- **REFERENCE** CVE-2001-1565 · **DESCRIPTION** username/password on command line allows local users to view via ps or other process listing programs · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1565
- **REFERENCE** CVE-2004-1948 · **DESCRIPTION** Username/password on command line allows local users to view via ps or other process listing programs. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1948
-

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:497:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Process information infoleak to other processes
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data

## Notes

::TYPE:Research Gap:NOTE:Under-studied, especially environment variables.::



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
