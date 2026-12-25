---
name: cwe-1204-generation-of-weak-initialization-vector-iv
description: "CWE-1204 — Generation of Weak Initialization Vector (IV). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1204 — Generation of Weak Initialization Vector (IV)

**ID:** CWE-1204  ·  **Category:** cwe  ·  **Tags:** cwe, base, generation, weak, initialization, vector

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a cryptographic primitive that uses an Initialization Vector (IV), but the product does not generate IVs that are sufficiently unpredictable or unique according to the expected cryptographic requirements for that primitive.

### Extended description

By design, some cryptographic primitives (such as block ciphers) require that IVs must have certain properties for the uniqueness and/or unpredictability of an IV. Primitives may vary in how important these properties are.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- By design, some cryptographic primitives (such as block ciphers) require that IVs must have certain properties for the uniqueness and/or unpredictability of an IV. Primitives may vary in how important these properties are. If these properties are not maintained, e.g. by a bug in the code, then the cryptography may be weakened or broken by attacking the IVs themselves.

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Cryptography

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** If the IV is not properly initialized, the cryptography may be weakened or broken by attacking the IVs themselves. Data that is encrypted can be compromised, and information about the data can be leaked. See [REF-1179].

### Observed examples

- **REFERENCE** CVE-2020-1472 · **DESCRIPTION** ZeroLogon vulnerability - use of a static IV of all zeroes in AES-CFB8 mode · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-1472
- **REFERENCE** CVE-2011-3389 · **DESCRIPTION** BEAST attack in SSL 3.0 / TLS 1.0. In CBC mode, chained initialization vectors are non-random, allowing decryption of HTTPS traffic using a chosen plaintext attack. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-3389
- **REFERENCE** CVE-2001-0161 · **DESCRIPTION** wireless router does not use 6 of the 24 bits for WEP encryption, making it easier for attackers to decrypt traffic · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0161
- **REFERENCE** CVE-2001-0160 · **DESCRIPTION** WEP card generates predictable IV values, making it easier for attackers to decrypt traffic · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0160
- **REFERENCE** CVE-2017-32

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Different cipher modes have different requirements for their IVs. When choosing and implementing a mode, it is important to understand those requirements in order to keep security guarantees intact. Generally, it is safest to generate a random IV, since it will be both unpredictable and have a very low chance of being non-unique. IVs do not have to be kept secret, so if generating duplicate IVs is a concern, a list of already-used IVs can be kept and checked against. NIST offers recommendations on generation of IVs for modes of which they have approved. These include options for when random IVs are not practical. For CBC, CFB, and OFB, see [REF-1175]; for GCM, see [REF-1178].

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:330:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 20 97

## Notes

::TYPE:Maintenance:NOTE:As of CWE 4.5, terminology related to randomness, entropy, and predictability can vary widely. Within the developer and other communities, randomness is used heavily. However, within cryptography, entropy is distinct, typically implied as a measurement. There are no commonly-used definitions, even within standards documents and cryptography papers. Future versions of CWE will attempt to define these terms and, if necessary, distinguish between them in ways that are appropriate for different communities but do not reduce the usability of CWE for mapping, understanding, or other scenarios.::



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
