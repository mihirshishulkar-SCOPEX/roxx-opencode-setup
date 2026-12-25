---
name: cwe-489-active-debug-code
description: "CWE-489 — Active Debug Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-489 — Active Debug Code

**ID:** CWE-489  ·  **Category:** cwe  ·  **Tags:** cwe, base, active, debug, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product is released with debugging code still enabled or active.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** In web-based applications, debug code is used to test and modify web application properties, configuration information, and functions. If a debug application is left on a production server, this oversight during the software process allows attackers access to debug functionality.
- **PHASE** Implementation · **NOTE** A common development practice is to add back door code specifically designed for debugging or testing purposes that is not intended to be shipped or deployed with the product. These back door entry points create security risks because they are not considered during design or testing and fall outside of the expected operating conditions of the product.
- **PHASE** Build and Compilation
- **PHASE** Operation

**Alternate terms**

- **TERM** Leftover debug code · **DESCRIPTION** This term originates from Seven Pernicious Kingdoms

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Read Application Data · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Varies by Context · **NOTE** Active debug code can create unintended entry points or expose sensitive information. The severity of the exposed debug code will depend on the particular instance. At the least, it will give an attacker sensitive information about the settings and mechanics of web applications on the server. At worst, as is often the case, the debug code will allow an attacker complete control over the web application and server, as well as confidential information that is accessed by either of these.

### Observed examples

- **REFERENCE** CVE-2024-44092 · **DESCRIPTION** smartphone is built for production with debugging code present, allowing local privilege escalation · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-44092
- **REFERENCE** CVE-2024-36475 · **DESCRIPTION** network hub contains active debug code, which allows users to execute arbitrary OS commands using a debug function · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-36475
- **REFERENCE** CVE-2024-29075 · **DESCRIPTION** Mesh Wi-Fi router has active debug code, allowing attackers to modify device settings · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-29075

## Remediation

- **PHASE** Build and Compilation Distribution · **DESCRIPTION** Remove debug code before deploying the application.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:710:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:215:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 121 661

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Leftover Debug Code
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A10 · **ENTRY NAME** Insecure Configuration Management · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP28 · **ENTRY NAME** Unexpected access points
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0021 · **ENTRY NAME** Exclude Developer Tools From the Final Product

## Notes

::TYPE:Other:NOTE:In J2EE a main method may be a good indicator that debug code has been left in the application, although there may not be any direct security impact.::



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
