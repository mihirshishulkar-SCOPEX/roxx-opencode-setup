---
name: cwe-61-unix-symbolic-link-symlink-following
description: "CWE-61 — UNIX Symbolic Link (Symlink) Following. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-61 — UNIX Symbolic Link (Symlink) Following

**ID:** CWE-61  ·  **Category:** cwe  ·  **Tags:** cwe, compound, unix, symbolic, link, symlink, following

**Abstraction:** Compound · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product, when opening a file or directory, does not sufficiently account for when the file is a symbolic link that resolves to a target outside of the intended control sphere. This could allow an attacker to cause the product to operate on unauthorized files.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** These are typically reported for temporary files or privileged programs.

**Functional areas**

- File Processing

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** Symlink following
- **TERM** symlink vulnerability

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **NOTE** A product that allows a symbolic link (symlink) as part of a path - whether in internal code or through user input - can allow an attacker to spoof the symbolic link and traverse the file system to unintended locations or access arbitrary files. An attacker could read, write, or /corrupt a file that they originally did not have permissions to access directly.

### Observed examples

- **REFERENCE** CVE-1999-1386 · **DESCRIPTION** Some versions of Perl follow symbolic links when running with the -e option, which allows local users to overwrite arbitrary files via a symlink attack. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1386
- **REFERENCE** CVE-2000-1178 · **DESCRIPTION** Text editor follows symbolic links when creating a rescue copy during an abnormal exit, which allows local users to overwrite the files of other users. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1178
- **REFERENCE** CVE-2004-0217 · **DESCRIPTION** Antivirus update allows local users to create or append to arbitrary files via a symlink attack on a logfile. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0217
- **REFERENCE** CVE-2003-0517 · **DESCRIPTION** Symlink attack allows local users to overwrite files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0517
- **REF

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Symbolic link attacks often occur when a program creates a tmp directory that stores files/links. Access to the directory should be restricted to the program as to prevent attackers from manipulating the files.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Follow the principle of least privilege when assigning access rights to entities in a software system. Denying access to a file can prevent an attacker from replacing that file with a link to a sensitive file. Ensure good compartmentalization in the system to provide protected areas that can be trusted.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:59:VIEW ID:1000:ORDINAL:Primary NATURE:Requires:CWE ID:362:VIEW ID:1000 NATURE:Requires:CWE ID:340:VIEW ID:1000 NATURE:Requires:CWE ID:386:VIEW ID:1000 NATURE:Requires:CWE ID:732:VIEW ID:1000

**Related attack patterns (CAPEC):** 27

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** UNIX symbolic link following

## Notes

::TYPE:Research Gap:NOTE:Symlink vulnerabilities are regularly found in C and shell programs, but all programming languages can have this problem. Even shell programs are probably under-reported. Second-order symlink vulnerabilities may exist in programs that invoke other programs that follow symlinks. They are rarely reported but are likely to be fairly common when process invocation is used [REF-493].::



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
