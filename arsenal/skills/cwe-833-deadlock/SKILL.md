---
name: cwe-833-deadlock
description: "CWE-833 — Deadlock. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-833 — Deadlock

**ID:** CWE-833  ·  **Category:** cwe  ·  **Tags:** cwe, base, deadlock

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product contains multiple threads or executable segments that are waiting for each other to release a necessary lock, resulting in deadlock.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** Each thread of execution will hang and prevent tasks from completing. In some cases, CPU consumption may occur if a lock check occurs in a tight loop.

### Observed examples

- **REFERENCE** CVE-1999-1476 · **DESCRIPTION** A bug in some Intel Pentium processors allow DoS (hang) via an invalid CMPXCHG8B instruction, causing a deadlock · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1476
- **REFERENCE** CVE-2009-2857 · **DESCRIPTION** OS deadlock · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2857
- **REFERENCE** CVE-2009-1961 · **DESCRIPTION** OS deadlock involving 3 separate functions · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1961
- **REFERENCE** CVE-2009-2699 · **DESCRIPTION** deadlock in library · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-2699
- **REFERENCE** CVE-2009-4272 · **DESCRIPTION** deadlock triggered by packets that force collisions in a routing table · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-4272
- **REFERENCE** CVE-2002-1850 · **DESCRIPTION** read/write deadlock between web server and script · **LINK** ht

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:667:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:662:VIEW ID:1305:ORDINAL:Primary

**Related attack patterns (CAPEC):** 25

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** LCK08-J · **ENTRY NAME** Ensure actively held locks are released on exceptional conditions
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0026 · **ENTRY NAME** Prevent Deadlocks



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
