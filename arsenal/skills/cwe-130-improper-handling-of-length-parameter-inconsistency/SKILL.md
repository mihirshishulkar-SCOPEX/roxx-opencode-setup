---
name: cwe-130-improper-handling-of-length-parameter-inconsistency
description: "CWE-130 — Improper Handling of Length Parameter Inconsistency. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-130 — Improper Handling of Length Parameter Inconsistency

**ID:** CWE-130  ·  **Category:** cwe  ·  **Tags:** cwe, base, handling, length, parameter, inconsistency

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product parses a formatted message or structure, but it does not handle or incorrectly handles a length field that is inconsistent with the actual length of the associated data.

### Extended description

If an attacker can manipulate the length parameter associated with an input such that it is inconsistent with the actual length of the input, this can be leveraged to cause the target application to behave in unexpected, and possibly, malicious ways. One of the possible motives for doing so is to pass in arbitrarily large input to the application. Another possible motivation is the modification of application state by including invalid data for subsequent properties of the application. Such weaknesses commonly lead to attacks such as buffer overflows and execution of arbitrary code.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** length manipulation
- **TERM** length tampering

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Memory · **IMPACT** Modify Memory · **IMPACT** Varies by Context

### Observed examples

- **REFERENCE** CVE-2014-0160 · **DESCRIPTION** Chain: Heartbleed bug receives an inconsistent length parameter (CWE-130) enabling an out-of-bounds read (CWE-126), returning memory that could include private cryptographic keys and other sensitive data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-0160
- **REFERENCE** CVE-2009-2299 · **DESCRIPTION** Web application firewall consumes excessive memory when an HTTP request contains a large Content-Length value but no POST data. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2299
- **REFERENCE** CVE-2001-0825 · **DESCRIPTION** Buffer overflow in internal string handling routine allows remote attackers to execute arbitrary commands via a length argument of zero or less, which disables the length check. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0825
- **REFERENCE** CVE-2001-1186 · **DESCRIPTION** Web server allows remot

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When processing structured incoming data containing a size field followed by raw data, ensure that you identify and resolve any inconsistencies between the size field and the actual size of the data.
- **PHASE** Implementation · **DESCRIPTION** Do not let the user control the size of the buffer.
- **PHASE** Implementation · **DESCRIPTION** Validate that the length of the user-supplied data is consistent with the buffer size.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:240:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:119:VIEW ID:1340:ORDINAL:Primary NATURE:CanPrecede:CWE ID:805:VIEW ID:1000

**Related attack patterns (CAPEC):** 47

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Length Parameter Inconsistency
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted Input to Command

## Notes

::TYPE:Relationship:NOTE:This probably overlaps other categories including zero-length issues.::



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
