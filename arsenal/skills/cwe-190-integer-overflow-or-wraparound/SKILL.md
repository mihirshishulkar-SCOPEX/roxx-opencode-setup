---
name: cwe-190-integer-overflow-or-wraparound
description: "CWE-190 — Integer Overflow or Wraparound. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-190 — Integer Overflow or Wraparound

**ID:** CWE-190  ·  **Category:** cwe  ·  **Tags:** cwe, base, integer, overflow, wraparound

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product performs a calculation that can produce an integer overflow or wraparound when the logic assumes that the resulting value will always be larger than the original value. This occurs when an integer value is incremented to a value that is too large to store in the associated representation. When this occurs, the value may become a very small or negative number.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This weakness may become security-critical when determining the offset or size in behaviors such as memory allocation, copying, and concatenation.
- **PHASE** Implementation · **NOTE** This weakness may become security-critical when a security decision is based on time, and the time field is subject to an integer overflow.

**Functional areas**

- Number Processing
- Memory Management
- Counters

**Alternate terms**

- **TERM** Overflow · **DESCRIPTION** The terms overflow and wraparound are used interchangeably by some people, but they can have more precise distinctions by others. See Terminology Notes.
- **TERM** Wraparound · **DESCRIPTION** The terms overflow and wraparound are used interchangeably by some people, but they can have more precise distinctions by others. See Terminology Notes.
- **TERM** wrap, wrap-around, wrap around · **DESCRIPTION** Alternate spellings of wraparound. See Terminology Notes.
- **TERM** Year 2038 problem, Y2K38, Y2038, Epochalypse · **DESCRIPTION** Common name for integer overflows in certain 32-bit integer values as used on Unix-related systems, which will overflow on January 19, 2038.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives. · **EFFECTIVENESS** High
- **METHOD** Black Box · **DESCRIPTION** Sometimes, evidence of this weakness can be detected using dynamic tools and techniques that interact with the product using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The product's operation may slow down, but it should not become unstable, crash, or generate incorrect results. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. Specifically, manual static analysis is useful for evaluating the correctness of allocation calculations. This can be useful for detecting overflow conditions (CWE-190) or similar weaknesses that might have serious security impacts 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Instability · **NOTE** This weakness can generally lead to undefined behavior and therefore crashes. When the calculated result is used for resource allocation, this weakness can cause too many (or too few) resources to be allocated, possibly enabling crashes if the product requests more resources than can be provided. If the calculated result involves time values, then the product might crash when it encounters a time that is less than the previously-calculated time.
- **SCOPE** Integrity · **IMPACT** Modify Memory · **NOTE** If the value in question is important to data (as opposed to flow), simple data corruption has occurred. Also, if the overflow/wraparound results in other conditions such as buffer overflows, further memory corruption may occur.
- **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Bypass Protection Mechanism · **NOTE** This weakness can sometimes trigger buffer overflows, which can be used to execute arbitrary code. This is usually outside

### Observed examples

- **REFERENCE** CVE-2025-46687 · **DESCRIPTION** Chain: Javascript engine code does not perform a length check (CWE-1284) leading to integer overflow (CWE-190) causing allocation of smaller buffer than expected (CWE-131) resulting in a heap-based buffer overflow (CWE-122) · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-46687
- **REFERENCE** CVE-2025-55067 · **DESCRIPTION** Tank gauge system relies on Unix time values that exceed the 2038 epoch rollover, (overflow), leading to authentication failures and other problems in some protection mechanisms. · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-55067
- **REFERENCE** CVE-2025-27363 · **DESCRIPTION** Font rendering library does not properly handle assigning a signed short value to an unsigned long (CWE-195), leading to an integer wraparound (CWE-190), causing too small of a buffer (CWE-131), leading to an out-of-bounds write (CW

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Ensure that all protocols are strictly defined, such that all out-of-bounds behavior can be identified simply, and require strict conformance to the protocol.
- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. If possible, choose a language or compiler that performs automatic bounds checking.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid [REF-1482]. Use libraries or frameworks that make it easier to handle numbers without unexpected consequences. Examples include safe integer handling packages such as SafeInt (C++) or IntegerLib (C or C++). [REF-106]
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Perform input validation on any numeric input by ensuring that it is within the expected range. Enforce that the input meets both the minimum and maximum requirements for the expected range. Use unsigned integers where possible. This makes it easier to perform validation for integer overflows. When signed integers are required, ensure that the range check includes minimum values as well as maximum values.
- **PHASE** Implementation · **DESCRIPTION** Understand the programming languag

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:682:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:682:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary NATURE:CanPrecede:CWE ID:119:VIEW ID:1000:CHAIN ID:680

**Related attack patterns (CAPEC):** 92

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Integer overflow (wrap or wraparound)
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Integer Overflow
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Integer overflow
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT18-C · **ENTRY NAME** Evaluate integer expressions in a larger size before comparing or assigning to that size · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** INT30-C · **ENTRY NAME** Ensure that unsigned integer operations do not wrap · **MAPPING FIT** CWE More Abstract
- **TAX

## Notes

::TYPE:Relationship:NOTE:Integer overflows can be primary to buffer overflows when they cause less memory to be allocated than expected.::TYPE:Terminology:NOTE:Integer overflow is sometimes used to cover several types of errors, including signedness errors, or buffer overflows that involve manipulation of integer data types instead of characters. Part of the confusion results from the fact that 0xffffffff is -1 in a signed context. Other confusion also arises because of the role that integer overflows have in chains. A wraparound is a well-defined, standard behavior that follows specific rules for how to handle situations when the intended numeric value is too large or too small to be represented, as specified in standards such as C11. Overflow is sometimes conflated with wraparound but ty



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
