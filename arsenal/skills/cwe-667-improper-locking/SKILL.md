---
name: cwe-667-improper-locking
description: "CWE-667 — Improper Locking. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-667 — Improper Locking

**ID:** CWE-667  ·  **Category:** cwe  ·  **Tags:** cwe, class, locking

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly acquire or release a lock on a resource, leading to unexpected resource state changes and behaviors.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Locking is a type of synchronization behavior that ensures that multiple independently-operating processes or threads do not interfere with each other when accessing the same resource. All processes/threads are expected to follow the same steps for locking. If these steps are not followed precisely - or if no locking is done at all - then another process/thread could modify the shared resource in a way that is not visible or predictable to the original process.

**Modes of introduction**

- **PHASE** Architecture and Design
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

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **NOTE** Inconsistent locking discipline can lead to deadlock.
- **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Modify Application Data · **NOTE** This can lead to data or memory corruption.
- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** This can lead to unexpected resource state changes and behaviors.

### Observed examples

- **REFERENCE** CVE-2021-1782 · **DESCRIPTION** Chain: improper locking (CWE-667) leads to race condition (CWE-362), as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-1782
- **REFERENCE** CVE-2009-0935 · **DESCRIPTION** Attacker provides invalid address to a memory-reading function, causing a mutex to be unlocked twice · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-0935
- **REFERENCE** CVE-2010-4210 · **DESCRIPTION** function in OS kernel unlocks a mutex that was not previously locked, causing a panic or overwrite of arbitrary memory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2010-4210
- **REFERENCE** CVE-2008-4302 · **DESCRIPTION** Chain: OS kernel does not properly handle a failure of a function call (CWE-755), leading to an unlock of a resource that was not locked (CWE-832), with resultant crash. · **LINK** https://www.cve.org/CVER

## Remediation

- **PHASE** Implementation · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use industry standard APIs to implement locking mechanism.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:662:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1305:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 25 26 27

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** CON31-C · **ENTRY NAME** Do not destroy a mutex while it is locked · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS48-C · **ENTRY NAME** Do not unlock or destroy another POSIX thread's mutex · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** VNA00-J · **ENTRY NAME** Ensure visibility when accessing shared primitive variables
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** VNA02

## Notes

::TYPE:Maintenance:NOTE:Deeper research is necessary for synchronization and related mechanisms, including locks, mutexes, semaphores, and other mechanisms. Multiple entries are dependent on this research, which includes relationships to concurrency, race conditions, reentrant functions, etc. CWE-662 and its children - including CWE-667, CWE-820, CWE-821, and others - may need to be modified significantly, along with their relationships.::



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
