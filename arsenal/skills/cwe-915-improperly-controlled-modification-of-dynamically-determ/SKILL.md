---
name: cwe-915-improperly-controlled-modification-of-dynamically-determ
description: "CWE-915 — Improperly Controlled Modification of Dynamically-Determined Object Attributes. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-915 — Improperly Controlled Modification of Dynamically-Determined Object Attributes

**ID:** CWE-915  ·  **Category:** cwe  ·  **Tags:** cwe, base, improperly, controlled, modification, dynamically, determined, object

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product receives input from an upstream component that specifies multiple attributes, properties, or fields that are to be initialized or updated in an object, but it does not properly control which attributes can be modified.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Ruby · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** ASP.NET · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** If an object contains attributes that were only intended for internal use, then their unexpected modification could lead to a vulnerability.

**Alternate terms**

- **TERM** Mass Assignment · **DESCRIPTION** Mass assignment is the name of a feature in Ruby on Rails that allows simultaneous modification of multiple object attributes.
- **TERM** AutoBinding · **DESCRIPTION** The Autobinding term is used in frameworks such as Spring MVC and ASP.NET MVC.
- **TERM** PHP Object Injection · **DESCRIPTION** Some PHP application researchers use this term for attacking unsafe use of the unserialize() function, but it is also used for CWE-502.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** An attacker could modify sensitive data or program variables.
- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands
- **SCOPE** Other · **SCOPE** Integrity · **IMPACT** Varies by Context · **IMPACT** Alter Execution Logic

### Observed examples

- **REFERENCE** CVE-2024-3283 · **DESCRIPTION** Application for using LLMs allows modification of a sensitive variable using mass assignment. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-3283
- **REFERENCE** CVE-2012-2054 · **DESCRIPTION** Mass assignment allows modification of arbitrary attributes using modified URL. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-2054
- **REFERENCE** CVE-2012-2055 · **DESCRIPTION** Source version control product allows modification of trusted key using mass assignment. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-2055
- **REFERENCE** CVE-2008-7310 · **DESCRIPTION** Attackers can bypass payment step in e-commerce product. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-7310
- **REFERENCE** CVE-2013-1465 · **DESCRIPTION** Use of PHP unserialize function on untrusted input allows attacker to modify application configuration. · **

## Remediation

- **PHASE** Implementation · **DESCRIPTION** If available, use features of the language or framework that allow specification of allowlists of attributes or fields that are allowed to be modified. If possible, prefer allowlists over denylists. For applications written with Ruby on Rails, use the attr_accessible (allowlist) or attr_protected (denylist) macros in each class that may be used in mass assignment.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** If available, use the signing/sealing features of the programming language to assure that deserialized data has not been tainted. For example, a hash-based message authentication code (HMAC) could be used to ensure that data has not been modified.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** For any externally-influenced input, check the input against an allowlist of internal object attributes or fields that are allowed to be modified.
- **PHASE** Implementation Architecture and Design · **STRATEGY** Refactoring · **DESCRIPTION** Refactor the code so that object attributes or fields do not need to be dynamically identified, and only expose getter/setter functionality for the intended attributes.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:913:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:502:VIEW ID:1000

## Notes

::TYPE:Maintenance:NOTE:The relationships between CWE-502 and CWE-915 need further exploration. CWE-915 is more narrowly scoped to object modification, and is not necessarily used for deserialization.::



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
