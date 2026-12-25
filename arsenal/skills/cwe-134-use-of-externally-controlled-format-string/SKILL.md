---
name: cwe-134-use-of-externally-controlled-format-string
description: "CWE-134 — Use of Externally-Controlled Format String. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-134 — Use of Externally-Controlled Format String

**ID:** CWE-134  ·  **Category:** cwe  ·  **Tags:** cwe, base, externally, controlled, format, string

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a function that accepts a format string as an argument, but the format string originates from an external source.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Rarely
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** The programmer rarely intends for a format string to be externally-controlled at all. This weakness is frequently introduced in code that constructs log messages, where a constant format string is omitted.
- **PHASE** Implementation · **NOTE** In cases such as localization and internationalization, the language-specific message repositories could be an avenue for exploitation, but the format string issue would be resultant, since attacker control of those repositories would also allow modification of message length, format, and content.

**Functional areas**

- Logging
- Error Handling
- String Processing
- Memory Management

**Affected resources**

- Memory

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives.
- **METHOD** Black Box · **DESCRIPTION** Since format strings often occur in rarely-occurring erroneous conditions (e.g. for error message logging), they can be difficult to detect using black box methods. It is highly likely that many latent issues exist in executables that do not have associated source code (or equivalent source. · **EFFECTIVENESS** Limited
- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Binary Weakness Analysis - including disassembler + source code weakness analysis Cost effective for partial coverage: Binary / Bytecode simple extractor - strings, ELF readers, etc. · **EFFECTIVENESS** High
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **NOTE** Format string problems allow for information disclosure which can severely simplify exploitation of the program.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Memory · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Format string problems can result in the execution of arbitrary code, buffer overflows, denial of service, or incorrect data representation.

### Observed examples

- **REFERENCE** CVE-2002-1825 · **DESCRIPTION** format string in Perl program · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1825
- **REFERENCE** CVE-2001-0717 · **DESCRIPTION** format string in bad call to syslog function · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0717
- **REFERENCE** CVE-2002-0573 · **DESCRIPTION** format string in bad call to syslog function · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0573
- **REFERENCE** CVE-2002-1788 · **DESCRIPTION** format strings in NNTP server responses · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1788
- **REFERENCE** CVE-2006-2480 · **DESCRIPTION** Format string vulnerability exploited by triggering errors or warnings, as demonstrated via format string specifiers in a .bmp filename. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2480
- **REFERENCE** CVE-2007-2027 · **DESCRIPTION** Chain: untrusted search p

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Choose a language that is not subject to this flaw.
- **PHASE** Implementation · **DESCRIPTION** Ensure that all format string functions are passed a static string which cannot be controlled by the user, and that the proper number of arguments are always sent to that function as well. If at all possible, use functions that do not support the %n operator in format strings. [REF-116] [REF-117]
- **PHASE** Build and Compilation · **DESCRIPTION** Run compilers and linkers with high warning levels, since they may detect incorrect usage.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:668:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:668:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:123:VIEW ID:1000 NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary

**Related attack patterns (CAPEC):** 135 67

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Format string vulnerability
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Format String
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Format string problem
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO30-C · **ENTRY NAME** Exclude user input from format strings · **MAPPING FIT** Exact
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO47-C · **ENTRY NAME** Use valid format strings · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A1 · **ENTRY NAME** Unvalidated Input · **MAPPING 

## Notes

::TYPE:Applicable Platform:NOTE:This weakness is possible in any programming language that support format strings.::TYPE:Other:NOTE:In some circumstances, such as internationalization, the set of format strings is externally controlled by design. If the source of these format strings is trusted (e.g. only contained in library files that are only modifiable by the system administrator), then the external control might not itself pose a vulnerability. While Format String vulnerabilities typically fall under the Buffer Overflow category, technically they are not overflowed buffers. The Format String vulnerability is fairly new (circa 1999) and stems from the fact that there is no realistic way for a function that takes a variable number of arguments to determine just how many arguments were p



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
