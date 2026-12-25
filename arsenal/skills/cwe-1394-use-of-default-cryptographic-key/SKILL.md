---
name: cwe-1394-use-of-default-cryptographic-key
description: "CWE-1394 — Use of Default Cryptographic Key. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1394 — Use of Default Cryptographic Key

**ID:** CWE-1394  ·  **Category:** cwe  ·  **Tags:** cwe, base, default, cryptographic

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a default cryptographic key for potentially critical functionality.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** It is common practice for products to be designed to use default keys. The rationale is to simplify the manufacturing process or the system administrator's task of installation and deployment into an enterprise. However, there is a risk that admins might not change the defaults.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Authentication · **IMPACT** Gain Privileges or Assume Identity · **NOTE** It is easier for attackers to bypass authentication quickly across multiple organizations.

### Observed examples

- **REFERENCE** CVE-2018-3825 · **DESCRIPTION** cloud cluster management product has a default master encryption key · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-3825
- **REFERENCE** CVE-2016-1561 · **DESCRIPTION** backup storage product has a default SSH public key in the authorized_keys file, allowing root access · **LINK** https://www.cve.org/CVERecord?id=CVE-2016-1561
- **REFERENCE** CVE-2010-2306 · **DESCRIPTION** Intrusion Detection System (IDS) uses the same static, private SSL keys for multiple devices and installations, allowing decryption of SSL traffic · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-2306

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Prohibit use of default, hard-coded, or other values that do not vary for each installation of the product - especially for separate organizations. · **EFFECTIVENESS** High
- **PHASE** Architecture and Design · **DESCRIPTION** Force the administrator to change the credential upon installation. · **EFFECTIVENESS** High
- **PHASE** Installation Operation · **DESCRIPTION** The product administrator could change the defaults upon installation or during operation. · **EFFECTIVENESS** Moderate

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1392:VIEW ID:1000:ORDINAL:Primary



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
