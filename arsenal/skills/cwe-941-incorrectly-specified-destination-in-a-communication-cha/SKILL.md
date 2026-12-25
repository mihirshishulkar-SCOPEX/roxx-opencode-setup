---
name: cwe-941-incorrectly-specified-destination-in-a-communication-cha
description: "CWE-941 — Incorrectly Specified Destination in a Communication Channel. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-941 — Incorrectly Specified Destination in a Communication Channel

**ID:** CWE-941  ·  **Category:** cwe  ·  **Tags:** cwe, base, incorrectly, specified, destination, communication, channel

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product creates a communication channel to initiate an outgoing request to an actor, but it does not correctly specify the intended destination for that actor.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** System Configuration · **NOTE** While the most common occurrence is likely due to misconfiguration by an administrator, this can be resultant from other weaknesses.
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Varies by Context · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker at the destination may be able to spoof trusted servers to steal data or cause a denial of service. The attacker can access any functionality that is inadvertently accessible to the source. If the product allows an attacker to control/specify the destination, then the attacker can cause it to connect to an untrusted or malicious destination. For example, because UDP is a connectionless protocol, UDP packets can be spoofed by specifying a false source address in the packet; when the server receives the packet and sends a reply, it will specify a destination by using the source of the incoming packet - i.e., the false source. The server can then be tricked into sending traffic to the wrong host, which is effective for hiding the real source of an attack and for conducting a distributed denial of service (DDoS). As another example, server-side request forgery (SSRF) and XML External Entity (XXE) can be used to trick a server into making outgoing requests to hosts that cannot be directly accessed by t

### Observed examples

- **REFERENCE** CVE-2013-5211 · **DESCRIPTION** composite: NTP feature generates large responses (high amplification factor) with spoofed UDP source addresses. · **LINK** https://www.cve.org/CVERecord?id=CVE-2013-5211
- **REFERENCE** CVE-1999-0513 · **DESCRIPTION** Classic Smurf attack, using spoofed ICMP packets to broadcast addresses. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0513
- **REFERENCE** CVE-1999-1379 · **DESCRIPTION** DNS query with spoofed source address causes more traffic to be returned to spoofed address than was sent by the attacker. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1379

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:923:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:406:VIEW ID:1000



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
