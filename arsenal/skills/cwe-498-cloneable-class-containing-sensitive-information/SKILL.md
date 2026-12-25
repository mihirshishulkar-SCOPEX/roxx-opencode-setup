---
name: cwe-498-cloneable-class-containing-sensitive-information
description: "CWE-498 — Cloneable Class Containing Sensitive Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-498 — Cloneable Class Containing Sensitive Information

**ID:** CWE-498  ·  **Category:** cwe  ·  **Tags:** cwe, variant, cloneable, class, containing, sensitive, information

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The code contains a class with sensitive data, but the class is cloneable. The data can then be accessed by cloning the class.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Object-Oriented · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Confidentiality · **IMPACT** Bypass Protection Mechanism · **IMPACT** Read Application Data · **NOTE** A class that does not explicitly deny cloning can be cloned by any other class without running the constructor. Cloneable classes are effectively open classes, since data cannot be hidden in the. This is also dangerous since the constructor may perform security-related checks. By allowing the object to be cloned, those checks may be bypassed.

## Remediation

- **PHASE** Implementation · **DESCRIPTION** If you do make your classes clonable, ensure that your clone method is final and throw super.clone().

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:668:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:200:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Information leak through class cloning
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** OBJ07-J · **ENTRY NAME** Sensitive classes must not let themselves be copied
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data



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
