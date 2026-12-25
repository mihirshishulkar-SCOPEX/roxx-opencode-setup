---
name: cwe-1393-use-of-default-password
description: "CWE-1393 — Use of Default Password. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1393 — Use of Default Password

**ID:** CWE-1393  ·  **Category:** cwe  ·  **Tags:** cwe, base, default, password

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses default passwords for potentially critical functionality.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** It is common practice for products to be designed to use default passwords for authentication. The rationale is to simplify the manufacturing process or the system administrator's task of installation and deployment into an enterprise. However, if admins do not change the defaults, then it makes it easier for attackers to quickly bypass authentication across multiple organizations.

## Detection methods

- **METHOD** Automated Analysis · **DESCRIPTION** There are many lists of default passwords and default-password scanning tools that are easily available.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Authentication · **IMPACT** Gain Privileges or Assume Identity

### Observed examples

- **REFERENCE** CVE-2022-30270 · **DESCRIPTION** Remote Terminal Unit (RTU) uses default credentials for some SSH accounts · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30270
- **REFERENCE** CVE-2022-2336 · **DESCRIPTION** OPC Unified Architecture (OPC UA) industrial automation product has a default password · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-2336
- **REFERENCE** CVE-2021-38759 · **DESCRIPTION** microcontroller board has default password, allowing admin access · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-38759
- **REFERENCE** CVE-2021-44480 · **DESCRIPTION** children's smart watch has default passwords allowing attackers to send SMS commands and listen to the device's surroundings · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-44480
- **REFERENCE** CVE-2020-11624 · **DESCRIPTION** surveillance camera has default password for the admin account · **LI

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Prohibit use of default, hard-coded, or other values that do not vary for each installation of the product - especially for separate organizations. · **EFFECTIVENESS** High
- **PHASE** Documentation · **DESCRIPTION** Ensure that product documentation clearly emphasizes the presence of default passwords and provides steps for the administrator to change them. · **EFFECTIVENESS** Limited
- **PHASE** Architecture and Design · **DESCRIPTION** Force the administrator to change the credential upon installation. · **EFFECTIVENESS** High
- **PHASE** Installation Operation · **DESCRIPTION** The product administrator could change the defaults upon installation or during operation. · **EFFECTIVENESS** Moderate

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1392:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Database Security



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
