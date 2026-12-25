---
name: cwe-705-incorrect-control-flow-scoping
description: "CWE-705 — Incorrect Control Flow Scoping. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-705 — Incorrect Control Flow Scoping

**ID:** CWE-705  ·  **Category:** cwe  ·  **Tags:** cwe, class, incorrect, control, flow, scoping

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not properly return control flow to the proper location after it has completed a task or detected an unusual condition.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Alter Execution Logic · **IMPACT** Other

### Observed examples

- **REFERENCE** CVE-2023-21087 · **DESCRIPTION** Java code in a smartphone OS can encounter a boot loop due to an uncaught exception · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-21087
- **REFERENCE** CVE-2014-1266 · **DESCRIPTION** Chain: incorrect goto in Apple SSL product bypasses certificate validation, allowing Adversary-in-the-Middle (AITM) attack (Apple goto fail bug). CWE-705 (Incorrect Control Flow Scoping) -> CWE-561 (Dead Code) -> CWE-295 (Improper Certificate Validation) -> CWE-393 (Return of Wrong Status Code) -> CWE-300 (Channel Accessible by Non-Endpoint). The code's whitespace indentation did not reflect the actual control flow (CWE-1114) and did not explicitly delimit the block (CWE-483), which could have made it more difficult for human code auditors to detect the vulnerability. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-1266

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:691:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ENV32-C · **ENTRY NAME** All exit handlers must return normally · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** ERR04-C · **ENTRY NAME** Choose an appropriate termination strategy
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** THI05-J · **ENTRY NAME** Do not use Thread.stop() to terminate threads
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** ERR04-J · **ENTRY NAME** Do not complete abruptly from a finally bloc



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
