---
name: cwe-297-improper-validation-of-certificate-with-host-mismatch
description: "CWE-297 — Improper Validation of Certificate with Host Mismatch. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-297 — Improper Validation of Certificate with Host Mismatch

**ID:** CWE-297  ·  **Category:** cwe  ·  **Tags:** cwe, variant, validation, certificate, host, mismatch

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product communicates with a host that provides a certificate, but the product does not properly ensure that the certificate is actually associated with that host.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** When the product uses certificate pinning, the developer might not properly validate all relevant components of the certificate, such as verifying the hostname, before pinning the certificate. This can make it difficult or expensive to test after the pinning is complete.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** Set up an untrusted endpoint (e.g. a server) with which the product will connect. Create a test certificate that uses an invalid hostname but is signed by a trusted CA and provide this certificate from the untrusted endpoint. If the product performs any operations instead of disconnecting and reporting an error, then this indicates that the hostname is not being checked and the test certificate has been accepted.
- **METHOD** Black Box · **DESCRIPTION** When Certificate Pinning is being used in a mobile application, consider using a t

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** The data read from the system vouched for by the certificate may not be from the expected system.
- **SCOPE** Authentication · **SCOPE** Other · **IMPACT** Other · **NOTE** Trust afforded to the system in question - based on the malicious certificate - may allow for spoofing or redirection attacks.
- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Other · **NOTE** If the certificate's host-specific data is not properly checked - such as the Common Name (CN) in the Subject or the Subject Alternative Name (SAN) extension of an X.509 certificate - it may be possible for a redirection or spoofing attack to allow a malicious host with a valid certificate to provide data, impersonating a trusted host.

### Observed examples

- **REFERENCE** CVE-2012-5810 · **DESCRIPTION** Mobile banking application does not verify hostname, leading to financial loss. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-5810
- **REFERENCE** CVE-2012-5811 · **DESCRIPTION** Mobile application for printing documents does not verify hostname, allowing attackers to read sensitive documents. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-5811
- **REFERENCE** CVE-2012-5807 · **DESCRIPTION** Software for electronic checking does not verify hostname, leading to financial loss. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-5807
- **REFERENCE** CVE-2012-3446 · **DESCRIPTION** Cloud-support library written in Python uses incorrect regular expression when matching hostname. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-3446
- **REFERENCE** CVE-2009-2408 · **DESCRIPTION** Web browser does not correctly handle '0' charac

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** In order to ensure data integrity, the certificate must be valid, and it must pertain to the site that is being accessed.Fully check the hostname of the certificate and provide the user with adequate information about the nature of the problem and how to proceed.
- **PHASE** Implementation · **DESCRIPTION** If certificate pinning is being used, ensure that all relevant properties of the certificate are fully validated before the certificate is pinned, including the hostname.
- **PHASE** Implementation · **DESCRIPTION** Be careful of other weaknesses in the code that checks the hostname, since it is still possible to incorrectly check the hostname. For example, attackers could create a certificate with a name that begins with a trusted name followed by a NUL byte, which could cause some string-based comparisons to only examine the portion that contains the trusted name.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:923:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:295:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to validate host-specific certificate data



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
