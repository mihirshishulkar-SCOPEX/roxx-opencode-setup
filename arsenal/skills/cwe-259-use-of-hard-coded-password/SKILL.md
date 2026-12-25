---
name: cwe-259-use-of-hard-coded-password
description: "CWE-259 — Use of Hard-coded Password. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-259 — Use of Hard-coded Password

**ID:** CWE-259  ·  **Category:** cwe  ·  **Tags:** cwe, variant, hard, coded, password

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product contains a hard-coded password, which it uses for its own inbound authentication or for outbound authentication to external components.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Architecture and Design

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session.
- **METHOD** Black Box · **DESCRIPTION** Use monitoring tools that examine the software's process as it interacts with the operating system and the network. This technique is useful in cases when source code is unavailable, if the software was not developed by you, or if you want to verify that the build phase did not introduce any new weaknesses. Examples include debuggers that directly attach to the running process; system-call tracing utilities such as truss (Solaris) and strace (Linux); system activity monitors such as FileMon, RegMon, Process Monitor, and other Sysinternals utilities (Windows); and sniffers and protocol analyzers that monitor network traffic. Attach the monitor to the process and perform a login. Using disassembled code, look at the associated instructions and see if any of them appear to be comparing the input to a fixed string or value.
- **METHOD** Automated Static Analysis · **DESCRIPTION*

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** If hard-coded passwords are used, it is almost certain that malicious users can gain access through the account in question.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Hide Activities · **IMPACT** Reduce Maintainability · **NOTE** A hard-coded password typically leads to a significant authentication failure that can be difficult for the system administrator to detect. Once detected, it can be difficult to fix, so the administrator may be forced into disabling the product entirely.

### Observed examples

- **REFERENCE** CVE-2022-29964 · **DESCRIPTION** Distributed Control System (DCS) has hard-coded passwords for local shell access · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29964
- **REFERENCE** CVE-2021-37555 · **DESCRIPTION** Telnet service for IoT feeder for dogs and cats has hard-coded password [REF-1288] · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-37555
- **REFERENCE** CVE-2021-35033 · **DESCRIPTION** Firmware for a WiFi router uses a hard-coded password for a BusyBox shell, allowing bypass of authentication through the UART port · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-35033

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** For outbound authentication: store passwords outside of the code in a strongly-protected, encrypted configuration file or database that is protected from access by all outsiders, including other local users on the same system. Properly protect the key (CWE-320). If you cannot use encryption to protect the file, then make sure that the permissions are as restrictive as possible.
- **PHASE** Architecture and Design · **DESCRIPTION** For inbound authentication: Rather than hard-code a default username and password for first time logins, utilize a first login mode that requires the user to enter a unique strong password.
- **PHASE** Architecture and Design · **DESCRIPTION** Perform access control checks and limit which entities can access the feature that requires the hard-coded password. For example, a feature might only be enabled through the system console instead of through a network connection.
- **PHASE** Architecture and Design · **DESCRIPTION** For inbound authentication: apply strong one-way hashes to your passwords and store those hashes in a configuration file or database with appropriate access control. That way, theft of the file/database still requires the attacker to try to crack the password. When receiving an incoming password during authentication, take the hash of the password and compare it to the hash that you have saved. Use randomly assigned salts for each separate hash that you generate. This increases 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:798:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:798:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:798:VIEW ID:1340:ORDINAL:Primary NATURE:PeerOf:CWE ID:321:VIEW ID:1000 NATURE:PeerOf:CWE ID:257:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Password Management: Hard-Coded Password
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Use of hard-coded password
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A3 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** MSC03-J · **ENTRY NAME** Never hard code sensitive information
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP33 · **ENTRY NAME** Hardcoded sensitive data

## Notes

::TYPE:Maintenance:NOTE:It might be appropriate to split this entry into an inbound variant and an outbound variant. These variants are likely to have different consequences, detectability, etc., although such differences are not suitable for a split. More importantly, from a vulnerability theory perspective, they might be characterized as different behaviors. The difference is in where the hard-coded password is stored - on the component performing the authentication, or the component that is connecting to the external component that requires authentication. However, as with many weaknesses, the vulnerability topology should not be regarded as important enough for splits. For example, separate weaknesses do not exist for client-to-server buffer overflows versus server-to-client buffer ove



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
