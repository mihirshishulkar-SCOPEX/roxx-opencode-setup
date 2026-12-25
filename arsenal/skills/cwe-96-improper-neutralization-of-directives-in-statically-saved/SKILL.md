---
name: cwe-96-improper-neutralization-of-directives-in-statically-saved
description: "CWE-96 — Improper Neutralization of Directives in Statically Saved Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-96 — Improper Neutralization of Directives in Statically Saved Code

**ID:** CWE-96  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, directives, statically, saved, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product receives input from an upstream component, but it does not neutralize or incorrectly neutralizes code syntax before inserting the input into an executable resource, such as a library, configuration file, or template.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Implementation · **NOTE** This issue is frequently found in PHP applications that allow users to set configuration variables that are stored within executable PHP files. Technically, this could also be performed in some compiled code (e.g., by byte-patching an executable), although it is highly unlikely.

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Static Code Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **IMPACT** Read Application Data · **NOTE** The injected code could access restricted data / files.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** In some cases, injectable code controls authentication; this may lead to a remote vulnerability.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Injected code can access resources that the attacker is directly prevented from accessing.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Code injection attacks can lead to loss of data integrity in nearly all cases as the control-plane data injected is always incidental to data recall or writing. Additionally, code injection can often result in the execution of arbitrary code.
- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** Often the actions performed by injected control code are unlogged.

### Observed examples

- **REFERENCE** CVE-2002-0495 · **DESCRIPTION** Perl code directly injected into CGI library file from parameters to another CGI program. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0495
- **REFERENCE** CVE-2005-1876 · **DESCRIPTION** Direct PHP code injection into supporting template file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1876
- **REFERENCE** CVE-2005-1894 · **DESCRIPTION** Direct code injection into PHP script that can be accessed by attacker. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1894
- **REFERENCE** CVE-2003-0395 · **DESCRIPTION** PHP code from User-Agent HTTP header directly inserted into log file implemented as PHP script. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0395
- **REFERENCE** CVE-2007-6652 · **DESCRIPTION** Chain: execution after redirect allows non-administrator to perform static code injection. · **LINK** https://www

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This can give attackers enough room to bypass the intended validation. However, denylists can be useful for detecting potential attacks or determining which inputs are so malformed that they should be rejected outright.
- **PHASE** Implementation · **STRATEGY** Output Encoding · **DESCRIPTION** Perform proper output validation and escaping to neutralize all code syntax from data written to code files.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:94:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 35 73 77 81 85

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Direct Static Code Injection
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted Input to Command

## Notes

::TYPE:Relationship:NOTE:HTML injection (see CWE-79: XSS) could be thought of as an example of this, but the code is injected and executed on the client side, not the server side. Server-Side Includes (SSI) are an example of direct static code injection.::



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
