---
name: cwe-1472-generation-of-credential-with-long-expiration
description: "CWE-1472 — Generation of Credential with Long Expiration. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1472 — Generation of Credential with Long Expiration

**ID:** CWE-1472  ·  **Category:** cwe  ·  **Tags:** cwe, base, generation, credential, long, expiration

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product generates or relies on a credential such as a key, certificate, password, confirmation code, or token, but the credential does not expire or has an expiration that is too long, i.e., the expiration is insufficient for the intended security policy of the product.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** System Configuration
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** If the credentials are provided through a communications protocol, monitor the communications related to credential generation and examine any expiration dates or times that are set.
- **METHOD** Manual Analysis · **DESCRIPTION** Examine the code to determine where credentials are created or updated, and determine how any expiration dates or times are set.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Varies by Context · **NOTE** The consequences vary depending on how the credential is intended for use within the product. At the least, a long expiration date gives an attacker more time to steal or guess the credential, and if compromised, the attacker would have more time than desired in order to conduct malicious activities.

### Observed examples

- **REFERENCE** CVE-2026-96616 · **DESCRIPTION** Video encoder web interface issues authentication tokens with an expiration time that is longer than the expected session lifetime. · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-96616
- **REFERENCE** CVE-2026-33707 · **DESCRIPTION** Chain: Learning management system generates tokens without an expiration (CWE-1472), making its password reset mechanism weak (CWE-640). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-33707
- **REFERENCE** CVE-2026-26342 · **DESCRIPTION** firmware camera system creates an authentication token with insufficient expiration. · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-26342
- **REFERENCE** CVE-2026-21622 · **DESCRIPTION** Package manager for Erlang uses password reset tokens that do not expire. · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-21622
- **REFERENCE** CVE-2026-8760 · **DESCRI

## Remediation

- **PHASE** Implementation Operation · **DESCRIPTION** For each credential that is created, reset, or used, ensure that the expiration is set to be as short as possible while preserving usability.
- **PHASE** Architecture and Design · **DESCRIPTION** Design the product to analyze the credentials that it manages, and provide mechanisms to provide secure defaults, and/or a capability to warn users about excessive expiration.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:664:VIEW ID:1000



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
