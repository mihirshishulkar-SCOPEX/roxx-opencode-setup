---
name: cwe-382-j2ee-bad-practices-use-of-system-exit
description: "CWE-382 — J2EE Bad Practices: Use of System.exit(). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-382 — J2EE Bad Practices: Use of System.exit()

**ID:** CWE-382  ·  **Category:** cwe  ·  **Tags:** cwe, variant, j2ee, practices, system, exit

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

A J2EE application uses System.exit().

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** A call to System.exit() is probably part of leftover debug code or code imported from a non-J2EE application.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Access to a function that can shut down the application is an avenue for Denial of Service (DoS) attacks, since use of System.exit() also shuts down the application's container.

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** The shutdown function should be a privileged function available only to a properly authorized administrative user.
- **PHASE** Implementation · **DESCRIPTION** Web applications should not call methods that cause the virtual machine to exit, such as System.exit().
- **PHASE** Implementation · **DESCRIPTION** Web applications should not throw any Throwables to the application server, as this may adversely affect the container.
- **PHASE** Implementation · **DESCRIPTION** Non-web applications may have a main() method that contains a System.exit(), but generally should not call System.exit() from other locations in the code.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:705:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** J2EE Bad Practices: System.exit()
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR09-J · **ENTRY NAME** Do not allow untrusted code to terminate the JVM
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP3 · **ENTRY NAME** Use of an improper API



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
