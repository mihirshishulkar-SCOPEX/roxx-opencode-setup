---
name: cwe-109-struts-validator-turned-off
description: "CWE-109 — Struts: Validator Turned Off. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-109 — Struts: Validator Turned Off

**ID:** CWE-109  ·  **Category:** cwe  ·  **Tags:** cwe, variant, struts, validator, turned

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

Automatic filtering via a Struts bean has been turned off, which disables the Struts Validator and custom validation logic. This exposes the application to other weaknesses related to insufficient input validation.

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

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that an action form mapping enables validation. Set the validate field to true.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1173:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Struts: Validator Turned Off
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Other:NOTE:The Action Form mapping in the demonstrative example disables the form's validate() method. The Struts bean: write tag automatically encodes special HTML characters, replacing a < with &lt; and a > with &gt;. This action can be disabled by specifying filter=false as an attribute of the tag to disable specified JSP pages. However, being disabled makes these pages susceptible to cross-site scripting attacks. An attacker may be able to insert malicious scripts as user input to write to these JSP pages.::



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
