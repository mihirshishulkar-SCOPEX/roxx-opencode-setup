---
name: cwe-789-memory-allocation-with-excessive-size-value
description: "CWE-789 — Memory Allocation with Excessive Size Value. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-789 — Memory Allocation with Excessive Size Value

**ID:** CWE-789  ·  **Category:** cwe  ·  **Tags:** cwe, variant, memory, allocation, excessive, size, value

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product allocates memory based on an untrusted, large size value, but it does not ensure that the size is within expected limits, allowing arbitrary amounts of memory to be allocated.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** Stack Exhaustion · **DESCRIPTION** When a weakness allocates excessive memory on the stack, it is often described as stack exhaustion, which is a technical impact of the weakness. This technical impact is often encountered as a consequence of CWE-789 and/or CWE-1325.

## Detection methods

- **METHOD** Fuzzing · **DESCRIPTION** Fuzz testing (fuzzing) is a powerful technique for generating large numbers of diverse inputs - either randomly or algorithmically - and dynamically invoking the code with those inputs. Even with random inputs, it is often capable of generating unexpected results such as crashes, memory corruption, or resource consumption. Fuzzing effectively produces repeatable test cases that clearly indicate bugs, which helps developers to diagnose the issues. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation t

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Memory) · **NOTE** Not controlling memory allocation can result in a request for too much system memory, possibly leading to a crash of the application due to out-of-memory conditions, or the consumption of a large amount of memory on the system.

### Observed examples

- **REFERENCE** CVE-2023-2253 · **DESCRIPTION** Query capability for API endpoint allows a large value for number of records to return, leading to allocation of a large array · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-2253
- **REFERENCE** CVE-2019-19911 · **DESCRIPTION** Chain: Python library does not limit the resources used to process images that specify a very large number of bands (CWE-1284), leading to excessive memory consumption (CWE-789) or an integer overflow (CWE-190). · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-19911
- **REFERENCE** CVE-2010-3701 · **DESCRIPTION** program uses
- **LINK** https://www.cve.org/CVERecord?id=CVE-2010-3701
- **REFERENCE** CVE-2008-1708 · **DESCRIPTION** memory consumption and daemon exit by specifying a large value in a length field · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-1708
- **REFERENCE** CVE-2008-0977 · **DESCRIP

## Remediation

- **PHASE** Implementation Architecture and Design · **DESCRIPTION** Perform adequate input validation against any value that influences the amount of memory that is allocated. Define an appropriate strategy for handling requests that exceed the limit, and consider supporting a configuration option so that the administrator can extend the amount of memory to be used if necessary.
- **PHASE** Operation · **DESCRIPTION** Run your program using system-provided resource limits for memory. This might still cause the program to crash or exit, but the impact to the rest of the system will be minimized.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:770:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:476:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 35 · **ENTRY NAME** SOAP Array Abuse
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM35-C · **ENTRY NAME** Allocate sufficient memory for an object · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** IDS32-PL · **ENTRY NAME** Validate any integer that is used as an array index · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** OMG ASCSM · **ENTRY ID** ASCSM-CWE-789

## Notes

::TYPE:Relationship:NOTE:This weakness can be closely associated with integer overflows (CWE-190). Integer overflow attacks would concentrate on providing an extremely large number that triggers an overflow that causes less memory to be allocated than expected. By providing a large value that does not trigger an integer overflow, the attacker could still cause excessive amounts of memory to be allocated.::TYPE:Applicable Platform:NOTE:Uncontrolled memory allocation is possible in many languages, such as dynamic array allocation in perl or initial size parameters in Collections in Java. However, languages like C and C++ where programmers have the power to more directly control memory management will be more susceptible.::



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
