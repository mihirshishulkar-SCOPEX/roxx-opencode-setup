---
name: cwe-778-insufficient-logging
description: "CWE-778 — Insufficient Logging. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-778 — Insufficient Logging

**ID:** CWE-778  ·  **Category:** cwe  ·  **Tags:** cwe, base, logging

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

When a security-critical event occurs, the product either does not record the event or omits important details about the event when logging it.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Cloud Computing · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** As organizations adopt cloud storage resources, these technologies often require configuration changes to enable detailed logging information, since detailed logging can incur additional costs. This could lead to telemetry gaps in critical audit logs. For example, in Azure, the default value for logging is disabled.
- **PHASE** Operation · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** Malicious behavior can become more difficult to detect, such as a failed login attempt. This may hinder forensic analysis after an attack succeeds. There will be no trail for forensic analysis, and discovering the cause of problems or the source of attacks may become more difficult or impossible.

### Observed examples

- **REFERENCE** CVE-2008-4315 · **DESCRIPTION** server does not log failed authentication attempts, making it easier for attackers to perform brute force password guessing without being detected · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-4315
- **REFERENCE** CVE-2008-1203 · **DESCRIPTION** admin interface does not log failed authentication attempts, making it easier for attackers to perform brute force password guessing without being detected · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-1203
- **REFERENCE** CVE-2007-3730 · **DESCRIPTION** default configuration for POP server does not log source IP or username for login attempts · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-3730
- **REFERENCE** CVE-2007-1225 · **DESCRIPTION** proxy does not log requests without http:// in the URL, allowing web surfers to access restricted web content without detection · **LINK** h

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use a centralized logging mechanism that supports multiple levels of detail.
- **PHASE** Implementation · **DESCRIPTION** Ensure that all security-related successes and failures can be logged. When storing data in the cloud (e.g., AWS S3 buckets, Azure blobs, Google Cloud Storage, etc.), use the provider's controls to enable and capture detailed logging information.
- **PHASE** Operation · **DESCRIPTION** Be sure to set the level of logging appropriately in a production environment. Sufficient data should be logged to enable system administrators to detect attacks, diagnose errors, and recover from attacks. At the same time, logging too much data (CWE-779) can cause the same problems, including unexpected costs when using a cloud environment.
- **PHASE** Operation · **DESCRIPTION** To enable storage logging using Azure's Portal, navigate to the name of the Storage Account, locate Monitoring (CLASSIC) section, and select Diagnostic settings (classic). For each of the various properties (blob, file, table, queue), ensure the status is properly set for the desired logging data. If using PowerShell, the Set-AzStorageServiceLoggingProperty command could be called using appropriate -ServiceType, -LoggingOperations, and -RetentionDays arguments.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:223:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0020 · **ENTRY NAME** Implement Informative Event Logging
- **TAXONOMY NAME** PLC Top 20 · **ENTRY ID** 17 · **ENTRY NAME** Log PLC uptime and trend it on the HMI
- **TAXONOMY NAME** PLC Top 20 · **ENTRY ID** 18 · **ENTRY NAME** Log PLC hard stops and trend them on the HMI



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
