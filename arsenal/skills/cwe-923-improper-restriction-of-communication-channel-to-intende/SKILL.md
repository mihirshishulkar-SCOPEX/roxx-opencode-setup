---
name: cwe-923-improper-restriction-of-communication-channel-to-intende
description: "CWE-923 — Improper Restriction of Communication Channel to Intended Endpoints. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-923 — Improper Restriction of Communication Channel to Intended Endpoints

**ID:** CWE-923  ·  **Category:** cwe  ·  **Tags:** cwe, class, restriction, communication, channel, intended, endpoints

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product establishes a communication channel to (or from) an endpoint for privileged or protected operations, but it does not properly ensure that it is communicating with the correct endpoint.

### Extended description

While this issue frequently involves authentication between network-based clients and servers, other types of communication channels and endpoints can have this weakness.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Attackers might be able to spoof the intended endpoint from a different system or process, thus gaining the same level of access as the intended endpoint. The attacker could gain all the privileges that were intended for the original endpoint.

### Observed examples

- **REFERENCE** CVE-2022-30319 · **DESCRIPTION** S-bus functionality in a home automation product performs access control using an IP allowlist, which can be bypassed by a forged IP address. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30319
- **REFERENCE** CVE-2022-22547 · **DESCRIPTION** A troubleshooting tool exposes a web server on a random port between 9000-65535 that could be used for information gathering · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-22547
- **REFERENCE** CVE-2022-4390 · **DESCRIPTION** A WAN interface on a router has firewall restrictions enabled for IPv4, but it does not for IPv6, which is enabled by default · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-4390
- **REFERENCE** CVE-2012-2292 · **DESCRIPTION** Product has a Silverlight cross-domain policy that does not restrict access to another application, which allows remote attackers to bypa

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:284:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 161 481 501 697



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
