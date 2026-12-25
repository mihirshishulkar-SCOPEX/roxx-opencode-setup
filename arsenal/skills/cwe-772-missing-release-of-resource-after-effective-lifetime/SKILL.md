---
name: cwe-772-missing-release-of-resource-after-effective-lifetime
description: "CWE-772 — Missing Release of Resource after Effective Lifetime. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-772 — Missing Release of Resource after Effective Lifetime

**ID:** CWE-772  ·  **Category:** cwe  ·  **Tags:** cwe, base, release, resource, after, effective, lifetime

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not release a resource after its effective lifetime has ended, i.e., after the resource is no longer needed.

## Where it shows up

**Applicable platforms**

- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (CPU) · **NOTE** An attacker that can influence the allocation of resources that are not properly released could deplete the available resource pool and prevent all other processes from accessing the same type of resource. Frequently-affected resources include memory, CPU, disk space, power or battery, etc.

### Observed examples

- **REFERENCE** CVE-2007-0897 · **DESCRIPTION** Chain: anti-virus product encounters a malformed file but returns from a function without closing a file descriptor (CWE-775) leading to file descriptor consumption (CWE-400) and failed scans. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-0897
- **REFERENCE** CVE-2001-0830 · **DESCRIPTION** Sockets not properly closed when attacker repeatedly connects and disconnects from server. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0830
- **REFERENCE** CVE-1999-1127 · **DESCRIPTION** Does not shut down named pipe connections if malformed data is sent. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1127
- **REFERENCE** CVE-2009-2858 · **DESCRIPTION** Chain: memory leak (CWE-404) leads to resource exhaustion. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2858
- **REFERENCE** CVE-2009-2054 · **DESCRIPTION** Product allows e

## Remediation

- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, languages such as Java, Ruby, and Lisp perform automatic garbage collection that releases memory for objects that have been deallocated.
- **PHASE** Implementation · **DESCRIPTION** It is good practice to be responsible for freeing all resources you allocate and to be consistent with how and where you free resources in a function. If you allocate resources that you intend to free upon completion of the function, you must be sure to free the resources at all exit points for that function including error conditions.
- **PHASE** Operation Architecture and Design · **STRATEGY** Resource Limitation · **DESCRIPTION** Use resource-limiting settings provided by the operating system or environment. For example, when managing system resources in POSIX, setrlimit() can be used to set limits for certain types of resources, and getrlimit() can determine how many resources are available. However, these functions are not available on all operating systems. When the current levels get close to the maximum that is defined for the application (see CWE-770), then limit the allocation of further resources to privileged users; alternately, begin releasing resources for less-privileged users. While this mitigation may protect the system from attack, it will not necessarily stop attackers f

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:404:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:404:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:404:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:404:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 469

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO42-C · **ENTRY NAME** Close files when they are no longer needed · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM31-C · **ENTRY NAME** Free dynamically allocated memory when no longer needed · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** OMG ASCSM · **ENTRY ID** ASCSM-CWE-772
- **TAXONOMY NAME** OMG ASCRM · **ENTRY ID** ASCRM-CWE-772
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP14 · **ENTRY NAME** Failure to Release Resource

## Notes

::TYPE:Maintenance:NOTE:Resource exhaustion (CWE-400) is currently treated as a weakness, although it is more like a category of weaknesses that all have the same type of consequence. While this entry treats CWE-400 as a parent in view 1000, the relationship is probably more appropriately described as a chain.::TYPE:Theoretical:NOTE:Vulnerability theory is largely about how behaviors and resources interact. Resource exhaustion can be regarded as either a consequence or an attack, depending on the perspective. This entry is an attempt to reflect one of the underlying weaknesses that enable these attacks (or consequences) to take place.::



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
