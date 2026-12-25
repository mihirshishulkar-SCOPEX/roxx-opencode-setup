---
name: cwe-193-off-by-one-error
description: "CWE-193 — Off-by-one Error. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-193 — Off-by-one Error

**ID:** CWE-193  ·  **Category:** cwe  ·  **Tags:** cwe, base, error

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

A product calculates or uses an incorrect maximum or minimum value that is 1 more, or 1 less, than the correct value.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** off-by-five · **DESCRIPTION** An off-by-five error was reported for sudo in 2002 (CVE-2002-0184), but that is more like a length calculation error.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Instability · **NOTE** This weakness will generally lead to undefined behavior and therefore crashes. In the case of overflows involving loop index variables, the likelihood of infinite loops is also high.
- **SCOPE** Integrity · **IMPACT** Modify Memory · **NOTE** If the value in question is important to data (as opposed to flow), simple data corruption has occurred. Also, if the wrap around results in other conditions such as buffer overflows, further memory corruption may occur.
- **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Bypass Protection Mechanism · **NOTE** This weakness can sometimes trigger buffer overflows which can be used to execute arbitrary code. This is usually outside the scope of a program's implicit security policy.

### Observed examples

- **REFERENCE** CVE-2003-0252 · **DESCRIPTION** Off-by-one error allows remote attackers to cause a denial of service and possibly execute arbitrary code via requests that do not contain newlines. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0252
- **REFERENCE** CVE-2001-1391 · **DESCRIPTION** Off-by-one vulnerability in driver allows users to modify kernel memory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1391
- **REFERENCE** CVE-2002-0083 · **DESCRIPTION** Off-by-one error allows local users or remote malicious servers to gain privileges. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0083
- **REFERENCE** CVE-2002-0653 · **DESCRIPTION** Off-by-one buffer overflow in function usd by server allows local users to execute arbitrary code as the server user via .htaccess files with long entries. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0653
- **REFERENCE*

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When copying character arrays or using character manipulation methods, the correct size parameter must be used to account for the null terminator that needs to be added at the end of the array. Some examples of functions susceptible to this weakness in C include strcpy(), strncpy(), strcat(), strncat(), printf(), sprintf(), scanf() and sscanf().

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:682:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:682:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:617:VIEW ID:1000 NATURE:CanPrecede:CWE ID:170:VIEW ID:1000 NATURE:CanPrecede:CWE ID:119:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Off-by-one Error
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** STR31-C · **ENTRY NAME** Guarantee that storage for strings has sufficient space for character data and the null terminator

## Notes

::TYPE:Relationship:NOTE:This is not always a buffer overflow. For example, an off-by-one error could be a factor in a partial comparison, a read from the wrong memory location, an incorrect conditional, etc.::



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
