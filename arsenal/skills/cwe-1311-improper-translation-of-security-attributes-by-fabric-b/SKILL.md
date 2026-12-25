---
name: cwe-1311-improper-translation-of-security-attributes-by-fabric-b
description: "CWE-1311 — Improper Translation of Security Attributes by Fabric Bridge. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1311 — Improper Translation of Security Attributes by Fabric Bridge

**ID:** CWE-1311  ·  **Category:** cwe  ·  **Tags:** cwe, base, translation, security, attributes, fabric, bridge

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The fabric bridge incorrectly translates security attributes from either trusted to untrusted or from untrusted to trusted when converting from one fabric protocol to another.

### Extended description

A weakness can arise if the bridge IP block, which translates the signals from the protocol used in the IP block endpoint to the protocol used by the central bus, does not properly translate the security attributes.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Verilog · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** VHDL · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- A bridge allows IP blocks supporting different fabric protocols to be integrated into the system. Fabric end-points or interfaces usually have dedicated signals to transport security attributes, such as HPROT signals in AHB, AxPROT signals in AXI, and MReqInfo and SRespInfo signals in OCP. The values on these signals are used to indicate the security attributes of the transaction. These include the immutable hardware identity of the controller initiating the transaction, privilege level, and type of transaction (e.g., read/write, cacheable/non-cacheable, posted/non-posted).

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Access Control · **IMPACT** Modify Memory · **IMPACT** Read Memory · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** The identity of the initiator could be translated from untrusted to trusted or vice-versa. This could result in access-control bypass, privilege escalation, or denial of service.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** The translation must map signals in such a way that untrusted agents cannot map to trusted agents or vice-versa.
- **PHASE** Implementation · **DESCRIPTION** Ensure that the translation maps signals in such a way that untrusted agents cannot map to trusted agents or vice-versa.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 1 180 233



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
