---
name: cwe-296-improper-following-of-a-certificate-s-chain-of-trust
description: "CWE-296 — Improper Following of a Certificate's Chain of Trust. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-296 — Improper Following of a Certificate's Chain of Trust

**ID:** CWE-296  ·  **Category:** cwe  ·  **Tags:** cwe, base, following, certificate, chain, trust

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not follow, or incorrectly follows, the chain of trust for a certificate back to a trusted root certificate.

### Extended description

There are several ways in which the chain of trust might be broken, including but not limited to: Any certificate in the chain is self-signed, unless it is the root. Not every intermediate certificate is checked, starting from the original certificate all the way up to the root certificate. An intermediate, CA-signed certificate does not have the expected Basic Constraints or other important extensions. The root certificate has been compromised or authorized to the wrong party.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- The trust gained from a certificate is derived from a chain of trust -- with a reputable trusted entity at the end of that list. The end user must trust that reputable source, and this reputable source must vouch for the resource in question through the medium of the certificate. In some cases, this trust traverses several entities who vouch for one another. The entity trusted by the end user is at one end of this trust chain, while the certificate-wielding resource is at the other end of the chain. If the product receives a certificate at the end of one of these trust chains and then proceeds to check only the first link in the chain, no real trust has been derived, since the entire chain must be traversed back to a trusted source to verify the certificate.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** When the product uses certificate pinning, the developer might not properly validate all relevant components of the certificate before pinning the certificate. This can make it difficult or expensive to test after the pinning is complete.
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

- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** Exploitation of this flaw can lead to the trust of data that may have originated with a spoofed source.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Data, requests, or actions taken by the attacking entity can be carried out as a spoofed benign entity.

### Observed examples

- **REFERENCE** CVE-2016-2402 · **DESCRIPTION** Server allows bypass of certificate pinning by sending a chain of trust that includes a trusted CA that is not pinned. · **LINK** https://www.cve.org/CVERecord?id=CVE-2016-2402
- **REFERENCE** CVE-2008-4989 · **DESCRIPTION** Verification function trusts certificate chains in which the last certificate is self-signed. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-4989
- **REFERENCE** CVE-2012-5821 · **DESCRIPTION** Chain: Web browser uses a TLS-related function incorrectly, preventing it from verifying that a server's certificate is signed by a trusted certification authority (CA). · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-5821
- **REFERENCE** CVE-2009-3046 · **DESCRIPTION** Web browser does not check if any intermediate certificates are revoked. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3046
- **REFERENCE** CVE-

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that proper certificate checking is included in the system design.
- **PHASE** Implementation · **DESCRIPTION** Understand, and properly implement all checks necessary to ensure the integrity of certificate trust integrity.
- **PHASE** Implementation · **DESCRIPTION** If certificate pinning is being used, ensure that all relevant properties of the certificate are fully validated before the certificate is pinned, including the full chain of trust.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:295:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:573:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to follow chain of trust in certificate validation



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
