---
name: cwe-129-improper-validation-of-array-index
description: "CWE-129 — Improper Validation of Array Index. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-129 — Improper Validation of Array Index

**ID:** CWE-129  ·  **Category:** cwe  ·  **Tags:** cwe, variant, validation, array, index

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses untrusted input when calculating or using an array index, but the product does not validate or incorrectly validates the index to ensure the index references a valid position within the array.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management

**Affected resources**

- Memory

**Alternate terms**

- **TERM** out-of-bounds array index
- **TERM** index-out-of-range
- **TERM** array index underflow

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives. Automated static analysis generally does not account for environmental considerations when reporting out-of-bounds memory operations. This can make it difficult for users to determine which warnings should be investigated first. For example, an analysis tool might report array index errors that originate from command line arguments in a program that is not expected to run with setuid or other special privileges. · **EFFECTIVENESS** High
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results.
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runt

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Use of an index that is outside the bounds of an array will very likely result in the corruption of relevant memory and perhaps instructions, leading to a crash, if the values are outside of the valid memory area.
- **SCOPE** Integrity · **IMPACT** Modify Memory · **NOTE** If the memory corrupted is data, rather than instructions, the system will continue to function with improper values.
- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Read Memory · **NOTE** Use of an index that is outside the bounds of an array can also trigger out-of-bounds read or write operations, or operations on the wrong objects; i.e., buffer overflows are not always the result. This may result in the exposure or modification of sensitive data.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** If the memory accessible by the attacker can be effectively controlled, it may be possible to execute arbitrary code, as with a standard buffer overflow and possibly without the use of large in

### Observed examples

- **REFERENCE** CVE-2005-0369 · **DESCRIPTION** large ID in packet used as array index · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0369
- **REFERENCE** CVE-2001-1009 · **DESCRIPTION** negative array index as argument to POP LIST command · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1009
- **REFERENCE** CVE-2003-0721 · **DESCRIPTION** Integer signedness error leads to negative array index · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0721
- **REFERENCE** CVE-2004-1189 · **DESCRIPTION** product does not properly track a count and a maximum number, which can lead to resultant array index overflow. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1189
- **REFERENCE** CVE-2007-5756 · **DESCRIPTION** Chain: device driver for packet-capturing software allows access to an unintended IOCTL with resultant array index error. · **LINK** https://www.cve.org/CVERecord?id=CVE

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Input Validation · **DESCRIPTION** Use an input validation framework such as Struts or the OWASP ESAPI Validation API. Note that using a framework does not automatically address all input validation problems; be mindful of weaknesses that could arise from misusing the framework itself (CWE-1173).
- **PHASE** Architecture and Design · **DESCRIPTION** For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side, in order to avoid CWE-602. Attackers can bypass the client-side checks by modifying values after the checks have been performed, or by changing the client to remove the client-side checks entirely. Then, these modified values would be submitted to the server. Even though client-side checks provide minimal benefits with respect to server-side security, they are still useful. First, they can support intrusion detection. If the server receives input that should have been rejected by the client, then it may be an indication of an attack. Second, client-side error-checking can provide helpful feedback to the user about the expectations for valid input. Third, there may be a reduction in server-side processing time for accidental input errors, although this is typically a small savings.
- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1285:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:20:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:119:VIEW ID:1000 NATURE:CanPrecede:CWE ID:823:VIEW ID:1000 NATURE:CanPrecede:CWE ID:789:VIEW ID:1000

**Related attack patterns (CAPEC):** 100

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Unchecked array indexing
- **TAXONOMY NAME** PLOVER · **ENTRY NAME** INDEX - Array index overflow
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ARR00-C · **ENTRY NAME** Understand how arrays work
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ARR30-C · **ENTRY NAME** Do not form or use out-of-bounds pointers or array subscripts · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ARR38-C · **ENTRY NAME** Do not add or subtract an integer to a pointer if the resulting value does not refer to a v

## Notes

::TYPE:Relationship:NOTE:This weakness can precede uncontrolled memory allocation (CWE-789) in languages that automatically expand an array when an index is used that is larger than the size of the array, such as JavaScript.::TYPE:Theoretical:NOTE:An improperly validated array index might lead directly to the always-incorrect behavior of access of array using out-of-bounds index.::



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
