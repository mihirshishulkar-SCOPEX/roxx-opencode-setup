---
name: cwe-88-improper-neutralization-of-argument-delimiters-in-a-comma
description: "CWE-88 — Improper Neutralization of Argument Delimiters in a Command. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-88 — Improper Neutralization of Argument Delimiters in a Command

**ID:** CWE-88  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, argument, delimiters, command

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product constructs a string for a command to be executed by a separate component in another control sphere, but it does not properly delimit the intended arguments, options, or switches within that command string.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Often
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** When creating commands using interpolation into a string, the developer may use whitespace or other delimiters that are required to separate arguments when the command. The developer might assume that only the arguments/options that they specify will be processed. This assumption may be even stronger when the programmer has encoded the command in a way that prevents separate commands from being provided maliciously, e.g. in the case of shell metacharacters to avoid OS command injection (CWE-78).
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Functional areas**

- Program Invocation

**Affected resources**

- System Process

**Alternate terms**

- **TERM** Argument Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Alter Execution Logic · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **NOTE** If an attacker can provide an untrusted input that contains argument-separating delimiters, then the resulting command will have more arguments than intended by the developer, potentially changing the expected behavior of the command. Depending on the functionality supported by the extraneous arguments, this may have security-relevant consequences. The attacker could include arguments that allow unintended commands or code to be executed, allow sensitive data to be read or modified, or cause other unintended behavior.

### Observed examples

- **REFERENCE** CVE-2022-36069 · **DESCRIPTION** Python-based dependency management tool avoids OS command injection when generating Git commands but allows injection of optional arguments with input beginning with a dash (CWE-88), potentially allowing for code execution. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-36069
- **REFERENCE** CVE-1999-0113 · **DESCRIPTION** Canonical Example - -froot argument is passed on to another program, where the -f causes execution as user root · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0113
- **REFERENCE** CVE-2001-0150 · **DESCRIPTION** Web browser executes Telnet sessions using command line arguments that are specified by the web site, which could allow remote attackers to execute arbitrary commands. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0150
- **REFERENCE** CVE-2001-0667 · **DESCRIPTION** Web browser allows remote at

## Remediation

- **PHASE** Implementation · **STRATEGY** Parameterization · **DESCRIPTION** Where possible, avoid building a single string that contains the command and its arguments. Some languages or frameworks have functions that support specifying independent arguments, e.g. as an array, which is used to automatically perform the appropriate quoting or escaping while building the command. For example, in PHP, escapeshellarg() can be used to escape a single argument to system(), or exec() can be called with an array of arguments. In C, code can often be refactored from using system() - which accepts a single string - to using exec(), which requires separate function arguments for each parameter. · **EFFECTIVENESS** High
- **PHASE** Architecture and Design · **STRATEGY** Input Validation · **DESCRIPTION** Understand all the potential areas where untrusted inputs can enter your product: parameters or arguments, cookies, anything read from the network, environment variables, request headers as well as content, URL components, e-mail, files, databases, and any external systems that provide data to the application. Perform input validation at well-defined interfaces.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into some

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:77:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:74:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:77:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:77:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 137 174 41 460 88

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Argument Injection or Modification
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ENV03-C · **ENTRY NAME** Sanitize the environment when invoking external programs
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ENV33-C · **ENTRY NAME** Do not call system() · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** STR02-C · **ENTRY NAME** Sanitize data passed to complex subsystems
- **TAXONOMY NAME** WASC · **ENTRY ID** 30 · **ENTRY NAME** Mail Command Injection

## Notes

::TYPE:Relationship:NOTE:At one layer of abstraction, this can overlap other weaknesses that have whitespace problems, e.g. injection of javascript into attributes of HTML tags.::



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
