---
name: cwe-602-client-side-enforcement-of-server-side-security
description: "CWE-602 — Client-Side Enforcement of Server-Side Security. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-602 — Client-Side Enforcement of Server-Side Security

**ID:** CWE-602  ·  **Category:** cwe  ·  **Tags:** cwe, class, client, side, enforcement, server, security

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product includes a server that relies on the client to implement a protection mechanism that is intended to protect the server.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Architecture and Design · **NOTE** Consider a product that consists of two or more processes or nodes that must interact closely, such as a client/server model. If the product uses protection schemes in the client in order to defend from attacks against the server, and the server does not use the same schemes, then an attacker could modify the client in a way that bypasses those schemes. This is a fundamental design flaw that is primary to many weaknesses.

## Detection methods

- **METHOD** Fuzzing · **DESCRIPTION** Use dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results.
- **METHOD** Manual Analysis · **DESCRIPTION** Use tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. These may be more effective than strictly automated techniques. This is especially the case with weaknesses that are related to design and business rules.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** An attacker may be able to easily bypass client-side validation by modifying the client, allowing malformed or unexpected input to pass into the application, potentially as trusted data. This may lead to unexpected states, behaviors and possibly a resulting crash.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** An attacker can modify the client-side behavior to bypass the protection mechanisms. For example, client-side checks for authentication can be easily bypassed, allowing clients to escalate their access levels and perform unintended actions.

### Observed examples

- **REFERENCE** CVE-2024-50653 · **DESCRIPTION** Chain: e-commerce product has a front-end restriction for coupon use (CWE-602), but the server does not restrict the number of requests for the same coupon (CWE-799) · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-50653
- **REFERENCE** CVE-2022-33139 · **DESCRIPTION** SCADA system only uses client-side authentication, allowing adversaries to impersonate other users. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-33139
- **REFERENCE** CVE-2006-6994 · **DESCRIPTION** Chain: ASP program allows upload of .asp files (CWE-434) by bypassing client-side checks (CWE-601. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-6994
- **REFERENCE** CVE-2007-0163 · **DESCRIPTION** steganography products embed password information in the carrier file, which can be extracted from a modified client. · **LINK** https://www.cve.org/CVERecord?id=CVE

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side. Attackers can bypass the client-side checks by modifying values after the checks have been performed, or by changing the client to remove the client-side checks entirely. Then, these modified values would be submitted to the server. Even though client-side checks provide minimal benefits with respect to server-side security, they are still useful. First, they can support intrusion detection. If the server receives input that should have been rejected by the client, then it may be an indication of an attack. Second, client-side error-checking can provide helpful feedback to the user about the expectations for valid input. Third, there may be a reduction in server-side processing time for accidental input errors, although this is typically a small savings.
- **PHASE** Architecture and Design · **DESCRIPTION** If some degree of trust is required between the two entities, then use integrity checking and strong authentication to ensure that the inputs are coming from a trusted source. Design the product so that this trust is managed in a centralized fashion, especially if there are complex or numerous communication channels, in order to reduce the risks that the implementer will mistakenly omit a check in a single code path.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:471:VIEW ID:1000 NATURE:PeerOf:CWE ID:290:VIEW ID:1000 NATURE:PeerOf:CWE ID:300:VIEW ID:1000

**Related attack patterns (CAPEC):** 162 202 207 208 21 31 383 384 385 386 387 388

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING FIT** CWE More Specific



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
