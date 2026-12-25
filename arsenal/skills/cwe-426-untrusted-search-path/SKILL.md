---
name: cwe-426-untrusted-search-path
description: "CWE-426 — Untrusted Search Path. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-426 — Untrusted Search Path

**ID:** CWE-426  ·  **Category:** cwe  ·  **Tags:** cwe, base, untrusted, search, path

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product searches for critical resources using an externally-supplied search path that can point to resources that are not under the product's direct control.

### Extended description

Some of the most common variants of untrusted search path are: In various UNIX and Linux-based systems, the PATH environment variable may be consulted to locate executable programs, and LD_PRELOAD may be used to locate a separate library. Programming languages may have their own paths for locating code, e.g. PERL5LIB in Perl. In various Microsoft-based systems, the PATH environment variable is consulted to locate a DLL, if the DLL is not found in other paths that appear earlier in the search order.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Program Invocation
- Code Libraries

**Affected resources**

- System Process

**Alternate terms**

- **TERM** Untrusted Path

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** Use monitoring tools that examine the software's process as it interacts with the operating system and the network. This technique is useful in cases when source code is unavailable, if the software was not developed by you, or if you want to verify that the build phase did not introduce any new weaknesses. Examples include debuggers that directly attach to the running process; system-call tracing utilities such as truss (Solaris) and strace (Linux); system activity monitors such as FileMon, RegMon, Process Monitor, and other Sysinternals utilities (Windows); and sniffers and protocol analyzers that monitor network traffic. Attach the monitor to the process and look for library functions and system calls that suggest when a search path is being used. One pattern is when the program performs multiple accesses of the same file but in different directories, with repeated failures until the proper filename is found. Library calls such as getenv() or their equivalent can be checked to see if any path-related variables are being accessed.
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as St

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** There is the potential for arbitrary code execution with privileges of the vulnerable program. If the product uses a search path to locate critical resources such as programs or libraries, then an attacker could modify that search path to point to a malicious program/library, which the targeted product would then execute.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** The program could be redirected to the wrong files, potentially triggering a crash or hang when the targeted file is too large or does not have the expected format.
- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **NOTE** The program could access unauthorized data and send the output of unauthorized files to the attacker.
- **SCOPE** Other · **IMPACT** Varies by Context · **NOTE** The problem extends to any type of critical resource that the product trusts. For example, the attacker could modify configuration in unexpected ways.

### Observed examples

- **REFERENCE** CVE-1999-1120 · **DESCRIPTION** Application relies on its PATH environment variable to find and execute program. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1120
- **REFERENCE** CVE-2008-1810 · **DESCRIPTION** Database application relies on its PATH environment variable to find and execute program. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-1810
- **REFERENCE** CVE-2007-2027 · **DESCRIPTION** Chain: untrusted search path enabling resultant format string by loading malicious internationalization messages. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-2027
- **REFERENCE** CVE-2008-3485 · **DESCRIPTION** Untrusted search path using malicious .EXE in Windows environment. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3485
- **REFERENCE** CVE-2008-2613 · **DESCRIPTION** setuid program allows compromise using path that finds and loads a malicious

## Remediation

- **PHASE** Architecture and Design Implementation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** Hard-code the search path to a set of known-safe values (such as system directories), or only allow them to be specified by the administrator in a configuration file. Do not allow these settings to be modified by an external party. Be careful to avoid related weaknesses such as CWE-426 and CWE-428.
- **PHASE** Implementation · **DESCRIPTION** When invoking other programs, specify those programs using fully-qualified pathnames. While this is an effective approach, code that uses fully-qualified pathnames might not be portable to other systems that do not use the same pathnames. The portability can be improved by locating the full-qualified paths in a centralized, easily-modifiable location within the source code, and having the code refer to these paths.
- **PHASE** Implementation · **DESCRIPTION** Remove or restrict all environment settings before invoking other programs. This includes the PATH environment variable, LD_LIBRARY_PATH, and other settings that identify the location of code libraries, and any application-specific search paths.
- **PHASE** Implementation · **DESCRIPTION** Check your search path before use and remove any elements that are likely to be unsafe, such as the current working directory or a temporary files directory.
- **PHASE** Implementation · **DESCRIPTION** Use other functions that require explicit paths. Making use of any of the other readily 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:642:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:668:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:673:VIEW ID:1000 NATURE:PeerOf:CWE ID:427:VIEW ID:1000 NATURE:PeerOf:CWE ID:428:VIEW ID:1000

**Related attack patterns (CAPEC):** 38

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Untrusted Search Path
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Relative path library search
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ENV03-C · **ENTRY NAME** Sanitize the environment when invoking external programs
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0013 · **ENTRY NAME** Secure Search Paths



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
