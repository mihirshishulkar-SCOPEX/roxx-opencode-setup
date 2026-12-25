---
name: cwe-201-insertion-of-sensitive-information-into-sent-data
description: "CWE-201 — Insertion of Sensitive Information Into Sent Data. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-201 — Insertion of Sensitive Information Into Sent Data

**ID:** CWE-201  ·  **Category:** cwe  ·  **Tags:** cwe, base, insertion, sensitive, information, sent, data

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The code transmits data to another actor, but a portion of the data includes sensitive information that should not be accessible to that actor.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **IMPACT** Read Memory · **IMPACT** Read Application Data · **NOTE** Sensitive data may be exposed to attackers.

### Observed examples

- **REFERENCE** CVE-2026-105769 · **DESCRIPTION** Chain: Go-based product validates hostnames for a container registry using a regular expression that does not have anchors (CWE-777), allowing an access token to be sent to malicious hostnames that contain a specific substring (CWE-201, CWE-522). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-105769
- **REFERENCE** CVE-2023-27265 · **DESCRIPTION** collaboration platform does not honor a show email address setting for a response by an API endpoint · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-27265
- **REFERENCE** CVE-2023-32275 · **DESCRIPTION** RPC server for a VPN product returns an object that contains heap addresses · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-32275
- **REFERENCE** CVE-2022-0708 · **DESCRIPTION** Collaboration platform does not clear team emails in a response, allowing leak of email addresses · **

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Specify which data in the software should be regarded as sensitive. Consider which types of users should have access to which types of data.
- **PHASE** Implementation · **DESCRIPTION** Ensure that any possibly sensitive data specified in the requirements is verified with designers to ensure that it is either a calculated risk or mitigated elsewhere. Any information that is not necessary to the functionality should be removed in order to lower both the overhead and the possibility of security sensitive data being sent.
- **PHASE** System Configuration · **DESCRIPTION** Setup default error messages so that unexpected errors do not disclose sensitive information.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:200:VIEW ID:1000:ORDINAL:Primary NATURE:CanAlsoBe:CWE ID:209:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:202:VIEW ID:1000

**Related attack patterns (CAPEC):** 12 217 612 613 618 619 621 622 623

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Accidental leaking of sensitive information through sent data

## Notes

::TYPE:Other:NOTE:Sensitive information could include data that is sensitive in and of itself (such as credentials or private messages), or otherwise useful in the further exploitation of the system (such as internal file system structure).::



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
