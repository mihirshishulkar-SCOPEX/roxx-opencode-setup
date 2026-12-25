---
name: cwe-647-use-of-non-canonical-url-paths-for-authorization-decisio
description: "CWE-647 — Use of Non-Canonical URL Paths for Authorization Decisions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-647 — Use of Non-Canonical URL Paths for Authorization Decisions

**ID:** CWE-647  ·  **Category:** cwe  ·  **Tags:** cwe, variant, canonical, paths, authorization, decisions

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product defines policy namespaces and makes authorization decisions based on the assumption that a URL is canonical.

### Extended description

If an application defines policy namespaces and makes authorization decisions based on the URL, but it does not require or convert to a canonical URL before making the authorization decision, then it opens the application to attack. For example, if the application only wants to allow access to http://www.example.com/mypage, then the attacker might be able to bypass this restriction using equivalent URLs such as: http://WWW.EXAMPLE.COM/mypage http://www.example.com/%6Dypage (alternate encoding) http://192.168.1.1/mypage (IP address) http://www.example.com/mypage/ (trailing /) http://www.example.com:80/mypage

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** This can allow a non-canonical URL to bypass the authorization. An attacker may be able to bypass the authorization mechanism to gain access to the otherwise-protected URL.
- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **NOTE** If a non-canonical URL is used, the server may choose to return the contents of the file, instead of pre-processing the file (e.g. as a program).

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Make access control policy based on path information in canonical form, with all alternate encodings rejected (which can be accomplished by a default deny rule). Consider very restrictive regular expressions to validate that the path is in the expected form. Reject all alternate path encodings that are not in the expected canonical form.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:863:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:180:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** IDS02-J · **ENTRY NAME** Canonicalize path names before validating them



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
