---
name: cwe-315-cleartext-storage-of-sensitive-information-in-a-cookie
description: "CWE-315 — Cleartext Storage of Sensitive Information in a Cookie. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-315 — Cleartext Storage of Sensitive Information in a Cookie

**ID:** CWE-315  ·  **Category:** cwe  ·  **Tags:** cwe, variant, cleartext, storage, sensitive, information, cookie

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product stores sensitive information in cleartext in a cookie.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Attackers can use widely-available tools to view the cookie and read the sensitive information. Even if the information is encoded in a way that is not human-readable, certain techniques could determine which encoding is being used, then decode the information.

### Observed examples

- **REFERENCE** CVE-2002-1800 · **DESCRIPTION** Admin password in cleartext in a cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1800
- **REFERENCE** CVE-2001-1537 · **DESCRIPTION** Default configuration has cleartext usernames/passwords in cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1537
- **REFERENCE** CVE-2001-1536 · **DESCRIPTION** Usernames/passwords in cleartext in cookies. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1536
- **REFERENCE** CVE-2005-2160 · **DESCRIPTION** Authentication information stored in cleartext in a cookie. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2160

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:312:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 31 37 39 74

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Plaintext Storage in Cookie
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data

## Notes

::TYPE:Terminology:NOTE:Different people use cleartext and plaintext to mean the same thing: the lack of encryption. However, within cryptography, these have more precise meanings. Plaintext is the information just before it is fed into a cryptographic algorithm, including already-encrypted text. Cleartext is any information that is unencrypted, although it might be in an encoded form that is not easily human-readable (such as base64 encoding).::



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
