---
name: cwe-294-authentication-bypass-by-capture-replay
description: "CWE-294 — Authentication Bypass by Capture-replay. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-294 — Authentication Bypass by Capture-replay

**ID:** CWE-294  ·  **Category:** cwe  ·  **Tags:** cwe, base, authentication, bypass, capture, replay

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

A capture-replay flaw exists when the design of the product makes it possible for a malicious user to sniff network traffic and bypass authentication by replaying it to the server in question to the same effect as the original message (or with minor changes).

### Extended description

Capture-replay attacks are common and can be difficult to defeat without cryptography. They are a subset of network injection attacks that rely on observing previously-sent valid commands, then changing them slightly if necessary and resending the same commands to the server.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Messages sent with a capture-relay attack allow access to resources which are not otherwise accessible without proper authentication.

### Observed examples

- **REFERENCE** CVE-2005-3435 · **DESCRIPTION** product authentication succeeds if user-provided MD5 hash matches the hash in its database; this can be subjected to replay attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3435
- **REFERENCE** CVE-2007-4961 · **DESCRIPTION** Chain: cleartext transmission of the MD5 hash of password (CWE-319) enables attacks against a server that is susceptible to replay (CWE-294). · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4961

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Utilize some sequence or time stamping functionality along with a checksum which takes this into account in order to ensure that messages can be parsed only once.
- **PHASE** Architecture and Design · **DESCRIPTION** Since any attacker who can listen to traffic can see sequence numbers, it is necessary to sign messages with some kind of cryptography to ensure that sequence numbers are not simply doctored along with content.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:287:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 102 509 555 561 60 644 645 652 701 94

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Authentication bypass by replay
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Capture-replay

## Notes

::TYPE:Research Gap:NOTE:This is an attack-oriented CWE entry. Research is needed to determine which weaknesses enable capture-replay attacks to succeed.::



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
