---
name: cwe-676-use-of-potentially-dangerous-function
description: "CWE-676 — Use of Potentially Dangerous Function. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-676 — Use of Potentially Dangerous Function

**ID:** CWE-676  ·  **Category:** cwe  ·  **Tags:** cwe, base, potentially, dangerous, function

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product invokes a potentially dangerous function that could introduce a vulnerability if it is used incorrectly, but the function can also be used safely.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Binary Weakness Analysis - including disassembler + source code weakness analysis Cost effective for partial coverage: Binary / Bytecode Quality Analysis Binary / Bytecode simple extractor - strings, ELF readers, etc. · **EFFECTIVENESS** High
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Binary / Bytecode disassembler - then use manual analysis for vulnerabilities & anomalies · **EFFECTIVENESS** SOAR Partial
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Debugger Cost effective for partial coverage: Monitored Virtual Environment - run potentially malicious code in sandbox / wrapper / virtual machine, see if it does anything suspicious · **EFF

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Quality Degradation · **IMPACT** Unexpected State · **NOTE** If the function is used incorrectly, then it could result in security problems.

### Observed examples

- **REFERENCE** CVE-2007-1470 · **DESCRIPTION** Library has multiple buffer overflows using sprintf() and strcpy() · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-1470
- **REFERENCE** CVE-2009-3849 · **DESCRIPTION** Buffer overflow using strcat() · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3849
- **REFERENCE** CVE-2006-2114 · **DESCRIPTION** Buffer overflow using strcpy() · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2114
- **REFERENCE** CVE-2006-0963 · **DESCRIPTION** Buffer overflow using strcpy() · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-0963
- **REFERENCE** CVE-2011-0712 · **DESCRIPTION** Vulnerable use of strcpy() changed to use safer strlcpy() · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-0712
- **REFERENCE** CVE-2008-5005 · **DESCRIPTION** Buffer overflow using strcpy() · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-5005

## Remediation

- **PHASE** Build and Compilation Implementation · **DESCRIPTION** Identify a list of prohibited API functions and prohibit developers from using these functions, providing safer alternatives. In some cases, automatic code analysis tools or the compiler can be instructed to spot use of prohibited functions, such as the banned.h include file from Microsoft's SDL. [REF-554] [REF-1009] [REF-7]

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1177:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Dangerous Functions
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** CON33-C · **ENTRY NAME** Avoid race conditions when using library functions · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ENV33-C · **ENTRY NAME** Do not call system() · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ERR07-C · **ENTRY NAME** Prefer functions that support error checking over equivalent functions that don't
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY I

## Notes

::TYPE:Relationship:NOTE:This weakness is different than CWE-242 (Use of Inherently Dangerous Function). CWE-242 covers functions with such significant security problems that they can never be guaranteed to be safe. Some functions, if used properly, do not directly pose a security risk, but can introduce a weakness if not called correctly. These are regarded as potentially dangerous. A well-known example is the strcpy() function. When provided with a destination buffer that is larger than its source, strcpy() will not overflow. However, it is so often misused that some developers prohibit strcpy() entirely.::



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
