---
name: cwe-412-unrestricted-externally-accessible-lock
description: "CWE-412 — Unrestricted Externally Accessible Lock. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-412 — Unrestricted Externally Accessible Lock

**ID:** CWE-412  ·  **Category:** cwe  ·  **Tags:** cwe, base, unrestricted, externally, accessible, lock

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product properly checks for the existence of a lock, but the lock can be externally controlled or influenced by an actor that is outside of the intended sphere of control.

### Extended description

This prevents the product from acting on associated resources or performing other behaviors that are controlled by the presence of the lock. Relevant locks might include an exclusive lock or mutex, or modifying a shared resource that is treated as a lock. If the lock can be held for an indefinite period of time, then the denial of service could be permanent.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Detection methods

- **METHOD** White Box · **DESCRIPTION** Automated code analysis techniques might not be able to reliably detect this weakness, since the application's behavior and general security model dictate which resource locks are critical. Interpretation of the weakness might require knowledge of the environment, e.g. if the existence of a file is used as a lock, but the file is created in a world-writable directory.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** When an attacker can control a lock, the program may wait indefinitely until the attacker releases the lock, causing a denial of service to other users of the program. This is especially problematic if there is a blocking operation on the lock.

### Observed examples

- **REFERENCE** CVE-2001-0682 · **DESCRIPTION** Program can not execute when attacker obtains a mutex. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0682
- **REFERENCE** CVE-2002-1914 · **DESCRIPTION** Program can not execute when attacker obtains a lock on a critical output file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1914
- **REFERENCE** CVE-2002-1915 · **DESCRIPTION** Program can not execute when attacker obtains a lock on a critical output file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1915
- **REFERENCE** CVE-2002-0051 · **DESCRIPTION** Critical file can be opened with exclusive read access by user, preventing application of security policy. Possibly related to improper permissions, large-window race condition. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0051
- **REFERENCE** CVE-2000-0338 · **DESCRIPTION** Chain: predictable file names used 

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Use any access control that is offered by the functionality that is offering the lock.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Use unpredictable names or identifiers for the locks. This might not always be possible or feasible.
- **PHASE** Architecture and Design · **DESCRIPTION** Consider modifying your code to use non-blocking synchronization methods.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:667:VIEW ID:1000:ORDINAL:Primary NATURE:CanAlsoBe:CWE ID:410:VIEW ID:1000

**Related attack patterns (CAPEC):** 25

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unrestricted Critical Resource Lock
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Deadlock
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** LCK00-J · **ENTRY NAME** Use private final lock objects to synchronize classes that may interact with untrusted code
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** LCK07-J · **ENTRY NAME** Av

## Notes

::TYPE:Relationship:NOTE:This overlaps Insufficient Resource Pool when the pool is of size 1. It can also be resultant from race conditions, although the timing window could be quite large in some cases.::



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
