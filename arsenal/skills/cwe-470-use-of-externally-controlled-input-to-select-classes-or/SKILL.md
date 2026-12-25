---
name: cwe-470-use-of-externally-controlled-input-to-select-classes-or
description: "CWE-470 — Use of Externally-Controlled Input to Select Classes or Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-470 — Use of Externally-Controlled Input to Select Classes or Code

**ID:** CWE-470  ·  **Category:** cwe  ·  **Tags:** cwe, base, externally, controlled, input, select, classes, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses external input with reflection to select which classes or code to use, but it does not sufficiently prevent the input from selecting improper classes or code.

### Extended description

An attacker could supply values to select unexpected classes or methods. If this occurs, then the attacker could create control flow paths that were not intended by the developer. These paths could bypass authentication or access control checks, or otherwise cause the product to behave in an unexpected manner. This situation becomes a doomsday scenario if the attacker can upload files into a location that appears on the product's classpath (CWE-427) or add new entries to the product's classpath (CWE-426). Under either of these conditions, the attacker can use reflection to introduce new, malicious behavior into the product.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Sometimes

**Modes of introduction**

- **PHASE** Architecture and Design Implementation · **NOTE** The product uses external inputs to determine which class to instantiate or which method to invoke.

**Alternate terms**

- **TERM** Reflection Injection
- **TERM** Unsafe Reflection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Alter Execution Logic · **NOTE** The attacker might be able to execute code that is not directly accessible to the attacker. Alternately, the attacker could call unexpected code in the wrong place or the wrong time, possibly modifying critical system state.
- **SCOPE** Availability · **SCOPE** Other · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Other · **NOTE** The attacker might be able to use reflection to call the wrong code, possibly with unexpected arguments that violate the API (CWE-227). This could cause the product to exit or hang.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** By causing the wrong code to be invoked, the attacker might be able to trigger a runtime error that leaks sensitive information in the error message, such as CWE-536.

### Observed examples

- **REFERENCE** CVE-2018-1000613 · **DESCRIPTION** Cryptography API uses unsafe reflection when deserializing a private key · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-1000613
- **REFERENCE** CVE-2004-2331 · **DESCRIPTION** Database system allows attackers to bypass sandbox restrictions by using the Reflection API. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2331

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Refactor your code to avoid using reflection.
- **PHASE** Architecture and Design · **DESCRIPTION** Do not use user-controlled inputs to select and load classes or code.
- **PHASE** Implementation · **DESCRIPTION** Apply strict input validation by using allowlists or indirect selection to ensure that the user is only selecting allowable classes or code.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:913:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:913:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:610:VIEW ID:1000 NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary

**Related attack patterns (CAPEC):** 138

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Unsafe Reflection
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC06-J · **ENTRY NAME** Do not use reflection to increase accessibility of classes, methods, or fields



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
