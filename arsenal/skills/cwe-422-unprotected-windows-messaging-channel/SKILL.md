---
name: cwe-422-unprotected-windows-messaging-channel
description: "CWE-422 — Unprotected Windows Messaging Channel. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-422 — Unprotected Windows Messaging Channel

**ID:** CWE-422  ·  **Category:** cwe  ·  **Tags:** cwe, variant, unprotected, windows, messaging, channel

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly verify the source of a message in the Windows Messaging System while running at elevated privileges, creating an alternate channel through which an attacker can directly send a message to the product.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design

**Affected resources**

- System Process

**Alternate terms**

- **TERM** Shatter

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2002-0971 · **DESCRIPTION** Bypass GUI and access restricted dialog box. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0971
- **REFERENCE** CVE-2002-1230 · **DESCRIPTION** Gain privileges via Windows message. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1230
- **REFERENCE** CVE-2003-0350 · **DESCRIPTION** A control allows a change to a pointer for a callback function using Windows message. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0350
- **REFERENCE** CVE-2003-0908 · **DESCRIPTION** Product launches Help functionality while running with raised privileges, allowing command execution using Windows message to access open file dialog. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0908
- **REFERENCE** CVE-2004-0213 · **DESCRIPTION** Attacker uses Shatter attack to bypass GUI-enforced protection for CVE-2003-0908. · **LINK** https://www.cve.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Always verify and authenticate the source of the message.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:420:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:360:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unprotected Windows Messaging Channel ('Shatter')
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP30 · **ENTRY NAME** Missing endpoint authentication

## Notes

::TYPE:Relationship:NOTE:Overlaps privilege errors and UI errors.::TYPE:Research Gap:NOTE:Possibly under-reported, probably under-studied. It is suspected that a number of publicized vulnerabilities that involve local privilege escalation on Windows systems may be related to Shatter attacks, but they are not labeled as such. Alternate channel attacks likely exist in other operating systems and messaging models, e.g. in privileged X Windows applications, but examples are not readily available.::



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
