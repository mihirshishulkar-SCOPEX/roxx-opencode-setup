---
name: cwe-624-executable-regular-expression-error
description: "CWE-624 — Executable Regular Expression Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-624 — Executable Regular Expression Error

**ID:** CWE-624  ·  **Category:** cwe  ·  **Tags:** cwe, base, executable, regular, expression, error

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a regular expression that either (1) contains an executable component with user-controlled inputs, or (2) allows a user to enable execution by inserting pattern modifiers.

### Extended description

Case (2) is possible in the PHP preg_replace() function, and possibly in other languages when a user-controlled input is inserted into a string that is later parsed as a regular expression.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands

### Observed examples

- **REFERENCE** CVE-2006-2059 · **DESCRIPTION** Executable regexp in PHP by inserting e modifier into first argument to preg_replace · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2059
- **REFERENCE** CVE-2005-3420 · **DESCRIPTION** Executable regexp in PHP by inserting e modifier into first argument to preg_replace · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3420
- **REFERENCE** CVE-2006-2878 · **DESCRIPTION** Complex curly syntax inserted into the replacement argument to PHP preg_replace(), which uses the /e modifier · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2878
- **REFERENCE** CVE-2006-2908 · **DESCRIPTION** Function allows remote attackers to execute arbitrary PHP code via the username field, which is used in a preg_replace function call with a /e (executable) modifier. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2908

## Remediation

- **PHASE** Implementation · **DESCRIPTION** The regular expression feature in some languages allows inputs to be quoted or escaped before insertion, such as Q and E in Perl.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:77:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:77:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:77:VIEW ID:1340:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Research Gap:NOTE:Under-studied. The existing PHP reports are limited to highly skilled researchers, but there are few examples for other languages. It is suspected that this is under-reported for all languages. Usability factors might make it more prevalent in PHP, but this theory has not been investigated.::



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
