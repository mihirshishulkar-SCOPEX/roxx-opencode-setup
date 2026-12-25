---
name: cwe-1389-incorrect-parsing-of-numbers-with-different-radices
description: "CWE-1389 — Incorrect Parsing of Numbers with Different Radices. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1389 — Incorrect Parsing of Numbers with Different Radices

**ID:** CWE-1389  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrect, parsing, numbers, different, radices

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product parses numeric input assuming base 10 (decimal) values, but it does not account for inputs that use a different base number (radix).

### Extended description

If the developer assumes decimal-only inputs, the code could produce incorrect numbers when the inputs are parsed using a different base. This can result in unexpected and/or dangerous behavior. For example, a 0127.0.0.1 IP address is parsed as octal due to the leading 0, whose numeric value would be the same as 87.0.0.1 (decimal), where the developer likely expected to use 127.0.0.1. The consequences vary depending on the surrounding code in which this weakness occurs, but they can include bypassing network-based access control using unexpected IP addresses or netmasks, or causing apparently-symbolic identifiers to be processed as if they are numbers. In web applications, this can enable bypassing of SSRF restrictions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Frequently, a numeric input that begins with 0 is treated as octal, or 0x causes it to be treated as hexadecimal, e.g. by the inet_addr() function. For example, 023 (octal) is 35 decimal, or 0x31 is 49 decimal. Other bases may be used as well.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Input validation used may assume decimal bases during conditional checks, when it may not always be the case.
- **PHASE** Implementation · **NOTE** The application may rely on a service that supports different numerical bases.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **LIKELIHOOD** Unknown · **NOTE** An attacker may use an unexpected numerical base to access private application resources.
- **SCOPE** Integrity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Alter Execution Logic · **LIKELIHOOD** Unknown · **NOTE** An attacker may use an unexpected numerical base to bypass or manipulate access control mechanisms.

### Observed examples

- **REFERENCE** CVE-2021-29662 · **DESCRIPTION** Chain: Use of zero-prepended IP addresses in Perl-based IP validation module can lead to an access control bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-29662
- **REFERENCE** CVE-2021-28918 · **DESCRIPTION** Chain: Use of zero-prepended IP addresses in a product that manages IP blocks can lead to an SSRF. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-28918
- **REFERENCE** CVE-2021-29921 · **DESCRIPTION** Chain: Use of zero-prepended IP addresses in a Python standard library package can lead to an SSRF. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-29921
- **REFERENCE** CVE-2021-29923 · **DESCRIPTION** Chain: Use of zero-prepended IP addresses in the net Golang library can lead to an access control bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-29923
- **REFERENCE** CVE-2021-29424 · **DESCRIPTION**

## Remediation

- **PHASE** Implementation · **STRATEGY** Enforcement by Conversion · **DESCRIPTION** If only decimal-based values are expected in the application, conditional checks should be created in a way that prevent octal or hexadecimal strings from being checked. This can be achieved by converting any numerical string to an explicit base-10 integer prior to the conditional check, to prevent octal or hex values from ever being checked against the condition.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** If various numerical bases do need to be supported, check for leading values indicating the non-decimal base you wish to support (such as 0x for hex) and convert the numeric strings to integers of the respective base. Reject any other alternative-base string that is not intentionally supported by the application.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** If regular expressions are used to validate IP addresses, ensure that they are bounded using ^ and $ to prevent base-prepended IP addresses from being matched.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:704:VIEW ID:1000:ORDINAL:Primary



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
