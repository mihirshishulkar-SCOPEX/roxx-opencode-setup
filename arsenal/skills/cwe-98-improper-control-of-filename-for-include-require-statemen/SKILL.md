---
name: cwe-98-improper-control-of-filename-for-include-require-statemen
description: "CWE-98 — Improper Control of Filename for Include/Require Statement in PHP Program. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-98 — Improper Control of Filename for Include/Require Statement in PHP Program

**ID:** CWE-98  ·  **Category:** cwe  ·  **Tags:** cwe, variant, control, filename, include, require, statement, program

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The PHP application receives input from an upstream component, but it does not restrict or incorrectly restricts the input before its usage in require, include, or similar functions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Often
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Remote file include
- **TERM** RFI · **DESCRIPTION** The Remote File Inclusion (RFI) acronym is often used by vulnerability researchers.
- **TERM** Local file inclusion · **DESCRIPTION** This term is frequently used in cases in which remote download is disabled, or when the first part of the filename is not under the attacker's control, which forces use of relative path traversal (CWE-23) attack techniques to access files that may contain previously-injected PHP code, such as web access logs.
- **TERM** PHP Remote File Inclusion

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Manual white-box analysis can be very effective for finding this issue, since there is typically a relatively small number of include or require statements in each program. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** The external control or influence of filenames can often be detected using automated static analysis that models data flow within the product. Automated static analysis might not be able to recognize when proper input validation is being performed, leading to false positives - i.e., warnings that do not have any security consequences or require any code changes. If the program uses a customized input validation library, then some tools may allow the analyst to create custom signatures to detect usage of those routines.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** In certain versions and configurations of PHP with the allow_url_include setting enabled, an attacker could specify a URL to a remote location from which the product will obtain the code to execute. In other cases in association with path traversal, the attacker can specify a local file that may contain executable statements that can be parsed by PHP. In some cases, the attacker might be able to insert PHP specifiers into a data file, then cause that data file to be included, causing it to be parsed by PHP.

### Observed examples

- **REFERENCE** CVE-2004-0285 · **DESCRIPTION** Modification of assumed-immutable configuration variable in include file allows file inclusion via direct request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0285
- **REFERENCE** CVE-2004-0030 · **DESCRIPTION** Modification of assumed-immutable configuration variable in include file allows file inclusion via direct request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0030
- **REFERENCE** CVE-2004-0068 · **DESCRIPTION** Modification of assumed-immutable configuration variable in include file allows file inclusion via direct request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0068
- **REFERENCE** CVE-2005-2157 · **DESCRIPTION** Modification of assumed-immutable configuration variable in include file allows file inclusion via direct request. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2157
- **REFERENCE** 

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid [REF-1482].
- **PHASE** Architecture and Design · **STRATEGY** Enforcement by Conversion · **DESCRIPTION** When the set of acceptable objects, such as filenames or URLs, is limited or known, create a mapping from a set of fixed input values (such as numeric IDs) to the actual filenames or URLs, and reject all other inputs. For example, ID 1 could map to inbox.txt and ID 2 could map to profile.txt. Features such as the ESAPI AccessReferenceMap [REF-185] provide this capability.
- **PHASE** Architecture and Design · **DESCRIPTION** For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side, in order to avoid CWE-602. Attackers can bypass the client-side checks by modifying values after the checks have been performed, or by changing the client to remove the client-side checks entirely. Then, these modified values would be submitted to the server.
- **PHASE** Architecture and Design Operation · **STRATEGY** Sandbox or Jail · **DESCRIPTION** Run the code in a jail or similar sandbox environment that enforces strict boundaries between the process and the operating system. This may effectively restrict which files can be accessed in a particular directory or which commands can be executed by 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:706:VIEW ID:1000 NATURE:ChildOf:CWE ID:829:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:94:VIEW ID:1000 NATURE:CanAlsoBe:CWE ID:426:VIEW ID:1000

**Related attack patterns (CAPEC):** 193

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** PHP File Include
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A3 · **ENTRY NAME** Malicious File Execution · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 5 · **ENTRY NAME** Remote File Inclusion

## Notes

::TYPE:Relationship:NOTE:This is frequently a functional consequence of other weaknesses. It is usually multi-factor with other factors (e.g. MAID), although not all inclusion bugs involve assumed-immutable data. Direct request weaknesses frequently play a role. Can overlap directory traversal in local inclusion problems.::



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
