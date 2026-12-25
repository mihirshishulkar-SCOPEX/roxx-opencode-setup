---
name: cwe-375-returning-a-mutable-object-to-an-untrusted-caller
description: "CWE-375 — Returning a Mutable Object to an Untrusted Caller. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-375 — Returning a Mutable Object to an Untrusted Caller

**ID:** CWE-375  ·  **Category:** cwe  ·  **Tags:** cwe, base, returning, mutable, object, untrusted, caller

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The code sends non-cloned mutable data as a return value may result in that data being altered or deleted by the calling function.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Object-Oriented · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Integrity · **IMPACT** Modify Memory · **NOTE** The muitable data could be altered or deleted by the calling function. If this data was not previously cloned, the class will then be using modified data which may violate assumptions about its internal state.

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Declare returned data which should not be altered as constant or immutable.
- **PHASE** Implementation · **DESCRIPTION** Clone all mutable data before returning references to it. This is the preferred mitigation. This way, regardless of what changes are made to the data, a valid copy is retained for use by the class.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:668:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Mutable object returned
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** OBJ04-J · **ENTRY NAME** Provide mutable classes with copy functionality to safely allow passing instances to untrusted code
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** OBJ05-J · **ENTRY NAME** Defensively copy private mutable class members before returning their references
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** EXP34-PL · **ENTRY NAME** Do not modify $_ in list or sor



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
