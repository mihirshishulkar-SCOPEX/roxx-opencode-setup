---
name: cwe-311-missing-encryption-of-sensitive-data
description: "CWE-311 — Missing Encryption of Sensitive Data. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-311 — Missing Encryption of Sensitive Data

**ID:** CWE-311  ·  **Category:** cwe  ·  **Tags:** cwe, class, encryption, sensitive, data

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not encrypt sensitive or critical information before storage or transmission.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Operation

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** The characterization of sensitive data often requires domain-specific understanding, so manual methods are useful. However, manual efforts might not achieve desired code coverage within limited time constraints. Black box methods may produce artifacts (e.g. stored data or unencrypted network transfer) that require manual evaluation. · **EFFECTIVENESS** High
- **METHOD** Automated Analysis · **DESCRIPTION** Automated measurement of the entropy of an input/output source may indicate the use or lack of encryption, but human analysis is still required to distinguish intentionally-unencrypted data (e.g. metadata) from sensitive data.
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Binary / Bytecode disassembler - then use manual analysis for vulnerabilities & anomalies · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Automated Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** If the application does not use a secure channel, such as SSL, to exchange sensitive information, it is possible for an attacker with access to the network traffic to sniff packets from the connection and uncover the data. This attack is not technically difficult, but does require physical access to some portion of the network over which the sensitive data travels. This access is usually somewhere near where the user is connected to the network (such as a colleague on the company network) but can be anywhere along the path from the user to the end server.
- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** Omitting the use of encryption in any program which transfers data over a network of any kind should be considered on par with delivering the data sent to each user on the local networks of both the sender and receiver. Worse, this omission allows for the injection of data into a stream of communication between two parties -- with no means for the victims to separate valid data from invalid. In this day of widespread network attacks and password collection sniff

### Observed examples

- **REFERENCE** CVE-2022-26390 · **DESCRIPTION** wireless battery product stores credentials and Personal Health Information (PHI) without encryption · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-26390
- **REFERENCE** CVE-2009-2272 · **DESCRIPTION** password and username stored in cleartext in a cookie · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2272
- **REFERENCE** CVE-2009-1466 · **DESCRIPTION** password stored in cleartext in a file with insecure permissions · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1466
- **REFERENCE** CVE-2009-0152 · **DESCRIPTION** chat program disables SSL in some circumstances even when the user says to use SSL. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-0152
- **REFERENCE** CVE-2009-1603 · **DESCRIPTION** Chain: product uses an incorrect public exponent when generating an RSA key, which effectively disables the encryption · *

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Clearly specify which data or resources are valuable enough that they should be protected by encryption. Require that any transmission or storage of this data/resource should use well-vetted encryption algorithms.
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that encryption is properly integrated into the system design, including but not necessarily limited to: Encryption that is needed to store or transmit private data of the users of the system Encryption that is needed to protect the system itself from unauthorized disclosure or tampering Identify the separate needs and contexts for encryption: One-way (i.e., only the user or recipient needs to have the key). This can be achieved using public key cryptography, or other techniques in which the encrypting party (i.e., the product) does not need to have access to a private key. Two-way (i.e., the encryption can be automatically performed on behalf of a user, but the key must be available so that the plaintext can be automatically recoverable by that user). This requires storage of the private key in a format that is recoverable only by the user (or perhaps by the operating system) in a way that cannot be recovered by others. Using threat modeling or other techniques, assume that data can be compromised through a separate vulnerability or weakness, and determine where encryption will be most effective. Ensure that data that should be private is not being inadvertently 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 157 158 204 31 37 383 384 385 386 387 388 477 609 65

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to encrypt data
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Cryptographic Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A9 · **ENTRY NAME** Insecure Communications · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 4 · **ENTRY NAME** Insufficient Transport Layer Protection
- **TAXONOMY NAME** The CERT Ora

## Notes

::TYPE:Relationship:NOTE:There is an overlapping relationship between insecure storage of sensitive information (CWE-922) and missing encryption of sensitive information (CWE-311). Encryption is often used to prevent an attacker from reading the sensitive data. However, encryption does not prevent the attacker from erasing or overwriting the data.::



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
