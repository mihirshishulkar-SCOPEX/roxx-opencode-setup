---
name: cwe-674-uncontrolled-recursion
description: "CWE-674 — Uncontrolled Recursion. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-674 — Uncontrolled Recursion

**ID:** CWE-674  ·  **Category:** cwe  ·  **Tags:** cwe, class, uncontrolled, recursion

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly control the amount of recursion that takes place, consuming excessive resources, such as allocated memory or the program stack.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** The uncontrolled recursion is often due to an improper or missing conditional

**Affected resources**

- CPU

**Alternate terms**

- **TERM** Stack Exhaustion

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **NOTE** Resources including CPU, memory, and stack memory could be rapidly consumed or exhausted, eventually leading to an exit or crash.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** In some cases, an application's interpreter might kill a process or thread that appears to be consuming too many resources, such as with PHP's memory_limit setting. When the interpreter kills the process/thread, it might report an error containing detailed information such as the application's installation path.

### Observed examples

- **REFERENCE** CVE-2007-1285 · **DESCRIPTION** Deeply nested arrays trigger stack exhaustion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-1285
- **REFERENCE** CVE-2007-3409 · **DESCRIPTION** Self-referencing pointers create infinite loop and resultant stack exhaustion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-3409
- **REFERENCE** CVE-2016-10707 · **DESCRIPTION** Javascript application accidentally changes input in a way that prevents a recursive call from detecting an exit condition. · **LINK** https://www.cve.org/CVERecord?id=CVE-2016-10707
- **REFERENCE** CVE-2016-3627 · **DESCRIPTION** An attempt to recover a corrupted XML file infinite recursion protection counter was not always incremented missing the exit condition. · **LINK** https://www.cve.org/CVERecord?id=CVE-2016-3627
- **REFERENCE** CVE-2019-15118 · **DESCRIPTION** USB-audio driver's descriptor code pars

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure that an end condition will be reached under all logic conditions. The end condition may include checking against the depth of recursion and exiting with an error if the recursion goes too deep. The complexity of the end condition contributes to the effectiveness of this action. · **EFFECTIVENESS** Moderate
- **PHASE** Implementation · **DESCRIPTION** Increase the stack size. · **EFFECTIVENESS** Limited

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:834:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 230 231

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP13 · **ENTRY NAME** Unrestricted Consumption
- **TAXONOMY NAME** OMG ASCRM · **ENTRY ID** ASCRM-CWE-674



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
