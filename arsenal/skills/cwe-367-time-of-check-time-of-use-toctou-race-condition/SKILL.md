---
name: cwe-367-time-of-check-time-of-use-toctou-race-condition
description: "CWE-367 — Time-of-check Time-of-use (TOCTOU) Race Condition. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-367 — Time-of-check Time-of-use (TOCTOU) Race Condition

**ID:** CWE-367  ·  **Category:** cwe  ·  **Tags:** cwe, base, time, check, toctou, race, condition

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product checks the state of a resource before using that resource, but the resource's state can change between the check and the use in a way that invalidates the results of the check.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This weakness can be security-relevant when an attacker can influence the state of the resource between check and use. This can happen with shared resources such as files, memory, or even variables in multithreaded programs.

**Affected resources**

- File or Directory

**Alternate terms**

- **TERM** TOCTTOU · **DESCRIPTION** The TOCTTOU acronym expands to Time Of Check To Time Of Use.
- **TERM** TOCCTOU · **DESCRIPTION** The TOCCTOU acronym is most likely a typo of TOCTTOU, but it has been used in some influential documents, so the typo is repeated fairly frequently.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Alter Execution Logic · **IMPACT** Unexpected State · **NOTE** The attacker can gain access to otherwise unauthorized resources.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Modify Application Data · **IMPACT** Modify Files or Directories · **IMPACT** Modify Memory · **IMPACT** Other · **NOTE** Race conditions such as this kind may be employed to gain read or write access to resources which are not normally readable or writable by the user in question.
- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Other · **NOTE** The resource in question, or other resources (through the corrupted one), may be changed in undesirable ways by a malicious user.
- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** If a file or other resource is written in this method, as opposed to in a valid way, logging of the activity may not occur.
- **SCOPE** Non-Repudiation · **SCOPE** Other · **IMPACT** Other · **NOTE** In some cases it may be possible to delete files a malicious user might not otherwise have access to, such as log files.
- **SCOPE** Other · **IMPACT** Unexpected State · **NOTE** The product may perform invalid ac

### Observed examples

- **REFERENCE** CVE-2015-1743 · **DESCRIPTION** TOCTOU in sandbox process allows installation of untrusted browser add-ons by replacing a file after it has been verified, but before it is executed · **LINK** https://www.cve.org/CVERecord?id=CVE-2015-1743
- **REFERENCE** CVE-2003-0813 · **DESCRIPTION** Chain: A multi-threaded race condition (CWE-367) allows attackers to cause two threads to process the same RPC request, which causes a use-after-free (CWE-416) in one thread · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0813
- **REFERENCE** CVE-2004-0594 · **DESCRIPTION** PHP flaw allows remote attackers to execute arbitrary code by aborting execution before the initialization of key data structures is complete. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0594
- **REFERENCE** CVE-2008-2958 · **DESCRIPTION** Chain: time-of-check time-of-use (TOCTOU) race condition in program 

## Remediation

- **PHASE** Implementation · **DESCRIPTION** The most basic advice for TOCTOU vulnerabilities is to not perform a check before the use. This does not resolve the underlying issue of the execution of a function on a resource whose state and identity cannot be assured, but it does help to limit the false sense of security given by the check.
- **PHASE** Implementation · **DESCRIPTION** When the file being altered is owned by the current user and group, set the effective gid and uid to that of the current user and group when executing this statement.
- **PHASE** Architecture and Design · **DESCRIPTION** Limit the interleaving of operations on files from multiple processes.
- **PHASE** Implementation Architecture and Design · **DESCRIPTION** If you cannot perform operations atomically and you must share access to the resource between multiple processes or threads, then try to limit the amount of time (CPU cycles) between the check and use of the resource. This will not fix the problem, but it could make it more difficult for an attack to succeed.
- **PHASE** Implementation · **DESCRIPTION** Recheck the resource after the use call to verify that the action was taken appropriately.
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that some environmental locking mechanism can be used to protect resources effectively.
- **PHASE** Implementation · **DESCRIPTION** Ensure that locking occurs before the check, as opposed to afterwards, such that the resource, as checked, is t

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:362:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:362:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 27 29

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Time-of-check Time-of-use race condition
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** File Access Race Conditions: TOCTOU
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Time of check, time of use race condition
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Race condition in switch
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO01-C · **ENTRY NAME** Be careful using functions that use file names for identification
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP20 · **ENTRY NAME** Race Condition Window

## Notes

::TYPE:Relationship:NOTE:TOCTOU issues do not always involve symlinks, and not every symlink issue is a TOCTOU problem.::TYPE:Research Gap:NOTE:Non-symlink TOCTOU issues are not reported frequently, but they are likely to occur in code that attempts to be secure.::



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
