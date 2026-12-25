---
name: cwe-1189-improper-isolation-of-shared-resources-on-system-on-a-c
description: "CWE-1189 — Improper Isolation of Shared Resources on System-on-a-Chip (SoC). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1189 — Improper Isolation of Shared Resources on System-on-a-Chip (SoC)

**ID:** CWE-1189  ·  **Category:** cwe  ·  **Tags:** cwe, base, isolation, shared, resources, system, chip

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The System-On-a-Chip (SoC) does not properly isolate shared resources between trusted and untrusted agents.

### Extended description

A System-On-a-Chip (SoC) has a lot of functionality, but it may have a limited number of pins or pads. A pin can only perform one function at a time. However, it can be configured to perform multiple different functions. This technique is called pin multiplexing. Similarly, several resources on the chip may be shared to multiplex and support different features or functions. When such resources are shared between trusted and untrusted agents, untrusted agents may be able to access the assets intended to be accessed only by the trusted agents.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Pre-silicon / post-silicon: Test access to shared systems resources (memory ranges, control registers, etc.) from untrusted software to verify that the assets are not incorrectly exposed to untrusted agents. Note that access to shared resources can be dynamically allowed or revoked based on system flows. Security testing should cover such dynamic shared resource allocation and access control modification flows. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** If resources being used by a trusted user are shared with an untrusted user, the untrusted user may be able to modify the functionality of the shared resource of the trusted user.
- **SCOPE** Integrity · **IMPACT** Quality Degradation · **NOTE** The functionality of the shared resource may be intentionally degraded.

### Observed examples

- **REFERENCE** CVE-2020-8698 · **DESCRIPTION** Processor has improper isolation of shared resources allowing for information disclosure. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8698
- **REFERENCE** CVE-2019-6260 · **DESCRIPTION** Baseboard Management Controller (BMC) device implements Advanced High-performance Bus (AHB) bridges that do not require authentication for arbitrary read and write access to the BMC's physical address space from the host, and possibly the network [REF-1138]. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-6260

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** When sharing resources, avoid mixing agents of varying trust levels. Untrusted agents should not share resources with trusted agents.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:653:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:668:VIEW ID:1000 NATURE:PeerOf:CWE ID:1331:VIEW ID:1000

**Related attack patterns (CAPEC):** 124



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
