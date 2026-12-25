---
name: cwe-170-improper-null-termination
description: "CWE-170 — Improper Null Termination. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-170 — Improper Null Termination

**ID:** CWE-170  ·  **Category:** cwe  ·  **Tags:** cwe, base, null, termination

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not terminate or incorrectly terminates a string or array with a null character or equivalent terminator.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Null termination errors frequently occur in two different ways. An off-by-one error could cause a null to be written out of bounds, leading to an overflow. Or, a program could use a strncpy() function call incorrectly, which prevents a null terminator from being added at all. Other scenarios are possible.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Read Memory · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** The case of an omitted null character is the most dangerous of the possible issues. This will almost certainly result in information disclosure, and possibly a buffer overflow condition, which may be exploited to execute arbitrary code.
- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** Read Memory · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **NOTE** If a null character is omitted from a string, then most string-copying functions will read data until they locate a null character, even outside of the intended boundaries of the string. This could: cause a crash due to a segmentation fault cause sensitive adjacent memory to be copied and sent to an outsider trigger a buffer overflow when the copy is being written to a fixed-size buffer.
- **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Misplaced null characters may result 

### Observed examples

- **REFERENCE** CVE-2000-0312 · **DESCRIPTION** Attacker does not null-terminate argv[] when invoking another program. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0312
- **REFERENCE** CVE-2003-0777 · **DESCRIPTION** Interrupted step causes resultant lack of null termination. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0777
- **REFERENCE** CVE-2004-1072 · **DESCRIPTION** Fault causes resultant lack of null termination, leading to buffer expansion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1072
- **REFERENCE** CVE-2001-1389 · **DESCRIPTION** Multiple vulnerabilities related to improper null termination. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1389
- **REFERENCE** CVE-2003-0143 · **DESCRIPTION** Product does not null terminate a message buffer after snprintf-like call, leading to overflow. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0143
- 

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Use a language that is not susceptible to these issues. However, be careful of null byte interaction errors (CWE-626) with lower-level constructs that may be written in a language that is susceptible.
- **PHASE** Implementation · **DESCRIPTION** Ensure that all string functions used are understood fully as to how they append null characters. Also, be wary of off-by-one errors when appending nulls to the end of strings.
- **PHASE** Implementation · **DESCRIPTION** If performance constraints permit, special code can be added that validates null-termination of string buffers, this is a rather naive and error-prone solution.
- **PHASE** Implementation · **DESCRIPTION** Switch to bounded string manipulation functions. Inspect buffer lengths involved in the buffer overrun trace reported with the defect.
- **PHASE** Implementation · **DESCRIPTION** Add code that fills buffers with nulls (however, the length of buffers still needs to be inspected, to ensure that the non null-terminated string is not written at the physical end of the buffer).

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:707:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:120:VIEW ID:1000 NATURE:CanPrecede:CWE ID:126:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:147:VIEW ID:1000 NATURE:PeerOf:CWE ID:573:VIEW ID:1000 NATURE:PeerOf:CWE ID:464:VIEW ID:1000 NATURE:PeerOf:CWE ID:463:VIEW ID:1000 NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Improper Null Termination
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** String Termination Error
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Miscalculated null termination
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS30-C · **ENTRY NAME** Use the readlink() function properly · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** STR03-C · **ENTRY NAME** Do not in

## Notes

::TYPE:Relationship:NOTE:Factors: this is usually resultant from other weaknesses such as off-by-one errors, but it can be primary to boundary condition violations such as buffer overflows. In buffer overflows, it can act as an expander for assumed-immutable data.::TYPE:Relationship:NOTE:Overlaps missing input terminator.::TYPE:Applicable Platform:NOTE:Conceptually, this does not just apply to the C language; any language or representation that involves a terminator could have this type of problem.::TYPE:Maintenance:NOTE:As currently described, this entry is more like a category than a weakness.::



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
