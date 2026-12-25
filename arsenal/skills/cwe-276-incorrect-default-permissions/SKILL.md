---
name: cwe-276-incorrect-default-permissions
description: "CWE-276 — Incorrect Default Permissions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-276 — Incorrect Default Permissions

**ID:** CWE-276  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, default, permissions

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

During installation, installed file permissions are set to allow anyone to modify those files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation
- **PHASE** Installation Operation

## Detection methods

- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Inter-application Flow Analysis · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Binary / Bytecode disassembler - then use manual analysis for vulnerabilities & anomalies · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Automated Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Host-based Vulnerability Scanners - Examine configuration for flaws, verifying that audit mechanisms work, ensure host configuration meets certain predefined criteria Web Application Scanner Web Services Scanner Database Scanners · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be usef

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2005-1941 · **DESCRIPTION** Executables installed world-writable. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1941
- **REFERENCE** CVE-2002-1713 · **DESCRIPTION** Home directories installed world-readable. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1713
- **REFERENCE** CVE-2001-1550 · **DESCRIPTION** World-writable log files allow information loss; world-readable file has cleartext passwords. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1550
- **REFERENCE** CVE-2002-1711 · **DESCRIPTION** World-readable directory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1711
- **REFERENCE** CVE-2002-1844 · **DESCRIPTION** Windows product uses insecure permissions when installing on Solaris (genesis: port error). · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1844
- **REFERENCE** CVE-2001-0497 · **DESCRIPTION** Insecure permissions for a sh

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** The architecture needs to access and modification attributes for files to only those users who actually require those actions.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:732:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:732:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 1 127 81

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Insecure Default Permissions
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO06-C · **ENTRY NAME** Create files with appropriate access permissions
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** FIO01-J · **ENTRY NAME** Create files with appropriate access permission
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 2-4 · **ENTRY NAME** Req SP.03.08
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 2.1

## Notes

::TYPE:Maintenance:NOTE:As of CWE 4.19, this entry is being considered for deprecation or significant revision. Its name and description are inconsistent. The name is more general, and the description is more specific. The description emphasizes the installation phase only; mentions only files; and emphasizes modification of those files. The name applies to any type of resource, does not mention the specific permissions, and could be relevant to any SDLC phase.::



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
