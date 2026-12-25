---
name: cwe-646-reliance-on-file-name-or-extension-of-externally-supplie
description: "CWE-646 — Reliance on File Name or Extension of Externally-Supplied File. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-646 — Reliance on File Name or Extension of Externally-Supplied File

**ID:** CWE-646  ·  **Category:** cwe  ·  **Tags:** cwe, base, reliance, file, name, extension, externally, supplied

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product allows a file to be uploaded, but it relies on the file name or extension of the file to determine the appropriate behaviors.

### Extended description

This could be used by attackers to cause the file to be misclassified and processed in a dangerous fashion, causing the wrong action to occur.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design Implementation Operation · **NOTE** An application might use the file name or extension of a user-supplied file to determine the proper course of action, such as selecting the correct process to which control should be passed, deciding what data should be made available, or what resources should be allocated.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** If an attacker can provide a file that is treated as executable, then code execution might be possible. For example, in a web application, an attacker could supply a file that ends in a .php.gif extension that appears to be a GIF image, but would be processed as PHP code by the server.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** An attacker may be able to read sensitive data, e.g., exposure of debug or system data (including application source code)
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** An attacker may be able to cause a denial of service.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** An attacker may be able to gain privileges.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Make decisions on the server side based on file content and not on file name or extension.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:434:VIEW ID:1000

**Related attack patterns (CAPEC):** 209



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
