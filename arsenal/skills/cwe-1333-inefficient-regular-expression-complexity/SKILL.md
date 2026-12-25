---
name: cwe-1333-inefficient-regular-expression-complexity
description: "CWE-1333 — Inefficient Regular Expression Complexity. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1333 — Inefficient Regular Expression Complexity

**ID:** CWE-1333  ·  **Category:** cwe  ·  **Tags:** cwe, base, inefficient, regular, expression, complexity

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a regular expression with a worst-case computational complexity that is inefficient and possibly exponential.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Some regular expression engines have a feature called backtracking. If the token cannot match, the engine backtracks to a position that may result in a different token that can match.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** A RegEx can be easy to create and read using unbounded matching characters, but the programmer might not consider the risk of excessive backtracking.
- **PHASE** Implementation · **NOTE** Backtracking becomes a weakness if all of these conditions are met: The number of possible backtracking attempts is exponential relative to the length of the input. The input can fail to match the regular expression. The input can be long enough.

**Alternate terms**

- **TERM** ReDoS · **DESCRIPTION** ReDoS is an abbreviation of Regular expression Denial of Service.
- **TERM** Regular Expression Denial of Service · **DESCRIPTION** While this term is attack-focused, this is commonly used to describe the weakness.
- **TERM** Catastrophic backtracking · **DESCRIPTION** This term is used to describe the behavior of the regular expression as a negative technical impact.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **LIKELIHOOD** High · **NOTE** Attackers can create crafted inputs that intentionally cause the regular expression to use excessive backtracking in a way that causes the CPU consumption to spike.

### Observed examples

- **REFERENCE** CVE-2020-5243 · **DESCRIPTION** server allows ReDOS with crafted User-Agent strings, due to overlapping capture groups that cause excessive backtracking. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-5243
- **REFERENCE** CVE-2021-21317 · **DESCRIPTION** npm package for user-agent parser prone to ReDoS due to overlapping capture groups · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-21317
- **REFERENCE** CVE-2019-16215 · **DESCRIPTION** Markdown parser uses inefficient regex when processing a message, allowing users to cause CPU consumption and delay preventing processing of other messages. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-16215
- **REFERENCE** CVE-2019-6785 · **DESCRIPTION** Long string in a version control product allows DoS due to an inefficient regex. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-6785
- **REFERENCE** CVE-2019-1204

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use regular expressions that do not support backtracking, e.g. by removing nested quantifiers. · **EFFECTIVENESS** High
- **PHASE** System Configuration · **DESCRIPTION** Set backtracking limits in the configuration of the regular expression implementation, such as PHP's pcre.backtrack_limit. Also consider limits on execution time for the process. · **EFFECTIVENESS** Moderate
- **PHASE** Implementation · **DESCRIPTION** Do not use regular expressions with untrusted input. If regular expressions must be used, avoid using backtracking in the expression. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** Limit the length of the input that the regular expression will process. · **EFFECTIVENESS** Moderate

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:407:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:407:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 492

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Regular Expressions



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
