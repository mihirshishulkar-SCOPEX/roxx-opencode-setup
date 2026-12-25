---
name: cwe-1325-improperly-controlled-sequential-memory-allocation
description: "CWE-1325 — Improperly Controlled Sequential Memory Allocation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1325 — Improperly Controlled Sequential Memory Allocation

**ID:** CWE-1325  ·  **Category:** cwe  ·  **Tags:** cwe, base, improperly, controlled, sequential, memory, allocation

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product manages a group of objects or resources and performs a separate memory allocation for each object, but it does not properly limit the total amount of memory that is consumed by all of the combined objects.

### Extended description

While the product might limit the amount of memory that is allocated in a single operation for a single object (such as a malloc of an array), if an attacker can cause multiple objects to be allocated in separate operations, then this might cause higher total memory consumption than the developer intended, leading to a denial of service.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Stack Exhaustion · **DESCRIPTION** When a weakness allocates excessive memory on the stack, it is often described as stack exhaustion, which is a technical impact of the weakness. This technical impact is often encountered as a consequence of CWE-789 and/or CWE-1325.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Memory) · **NOTE** Not controlling memory allocation can result in a request for too much system memory, possibly leading to a crash of the application due to out-of-memory conditions, or the consumption of a large amount of memory on the system.

### Observed examples

- **REFERENCE** CVE-2020-36049 · **DESCRIPTION** JavaScript-based packet decoder uses concatenation of many small strings, causing out-of-memory (OOM) condition · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-36049
- **REFERENCE** CVE-2019-20176 · **DESCRIPTION** Product allocates a new buffer on the stack for each file in a directory, allowing stack exhaustion · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-20176
- **REFERENCE** CVE-2013-1591 · **DESCRIPTION** Chain: an integer overflow (CWE-190) in the image size calculation causes an infinite loop (CWE-835) which sequentially allocates buffers without limits (CWE-1325) until the stack is full. · **LINK** https://www.cve.org/CVERecord?id=CVE-2013-1591

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Ensure multiple allocations of the same kind of object are properly tracked - possibly across multiple sessions, requests, or messages. Define an appropriate strategy for handling requests that exceed the limit, and consider supporting a configuration option so that the administrator can extend the amount of memory to be used if necessary.
- **PHASE** Operation · **DESCRIPTION** Run the program using system-provided resource limits for memory. This might still cause the program to crash or exit, but the impact to the rest of the system will be minimized.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:770:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:789:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:476:VIEW ID:1000

**Related attack patterns (CAPEC):** 130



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
