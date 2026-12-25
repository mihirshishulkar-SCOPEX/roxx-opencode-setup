---
name: cwe-279-incorrect-execution-assigned-permissions
description: "CWE-279 — Incorrect Execution-Assigned Permissions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-279 — Incorrect Execution-Assigned Permissions

**ID:** CWE-279  ·  **Category:** cwe  ·  **Tags:** cwe, variant, incorrect, execution, assigned, permissions

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

While it is executing, the product sets the permissions of an object in a way that violates the intended permissions that have been specified by the user.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Architecture and Design
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2002-0265 · **DESCRIPTION** Log files opened read/write. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0265
- **REFERENCE** CVE-2003-0876 · **DESCRIPTION** Log files opened read/write. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0876
- **REFERENCE** CVE-2002-1694 · **DESCRIPTION** Log files opened read/write. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1694

## Remediation

- **PHASE** Architecture and Design Operation · **DESCRIPTION** Very carefully manage the setting, management, and handling of privileges. Explicitly manage trust zones in the software.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:732:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 81

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Insecure execution-assigned permissions
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO06-C · **ENTRY NAME** Create files with appropriate access permissions
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** FIO01-J · **ENTRY NAME** Create files with appropriate access permission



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
