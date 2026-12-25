---
name: cwe-1289-improper-validation-of-unsafe-equivalence-in-input
description: "CWE-1289 — Improper Validation of Unsafe Equivalence in Input. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1289 — Improper Validation of Unsafe Equivalence in Input

**ID:** CWE-1289  ·  **Category:** cwe  ·  **Tags:** cwe, base, validation, unsafe, equivalence, input

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product receives an input value that is used as a resource identifier or other type of reference, but it does not validate or incorrectly validates that the input is equivalent to a potentially-unsafe value.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Often

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Bypass Protection Mechanism · **NOTE** Attackers can sometimes bypass input validation schemes by finding inputs that appear to be safe, but will be dangerous when processed at a lower layer or by a downstream component. For example, a simple XSS protection mechanism might try to validate that an input has no <script> tags using case-sensitive matching (CWE-178), but since HTML is case-insensitive when processed by web browsers, an attacker could inject <ScrIpT> and trigger XSS (CWE-79).

### Observed examples

- **REFERENCE** CVE-2021-39155 · **DESCRIPTION** Chain: A microservice integration and management platform compares the hostname in the HTTP Host header in a case-sensitive way (CWE-178, CWE-1289), allowing bypass of the authorization policy (CWE-863) using a hostname with mixed case or other variations. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-39155
- **REFERENCE** CVE-2020-11053 · **DESCRIPTION** Chain: Go-based Oauth2 reverse proxy can send the authenticated user to another site at the end of the authentication flow. A redirect URL with HTML-encoded whitespace characters can bypass the validation (CWE-1289) to redirect to a malicious site (CWE-601) · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-11053
- **REFERENCE** CVE-2005-0269 · **DESCRIPTION** File extension check in forum software only verifies extensions that contain all lowercase letters, which allows remote a

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright. · **EFFECTIVENESS** High

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:20:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:41:VIEW ID:1000 NATURE:PeerOf:CWE ID:178:VIEW ID:1000:ORDINAL:Primary

## Notes

::TYPE:Maintenance:NOTE:This entry is still under development and will continue to see updates and content improvements.::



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
