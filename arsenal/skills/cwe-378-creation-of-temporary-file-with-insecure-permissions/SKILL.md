---
name: cwe-378-creation-of-temporary-file-with-insecure-permissions
description: "CWE-378 — Creation of Temporary File With Insecure Permissions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-378 — Creation of Temporary File With Insecure Permissions

**ID:** CWE-378  ·  **Category:** cwe  ·  **Tags:** cwe, base, creation, temporary, file, insecure, permissions

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

Opening temporary files without appropriate measures or controls can leave the file, its contents and any function that it impacts vulnerable to attack.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** If the temporary file can be read by the attacker, sensitive information may be in that file which could be revealed.
- **SCOPE** Authorization · **SCOPE** Other · **IMPACT** Other · **NOTE** If that file can be written to by the attacker, the file might be moved into a place to which the attacker does not have access. This will allow the attacker to gain selective resource access-control privileges.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** Depending on the data stored in the temporary file, there is the potential for an attacker to gain an additional input vector which is trusted as non-malicious. It may be possible to make arbitrary changes to data structures, user information, or even process ownership.

### Observed examples

- **REFERENCE** CVE-2022-24823 · **DESCRIPTION** A network application framework uses the Java function createTempFile(), which will create a file that is readable by other local users of the system · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-24823
- **REFERENCE** CVE-2022-41954 · **DESCRIPTION** A library uses the Java File.createTempFile() method which creates a file with -rw-r--r-- default permissions on Unix-like operating systems · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-41954

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Many contemporary languages have functions which properly handle this condition. Older C temp file functions are especially susceptible.
- **PHASE** Implementation · **DESCRIPTION** Ensure that you use proper file permissions. This can be achieved by using a safe temp file function. Temporary files should be writable and readable only by the process that owns the file.
- **PHASE** Implementation · **DESCRIPTION** Randomize temporary file names. This can also be achieved by using a safe temp-file function. This will ensure that temporary files will not be created in predictable places.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:732:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Improper temp file opening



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
