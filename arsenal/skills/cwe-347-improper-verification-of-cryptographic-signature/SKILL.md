---
name: cwe-347-improper-verification-of-cryptographic-signature
description: "CWE-347 — Improper Verification of Cryptographic Signature. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-347 — Improper Verification of Cryptographic Signature

**ID:** CWE-347  ·  **Category:** cwe  ·  **Tags:** cwe, base, verification, cryptographic, signature

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not verify, or incorrectly verifies, the cryptographic signature for data.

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

- **SCOPE** Access Control · **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Modify Application Data · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** An attacker could gain access to sensitive data and possibly execute unauthorized code.

### Observed examples

- **REFERENCE** CVE-2002-1796 · **DESCRIPTION** Does not properly verify signatures for trusted entities. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1796
- **REFERENCE** CVE-2005-2181 · **DESCRIPTION** Insufficient verification allows spoofing. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2181
- **REFERENCE** CVE-2005-2182 · **DESCRIPTION** Insufficient verification allows spoofing. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2182
- **REFERENCE** CVE-2002-1706 · **DESCRIPTION** Accepts a configuration file without a Message Integrity Check (MIC) signature. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1706

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:345:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 463 475

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Improperly Verified Signature
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC06-J · **ENTRY NAME** Do not rely on the default automatic signature verification provided by URLClassLoader and java.util.jar
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 1.9
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-1 · **ENTRY NAME** Req SM-6
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req EDR 3.12
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID**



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
