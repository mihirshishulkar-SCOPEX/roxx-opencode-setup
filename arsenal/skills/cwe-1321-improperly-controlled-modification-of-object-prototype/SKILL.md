---
name: cwe-1321-improperly-controlled-modification-of-object-prototype
description: "CWE-1321 — Improperly Controlled Modification of Object Prototype Attributes. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1321 — Improperly Controlled Modification of Object Prototype Attributes

**ID:** CWE-1321  ·  **Category:** cwe  ·  **Tags:** cwe, variant, improperly, controlled, modification, object, prototype, attributes

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product receives input from an upstream component that specifies attributes that are to be initialized or updated in an object, but it does not properly control modifications of attributes of the object prototype.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** JavaScript · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** This weakness is often found in code that assigns object attributes based on user input, or merges or clones objects recursively.

**Alternate terms**

- **TERM** Prototype Pollution

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **LIKELIHOOD** High · **NOTE** This weakness is usually exploited by using a special attribute of objects called proto, constructor, or prototype. Such attributes give access to the object prototype. An attacker can inject attributes that are used in other components by adding or modifying attributes of an object prototype. This creates attributes that exist on every object, or replace critical attributes with malicious ones. This can be problematic if the product depends on existence or non-existence of certain attributes, or uses pre-defined attributes of the object prototype (such as hasOwnProperty, toString, or valueOf).
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **LIKELIHOOD** High · **NOTE** An attacker can override existing attributes with ones that have incompatible type, which may lead to a crash.

### Observed examples

- **REFERENCE** CVE-2018-3721 · **DESCRIPTION** Prototype pollution by merging objects. · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-3721
- **REFERENCE** CVE-2019-10744 · **DESCRIPTION** Prototype pollution by setting default values to object attributes recursively. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-10744
- **REFERENCE** CVE-2019-11358 · **DESCRIPTION** Prototype pollution by merging objects recursively. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-11358
- **REFERENCE** CVE-2020-8203 · **DESCRIPTION** Prototype pollution by setting object attributes based on dot-separated path. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8203

## Remediation

- **PHASE** Implementation · **DESCRIPTION** By freezing the object prototype first (for example, Object.freeze(Object.prototype)), modification of the prototype becomes impossible. · **EFFECTIVENESS** High
- **PHASE** Architecture and Design · **DESCRIPTION** By blocking modifications of attributes that resolve to object prototype, such as proto or prototype, this weakness can be mitigated. · **EFFECTIVENESS** High
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** When handling untrusted objects, validating using a schema can be used. · **EFFECTIVENESS** Limited
- **PHASE** Implementation · **DESCRIPTION** By using an object without prototypes (via Object.create(null) ), adding object prototype attributes by accessing the prototype via the special attributes becomes impossible, mitigating this weakness. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** Map can be used instead of objects in most cases. If Map methods are used instead of object attributes, it is not possible to access the object prototype or modify it. · **EFFECTIVENESS** Moderate

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:915:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:913:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:471:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 1 180 77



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
