---
name: cwe-625-permissive-regular-expression
description: "CWE-625 — Permissive Regular Expression. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-625 — Permissive Regular Expression

**ID:** CWE-625  ·  **Category:** cwe  ·  **Tags:** cwe, base, permissive, regular, expression

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a regular expression that does not sufficiently restrict the set of allowed values.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This problem is frequently found when the regular expression is used in input validation or security features such as authentication.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** The regexp could accept substrings that match the pattern, which produces a partial comparison to the target. In some cases, this can allow dangerous substrings to bypass the intended protection.

### Observed examples

- **REFERENCE** CVE-2021-22204 · **DESCRIPTION** Chain: regex in EXIF processor code does not correctly determine where a string ends (CWE-625), enabling eval injection (CWE-95), as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-22204
- **REFERENCE** CVE-2006-1895 · **DESCRIPTION** .* regexp leads to static code injection · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-1895
- **REFERENCE** CVE-2002-2175 · **DESCRIPTION** insertion of username into regexp results in partial comparison, causing wrong database entry to be updated when one username is a substring of another. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2175
- **REFERENCE** CVE-2006-4527 · **DESCRIPTION** regexp intended to verify that all characters are legal, only checks that at least one is legal, enabling file inclusion. · **LINK** https://www.cve.org/CVERecord?id=CVE

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When applicable, ensure that the regular expression marks beginning and ending string patterns, such as /^string$/ for Perl.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:185:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:187:VIEW ID:1000 NATURE:PeerOf:CWE ID:184:VIEW ID:1000 NATURE:PeerOf:CWE ID:183:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** IDS08-J · **ENTRY NAME** Sanitize untrusted data passed to a regex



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
