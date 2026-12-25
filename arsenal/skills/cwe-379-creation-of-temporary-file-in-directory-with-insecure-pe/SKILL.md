---
name: cwe-379-creation-of-temporary-file-in-directory-with-insecure-pe
description: "CWE-379 — Creation of Temporary File in Directory with Insecure Permissions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-379 — Creation of Temporary File in Directory with Insecure Permissions

**ID:** CWE-379  ·  **Category:** cwe  ·  **Tags:** cwe, base, creation, temporary, file, directory, insecure, permissions

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product creates a temporary file in a directory whose permissions allow unintended actors to determine the file's existence or otherwise access that file.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** On some operating systems, the fact that the temporary file exists may be apparent to any user with sufficient privileges to access that directory. Since the file is visible, the application that is using the temporary file could be known. If one has access to list the processes on the system, the attacker has gained information about what the user is doing at that time. By correlating this with the applications the user is running, an attacker could potentially discover what a user's actions are. From this, higher levels of security could be breached.

### Observed examples

- **REFERENCE** CVE-2022-27818 · **DESCRIPTION** A hotkey daemon written in Rust creates a domain socket file underneath /tmp, which is accessible by any user. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-27818
- **REFERENCE** CVE-2021-41989 · **DESCRIPTION** analytic platform's repair functionality uses the %TEMP% folder of a user while running with higher privileges · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-41989
- **REFERENCE** CVE-2021-21290 · **DESCRIPTION** A Java-based application for a rapid-development framework uses File.createTempFile() to create a random temporary file with insecure default permissions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-21290

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Many contemporary languages have functions which properly handle this condition. Older C temp file functions are especially susceptible.
- **PHASE** Implementation · **DESCRIPTION** Try to store sensitive tempfiles in a directory which is not world readable -- i.e., per-user directories.
- **PHASE** Implementation · **DESCRIPTION** Avoid using vulnerable temp file functions.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:668:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Guessed or visible temporary file
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO15-C · **ENTRY NAME** Ensure that file operations are performed in a secure directory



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
