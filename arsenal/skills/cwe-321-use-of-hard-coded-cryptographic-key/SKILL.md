---
name: cwe-321-use-of-hard-coded-cryptographic-key
description: "CWE-321 — Use of Hard-coded Cryptographic Key. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-321 — Use of Hard-coded Cryptographic Key

**ID:** CWE-321  ·  **Category:** cwe  ·  **Tags:** cwe, variant, hard, coded, cryptographic

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a hard-coded, unchangeable cryptographic key.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Read Application Data · **NOTE** If hard-coded cryptographic keys are used, it is almost certain that malicious users will gain access through the account in question. The use of a hard-coded cryptographic key significantly increases the possibility that encrypted data may be recovered.

### Observed examples

- **REFERENCE** CVE-2022-29960 · **DESCRIPTION** Engineering Workstation uses hard-coded cryptographic keys that could allow for unauthorized filesystem access and privilege escalation · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29960
- **REFERENCE** CVE-2022-30271 · **DESCRIPTION** Remote Terminal Unit (RTU) uses a hard-coded SSH private key that is likely to be used in typical deployments. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30271
- **REFERENCE** CVE-2020-10884 · **DESCRIPTION** WiFi router service has a hard-coded encryption key, allowing root access · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-10884
- **REFERENCE** CVE-2014-2198 · **DESCRIPTION** Communications / collaboration product has a hardcoded SSH private key, allowing access to root account · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-2198

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Prevention schemes mirror that of hard-coded password storage.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:798:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:798:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:798:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Use of hard-coded cryptographic key
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Cryptographic Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A9 · **ENTRY NAME** Insecure Communications · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP33 · **ENTRY NAME** Hardcoded sensitive data
- **TAXONOMY

## Notes

::TYPE:Other:NOTE:The main difference between the use of hard-coded passwords and the use of hard-coded cryptographic keys is the false sense of security that the former conveys. Many people believe that simply hashing a hard-coded password before storage will protect the information from malicious users. However, many hashes are reversible (or at least vulnerable to brute force attacks) -- and further, many authentication protocols simply request the hash itself, making it no better than a password.::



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
