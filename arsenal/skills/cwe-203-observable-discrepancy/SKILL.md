---
name: cwe-203-observable-discrepancy
description: "CWE-203 — Observable Discrepancy. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-203 — Observable Discrepancy

**ID:** CWE-203  ·  **Category:** cwe  ·  **Tags:** cwe, base, observable, discrepancy

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product behaves differently or sends different responses under different circumstances in a way that is observable to an unauthorized actor.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Discrepancies may be observable based on timing, control flow, communications (such as replies or requests), or general behavior.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Alternate terms**

- **TERM** Side Channel Attack · **DESCRIPTION** Observable Discrepancies are at the root of side channel attacks.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker can gain access to sensitive information about the system, including authentication information that may allow an attacker to gain access to the system. Other security-relevant information about the operation or internal state of the product may be revealed to an unauthorized actor, such as whether a particular operation was successful or not.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** In some cases, discrepancies can be used by attackers to form a side channel. When cryptographic primitives are vulnerable to side-channel attacks, this could be used to reveal unencrypted plaintext in the worst case.

### Observed examples

- **REFERENCE** CVE-2020-8695 · **DESCRIPTION** Observable discrepancy in the RAPL interface for some Intel processors allows information disclosure. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8695
- **REFERENCE** CVE-2019-14353 · **DESCRIPTION** Crypto hardware wallet's power consumption relates to total number of pixels illuminated, creating a side channel in the USB connection that allows attackers to determine secrets displayed such as PIN numbers and passwords · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-14353
- **REFERENCE** CVE-2019-10071 · **DESCRIPTION** Java-oriented framework compares HMAC signatures using String.equals() instead of a constant-time algorithm, causing timing discrepancies · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-10071
- **REFERENCE** CVE-2002-2094 · **DESCRIPTION** This, and others, use .. attacks and monitor error responses, so th

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.
- **PHASE** Implementation · **DESCRIPTION** Ensure that error messages only contain minimal details that are useful to the intended audience and no one else. The messages need to strike the balance between being too cryptic (which can confuse users) or being too detailed (which may reveal more than intended). The messages should not reveal the methods that were used to determine the error. Attackers can use detailed information to refine or optimize their original attack, thereby increasing their chances of success. If errors must be captured in some detail, record them in log messages, but consider what could occur if the log messages can be viewed by attackers. Highly sensitive information such as passwords should never be saved to log files. Avoid inconsistent messaging that might accidentally tip off an attacker about in

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:200:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:200:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 189

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Discrepancy Information Leaks
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A6 · **ENTRY NAME** Information Leakage and Improper Error Handling · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A7 · **ENTRY NAME** Improper Error Handling · **MAPPING FIT** CWE More Specific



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
