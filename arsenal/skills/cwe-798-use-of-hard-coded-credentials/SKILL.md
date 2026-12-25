---
name: cwe-798-use-of-hard-coded-credentials
description: "CWE-798 — Use of Hard-coded Credentials. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-798 — Use of Hard-coded Credentials

**ID:** CWE-798  ·  **Category:** cwe  ·  **Tags:** cwe, base, hard, coded, credentials

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product contains hard-coded credentials, such as a password or cryptographic key.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** Credential storage in configuration files is findable using black box methods, but the use of hard-coded credentials for an incoming authentication routine typically involves an account that is not visible outside of the code. · **EFFECTIVENESS** Moderate
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated white box techniques have been published for detecting hard-coded credentials for incoming authentication, but there is some expert disagreement regarding their effectiveness and applicability to a broad range of methods.
- **METHOD** Manual Static Analysis · **DESCRIPTION** This weakness may be detectable using manual code analysis. Unless authentication is decentralized and applied throughout the product, there can be sufficient time for the analyst to find incoming authentication routines and examine the program logic looking for usage of hard-coded credentials. Configuration files could also be analyzed.
- **METHOD** Manual Dynamic Analysis · **DESCRIPTION** For hard-coded credentials in incoming authentication: use monitoring tools that examine the product's process as it interacts with the operating system and the netw

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** If hard-coded passwords are used, it is almost certain that malicious users will gain access to the account in question. Any user of the product that hard-codes passwords may be able to extract the password. Client-side systems with hard-coded passwords pose even more of a threat, since the extraction of a password from a binary is usually very simple.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Read Application Data · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Other · **NOTE** This weakness can lead to the exposure of resources or functionality to unintended actors, possibly providing attackers with sensitive information or even execute arbitrary code. If the password is ever discovered or published (a common occurrence on the Internet), then anybody with knowledge of this password can access the product. Finally, since all installations of the product will have the same password, even across different organizations, this enables massive attacks such

### Observed examples

- **REFERENCE** CVE-2022-40263 · **DESCRIPTION** Software for biological cell analysis has hard-coded credentials, leading to leak of Protected Health Information (PHI) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-40263
- **REFERENCE** CVE-2022-29953 · **DESCRIPTION** Condition Monitor firmware has a maintenance interface with hard-coded credentials · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29953
- **REFERENCE** CVE-2022-29960 · **DESCRIPTION** Engineering Workstation uses hard-coded cryptographic keys that could allow for unauthorized filesystem access and privilege escalation · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29960
- **REFERENCE** CVE-2022-29964 · **DESCRIPTION** Distributed Control System (DCS) has hard-coded passwords for local shell access · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29964
- **REFERENCE** CVE-2022-30997 · **DESCRIPTION**

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** For outbound authentication: store passwords, keys, and other credentials outside of the code in a strongly-protected, encrypted configuration file or database that is protected from access by all outsiders, including other local users on the same system. Properly protect the key (CWE-320). If you cannot use encryption to protect the file, then make sure that the permissions are as restrictive as possible [REF-7]. In Windows environments, the Encrypted File System (EFS) may provide some protection.
- **PHASE** Architecture and Design · **DESCRIPTION** For inbound authentication: Rather than hard-code a default username and password, key, or other authentication credentials for first time logins, utilize a first login mode that requires the user to enter a unique strong password or key.
- **PHASE** Architecture and Design · **DESCRIPTION** If the product must contain hard-coded credentials or they cannot be removed, perform access control checks and limit which entities can access the feature that requires the hard-coded credentials. For example, a feature might only be enabled through the system console instead of through a network connection.
- **PHASE** Architecture and Design · **DESCRIPTION** For inbound authentication using passwords: apply strong one-way hashes to passwords and store those hashes in a configuration file or database with appropriate access control. That way, theft of the file/database still requires t

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1391:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:287:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:344:VIEW ID:1000 NATURE:ChildOf:CWE ID:671:VIEW ID:1000 NATURE:PeerOf:CWE ID:257:VIEW ID:1000

**Related attack patterns (CAPEC):** 191 70

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** MSC03-J · **ENTRY NAME** Never hard code sensitive information
- **TAXONOMY NAME** OMG ASCSM · **ENTRY ID** ASCSM-CWE-798
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 1.5
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 1.5
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0041 · **ENTRY NAME** Externalize Configuration and Secrets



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
