---
name: cwe-925-improper-verification-of-intent-by-broadcast-receiver
description: "CWE-925 — Improper Verification of Intent by Broadcast Receiver. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-925 — Improper Verification of Intent by Broadcast Receiver

**ID:** CWE-925  ·  **Category:** cwe  ·  **Tags:** cwe, variant, verification, intent, broadcast, receiver

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The Android application uses a Broadcast Receiver that receives an Intent but does not properly verify that the Intent came from an authorized source.

### Extended description

Certain types of Intents, identified by action string, can only be broadcast by the operating system itself, not by third-party applications. However, when an application registers to receive these implicit system intents, it is also registered to receive any explicit intents. While a malicious application cannot send an implicit system intent, it can send an explicit intent to the target application, which may assume that any received intent is a valid implicit system intent and not an explicit intent from another application.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design

**Alternate terms**

- **TERM** Intent Spoofing

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Another application can impersonate the operating system and cause the software to perform an unintended action.

### Observed examples

- **REFERENCE** CVE-2025-20972 · **DESCRIPTION** Mobile app store does not properly verify the intent by the broadcast receiver, allowing local attackers to write arbitrary files · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-20972
- **REFERENCE** CVE-2024-10576 · **DESCRIPTION** Mobile device has an application that exposes a broadcast received that allows local attackers to force a factory reset · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-10576

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Before acting on the Intent, check the Intent Action to make sure it matches the expected System action.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:940:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 499

## Notes

::TYPE:Maintenance:NOTE:This entry will be made more comprehensive in later CWE versions.::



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
