---
name: cwe-486-comparison-of-classes-by-name
description: "CWE-486 — Comparison of Classes by Name. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-486 — Comparison of Classes by Name

**ID:** CWE-486  ·  **Category:** cwe  ·  **Tags:** cwe, variant, comparison, classes, name

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product compares classes by name.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** The product could use the wrong class. If the decision to trust the methods and data of an object is based on the name of a class, it is possible for malicious users to send objects of the same name as trusted classes and thereby gain the trust afforded to known classes and types.

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use class equivalency to determine type. Rather than use the class name to determine if an object is of a given type, use the getClass() method, and == operator.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1025:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Comparing Classes by Name
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Comparing classes by name
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** OBJ09-J · **ENTRY NAME** Compare classes and not class names
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP1 · **ENTRY NAME** Glitch in computation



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
