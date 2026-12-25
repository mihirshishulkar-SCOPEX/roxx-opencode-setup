---
name: cwe-73-external-control-of-file-name-or-path
description: "CWE-73 — External Control of File Name or Path. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-73 — External Control of File Name or Path

**ID:** CWE-73  ·  **Category:** cwe  ·  **Tags:** cwe, base, external, control, file, name, path

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product allows user input to control or influence paths or file names that are used in filesystem operations.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Unix · **OPERATING SYSTEM PREVALENCE** Often
- **OPERATING SYSTEM CLASS** Windows · **OPERATING SYSTEM PREVALENCE** Often
- **OPERATING SYSTEM CLASS** macOS · **OPERATING SYSTEM PREVALENCE** Often

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** Path manipulation errors occur when the following two conditions are met: An attacker can specify a path used in an operation on the filesystem. By specifying the resource, the attacker gains a capability that would not otherwise be permitted.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** The external control or influence of filenames can often be detected using automated static analysis that models data flow within the product. Automated static analysis might not be able to recognize when proper input validation is being performed, leading to false positives - i.e., warnings that do not have any security consequences or require any code changes.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **NOTE** The application can operate on unexpected files, such as system files or configuration files. Confidentiality is violated when the targeted filename is not directly readable by the attacker.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **IMPACT** Modify Files or Directories · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** The application can operate on unexpected files. This may violate integrity if the filename is written to, or if the filename is for a program or other form of executable code.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** The application can operate on unexpected files. Availability can be violated if the attacker specifies an unexpected file that the application modifies. Availability can also be affected if the attacker specifies a filename for a large file, or points to a special device or a file that does not have the format that the application expects.

### Observed examples

- **REFERENCE** CVE-2022-45918 · **DESCRIPTION** Chain: a learning management tool debugger uses external input to locate previous session logs (CWE-73) and does not properly validate the given path (CWE-20), allowing for filesystem path traversal using ../ sequences (CWE-24) · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-45918
- **REFERENCE** CVE-2008-5748 · **DESCRIPTION** Chain: external control of values for user's desired language and theme enables path traversal. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-5748
- **REFERENCE** CVE-2008-5764 · **DESCRIPTION** Chain: external control of user's target language enables remote file inclusion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-5764

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** When the set of filenames is limited or known, create a mapping from a set of fixed input values (such as numeric IDs) to the actual filenames, and reject all other inputs. For example, ID 1 could map to inbox.txt and ID 2 could map to profile.txt. Features such as the ESAPI AccessReferenceMap provide this capability.
- **PHASE** Architecture and Design Operation · **DESCRIPTION** Run your code in a jail or similar sandbox environment that enforces strict boundaries between the process and the operating system. This may effectively restrict all access to files within a particular directory. Examples include the Unix chroot jail and AppArmor. In general, managed code may provide some protection. This may not be a feasible solution, and it only limits the impact to the operating system; the rest of your application may still be subject to compromise. Be careful to avoid CWE-243 and other weaknesses related to jails.
- **PHASE** Architecture and Design · **DESCRIPTION** For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side, in order to avoid CWE-602. Attackers can bypass the client-side checks by modifying values after the checks have been performed, or by changing the client to remove the client-side checks entirely. Then, these modified values would be submitted to the server.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assu

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:642:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:610:VIEW ID:1000 NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary NATURE:CanPrecede:CWE ID:22:VIEW ID:1000 NATURE:CanPrecede:CWE ID:41:VIEW ID:1000 NATURE:CanPrecede:CWE ID:98:VIEW ID:1000 NATURE:CanPrecede:CWE ID:434:VIEW ID:1000 NATURE:CanPrecede:CWE ID:59:VIEW ID:1000

**Related attack patterns (CAPEC):** 13 267 64 72 76 78 79 80

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Path Manipulation
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP16 · **ENTRY NAME** Path Traversal

## Notes

::TYPE:Maintenance:NOTE:CWE-114 is a Class, but it is listed a child of CWE-73 in view 1000. This suggests some abstraction problems that should be resolved in future versions.::TYPE:Relationship:NOTE:The external control of filenames can be the primary link in chains with other file-related weaknesses, as seen in the CanPrecede relationships. This is because software systems use files for many different purposes: to execute programs, load code libraries, to store application data, to store configuration settings, record temporary data, act as signals or semaphores to other processes, etc. However, those weaknesses do not always require external control. For example, link-following weaknesses (CWE-59) often involve pathnames that are not controllable by the attacker at all. The external co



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
