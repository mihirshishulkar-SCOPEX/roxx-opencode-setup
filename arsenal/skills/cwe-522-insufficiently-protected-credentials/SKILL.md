---
name: cwe-522-insufficiently-protected-credentials
description: "CWE-522 — Insufficiently Protected Credentials. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-522 — Insufficiently Protected Credentials

**ID:** CWE-522  ·  **Category:** cwe  ·  **Tags:** cwe, class, insufficiently, protected, credentials

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product transmits or stores authentication credentials, but it uses an insecure method that is susceptible to unauthorized interception and/or retrieval.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** An attacker could gain access to user accounts and access sensitive data used by the user accounts.

### Observed examples

- **REFERENCE** CVE-2026-105769 · **DESCRIPTION** Chain: Go-based product validates hostnames for a container registry using a regular expression that does not have anchors (CWE-777), allowing an access token to be sent to malicious hostnames that contain a specific substring (CWE-201, CWE-522). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-105769
- **REFERENCE** CVE-2022-30018 · **DESCRIPTION** A messaging platform serializes all elements of User/Group objects, making private information available to adversaries · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30018
- **REFERENCE** CVE-2022-29959 · **DESCRIPTION** Initialization file contains credentials that can be decoded using a simple string transformation · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29959
- **REFERENCE** CVE-2022-35411 · **DESCRIPTION** Python-based RPC framework enables pickle functionality by d

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use an appropriate security mechanism to protect the credentials.
- **PHASE** Architecture and Design · **DESCRIPTION** Make appropriate use of cryptography to protect the credentials.
- **PHASE** Implementation · **DESCRIPTION** Use industry standards to protect the credentials (e.g. LDAP, keystore, etc.).

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:287:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:668:VIEW ID:1000

**Related attack patterns (CAPEC):** 102 474 50 509 551 555 560 561 600 644 645 652 653

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A7 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific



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
