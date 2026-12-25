---
name: cwe-686-function-call-with-incorrect-argument-type
description: "CWE-686 — Function Call With Incorrect Argument Type. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-686 — Function Call With Incorrect Argument Type

**ID:** CWE-686  ·  **Category:** cwe  ·  **Tags:** cwe, variant, function, call, incorrect, argument, type

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product calls a function, procedure, or routine, but the caller specifies an argument that is the wrong data type, which may lead to resultant weaknesses.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This weakness is most likely to occur in loosely typed languages, or in strongly typed languages in which the types of variable arguments cannot be enforced at compilation time, or where there is implicit casting.

## Detection methods

- **METHOD** Other · **DESCRIPTION** Because this function call often produces incorrect behavior, it will usually be detected during testing or normal operation of the product. · **EFFECTIVENESS** Opportunistic

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Quality Degradation

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:628:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP37-C · **ENTRY NAME** Call functions with the correct number and type of arguments · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO47-C · **ENTRY NAME** Use valid format strings · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS34-C · **ENTRY NAME** Do not call putenv() with a pointer to an automatic variable as the argument
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** STR37-C · **ENTRY NAME** Arguments to character handling functions must be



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
