---
name: cwe-386-symbolic-name-not-mapping-to-correct-object
description: "CWE-386 — Symbolic Name not Mapping to Correct Object. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-386 — Symbolic Name not Mapping to Correct Object

**ID:** CWE-386  ·  **Category:** cwe  ·  **Tags:** cwe, base, symbolic, name, mapping, correct, object

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A constant symbolic reference to an object is used, even though the reference can resolve to a different object over time.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** The attacker can gain access to otherwise unauthorized resources.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** Modify Application Data · **IMPACT** Modify Files or Directories · **IMPACT** Read Application Data · **IMPACT** Read Files or Directories · **IMPACT** Other · **NOTE** Race conditions such as this kind may be employed to gain read or write access to resources not normally readable or writable by the user in question.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Modify Application Data · **IMPACT** Other · **NOTE** The resource in question, or other resources (through the corrupted one) may be changed in undesirable ways by a malicious user.
- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** If a file or other resource is written in this method, as opposed to a valid way, logging of the activity may not occur.
- **SCOPE** Non-Repudiation · **SCOPE** Integrity · **IMPACT** Modify Files or Directories · **NOTE** In some cases it may be possible to delete files that a malicious user might not otherwise have access to -- such as log

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:706:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:367:VIEW ID:1000 NATURE:PeerOf:CWE ID:610:VIEW ID:1000 NATURE:PeerOf:CWE ID:486:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Symbolic name not mapping to correct object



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
