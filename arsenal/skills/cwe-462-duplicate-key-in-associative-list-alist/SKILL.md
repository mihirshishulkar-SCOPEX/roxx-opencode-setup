---
name: cwe-462-duplicate-key-in-associative-list-alist
description: "CWE-462 — Duplicate Key in Associative List (Alist). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-462 — Duplicate Key in Associative List (Alist)

**ID:** CWE-462  ·  **Category:** cwe  ·  **Tags:** cwe, variant, duplicate, associative, list, alist

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Duplicate keys in associative lists can lead to non-unique keys being mistaken for an error.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C# · **LANGUAGE PREVALENCE** Undetermined

**Background**

- For some kinds of association lists, a duplicate key entry is a valid operation that replaces the original key in constant time.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Duplicate key entries could be inserted by mistake, introducing an ambiguity.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Quality Degradation · **IMPACT** Varies by Context · **NOTE** If an alist contains duplicate key entries, this introduces an ambiguity in which it cannot be predicted which key value will be selected.

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use a hash table instead of an alist.
- **PHASE** Implementation · **DESCRIPTION** Use an alist which checks the uniqueness of hash keys with each entry before inserting the entry.
- **PHASE** Implementation · **DESCRIPTION** Duplicate key entries in an association list are not recommended and should not be allowed.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:694:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Duplicate key in associative list (alist)
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ENV02-C · **ENTRY NAME** Beware of multiple environment variables with the same effective name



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
