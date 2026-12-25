---
name: cwe-690-unchecked-return-value-to-null-pointer-dereference
description: "CWE-690 — Unchecked Return Value to NULL Pointer Dereference. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-690 — Unchecked Return Value to NULL Pointer Dereference

**ID:** CWE-690  ·  **Category:** cwe  ·  **Tags:** cwe, compound, unchecked, return, value, null, pointer, dereference

**Abstraction:** Compound · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not check for an error after calling a function that can return with a NULL pointer if the function fails, which leads to a resultant NULL pointer dereference.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Memory-Unsafe · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined

**Background**

- While unchecked return value weaknesses are not limited to returns of NULL pointers (see the examples in CWE-252), functions often return NULL to indicate an error status. When this error condition is not checked, a NULL pointer dereference can occur.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** A typical occurrence of this weakness occurs when an application includes user-controlled input to a malloc() call. The related code might be correct with respect to preventing buffer overflows, but if a large value is provided, the malloc() will fail due to insufficient memory. This problem also frequently occurs when a parsing routine expects that certain elements will always be present. If malformed input is provided, the parser might return NULL. For example, strtok() can return NULL.

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** This typically occurs in rarely-triggered error conditions, reducing the chances of detection during black box testing.
- **METHOD** White Box · **DESCRIPTION** Code analysis can require knowledge of API behaviors for library functions that might return NULL, reducing the chances of detection when unknown libraries are used.
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Use tools that are integrated during compilation to insert runtime error-checking mechanisms related to memory safety errors, such as AddressSanitizer (ASan) for C/C++ [REF-1518]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Read Memory · **IMPACT** Modify Memory · **NOTE** In rare circumstances, when NULL is equivalent to the 0x0 memory address and privileged code can access it, then writing or reading memory is possible, which may lead to code execution.

### Observed examples

- **REFERENCE** CVE-2008-1052 · **DESCRIPTION** Large Content-Length value leads to NULL pointer dereference when malloc fails. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-1052
- **REFERENCE** CVE-2006-6227 · **DESCRIPTION** Large message length field leads to NULL pointer dereference when malloc fails. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-6227
- **REFERENCE** CVE-2006-2555 · **DESCRIPTION** Parsing routine encounters NULL dereference when input is missing a colon separator. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2555
- **REFERENCE** CVE-2003-1054 · **DESCRIPTION** URI parsing API sets argument to NULL when a parsing failure occurs, such as when the Referer header is missing a hostname, leading to NULL dereference. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1054
- **REFERENCE** CVE-2008-5183 · **DESCRIPTION** Chain: unchecked return value 

## Related

**Related weaknesses:** NATURE:StartsWith:CWE ID:252:VIEW ID:709:CHAIN ID:690 NATURE:ChildOf:CWE ID:252:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** EXP34-C · **ENTRY NAME** Do not dereference null pointers · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR08-J · **ENTRY NAME** Do not catch NullPointerException or any of its ancestors
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** EXP32-PL · **ENTRY NAME** Do not ignore function return values · **MAPPING FIT** CWE More Specific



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
