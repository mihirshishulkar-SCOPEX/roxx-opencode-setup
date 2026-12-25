---
name: cwe-843-access-of-resource-using-incompatible-type
description: "CWE-843 — Access of Resource Using Incompatible Type. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-843 — Access of Resource Using Incompatible Type

**ID:** CWE-843  ·  **Category:** cwe  ·  **Tags:** cwe, base, access, resource, incompatible, type

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product allocates or initializes a resource such as a pointer, object, or variable using one type, but it later accesses that resource using a type that is incompatible with the original type.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This weakness is not unique to C and C++. While it is frequently associated with unions when parsing data with many different embedded object types in C, it can be present in any application that can interpret the same variable or memory location in multiple ways. For example, errors in PHP applications can be triggered by providing array parameters when scalars are expected, or vice versa. Languages such as Perl, which perform automatic conversion of a variable of one type when it is accessed as if it were another type, can also contain these issues.

**Alternate terms**

- **TERM** Type Confusion
- **TERM** Object Type Confusion

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **NOTE** When the product accesses the resource using an incompatible type, this could trigger logical errors because the resource does not have expected properties.
- **SCOPE** Availability · **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Read Memory · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** If a memory buffer is accessed using an incompatible type, and the allocated buffer is smaller than the type that the code is attempting to access, then an attacker could read or write memory outside the bounds of the buffer, leading to a crash or possibly code execution.

### Observed examples

- **REFERENCE** CVE-2025-32352 · **DESCRIPTION** Type confusion in PHP app allows authentication bypass when users have passwords whose MD5 hashes can be interpreted as numbers · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-32352
- **REFERENCE** CVE-2010-4577 · **DESCRIPTION** Type confusion in CSS sequence leads to out-of-bounds read. · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-4577
- **REFERENCE** CVE-2011-0611 · **DESCRIPTION** Size inconsistency allows code execution, first discovered when it was actively exploited in-the-wild. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-0611
- **REFERENCE** CVE-2010-0258 · **DESCRIPTION** Improperly-parsed file containing records of different types leads to code execution when a memory location is interpreted as a different object than intended. · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-0258

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:704:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:704:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:119:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP39-C · **ENTRY NAME** Do not access a variable through a pointer of an incompatible type · **MAPPING FIT** Exact
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0011 · **ENTRY NAME** Prevent Type Confusion

## Notes

::TYPE:Applicable Platform:NOTE:This weakness is possible in any type-unsafe programming language.::TYPE:Research Gap:NOTE:Type confusion weaknesses have received some attention by applied researchers and major software vendors for C and C++ code. Some publicly-reported vulnerabilities probably have type confusion as a root-cause weakness, but these may be described as memory corruption instead. For other languages, there are very few public reports of type confusion weaknesses. These are probably under-studied. Since many programs rely directly or indirectly on loose typing, a potential type confusion behavior might be intentional, possibly requiring more manual analysis.::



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
