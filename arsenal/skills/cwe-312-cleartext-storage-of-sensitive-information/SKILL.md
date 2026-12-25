---
name: cwe-312-cleartext-storage-of-sensitive-information
description: "CWE-312 — Cleartext Storage of Sensitive Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-312 — Cleartext Storage of Sensitive Information

**ID:** CWE-312  ·  **Category:** cwe  ·  **Tags:** cwe, base, cleartext, storage, sensitive, information

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product stores sensitive information in cleartext within a resource that might be accessible to another control sphere.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Cloud Computing · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** An attacker with access to the system could read sensitive information stored in cleartext (i.e., unencrypted). Even if the information is encoded in a way that is not human-readable, certain techniques could determine which encoding is being used, then decode the information.

### Observed examples

- **REFERENCE** CVE-2022-26390 · **DESCRIPTION** wireless battery product stores credentials and Personal Health Information (PHI) without encryption · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-26390
- **REFERENCE** CVE-2022-30275 · **DESCRIPTION** Remote Terminal Unit (RTU) uses a driver that relies on a password stored in plaintext. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30275
- **REFERENCE** CVE-2009-2272 · **DESCRIPTION** password and username stored in cleartext in a cookie · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2272
- **REFERENCE** CVE-2009-1466 · **DESCRIPTION** password stored in cleartext in a file with insecure permissions · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1466
- **REFERENCE** CVE-2009-0152 · **DESCRIPTION** chat program disables SSL in some circumstances even when the user says to use SSL. · **LINK** https://www.cve.org/C

## Remediation

- **PHASE** Implementation System Configuration Operation · **DESCRIPTION** When storing data in the cloud (e.g., S3 buckets, Azure blobs, Google Cloud Storage, etc.), use the provider's controls to encrypt the data at rest. [REF-1297] [REF-1299] [REF-1301]
- **PHASE** Implementation System Configuration Operation · **DESCRIPTION** In some systems/environments such as cloud, the use of double encryption (at both the software and hardware layer) might be required, and the developer might be solely responsible for both layers, instead of shared responsibility with the administrator of the broader system/environment.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:311:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:311:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:922:VIEW ID:1000

**Related attack patterns (CAPEC):** 37

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Plaintext Storage of Sensitive Information
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 4.1 a)
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 4.1
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Data Protection

## Notes

::TYPE:Terminology:NOTE:Different people use cleartext and plaintext to mean the same thing: the lack of encryption. However, within cryptography, these have more precise meanings. Plaintext is the information just before it is fed into a cryptographic algorithm, including already-encrypted text. Cleartext is any information that is unencrypted, although it might be in an encoded form that is not easily human-readable (such as base64 encoding).::TYPE:Other:NOTE:When organizations adopt cloud services, it can be easier for attackers to access the data from anywhere on the Internet.::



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
