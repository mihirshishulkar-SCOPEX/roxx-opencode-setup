---
name: cwe-406-insufficient-control-of-network-message-volume-network-a
description: "CWE-406 — Insufficient Control of Network Message Volume (Network Amplification). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-406 — Insufficient Control of Network Message Volume (Network Amplification)

**ID:** CWE-406  ·  **Category:** cwe  ·  **Tags:** cwe, class, control, network, message, volume, amplification

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not sufficiently monitor or control transmitted network traffic volume, so that an actor can cause the product to transmit more traffic than should be allowed for that actor.

### Extended description

In the absence of a policy to restrict asymmetric resource consumption, the application or system cannot distinguish between legitimate transmissions and traffic intended to serve as an amplifying attack on target systems. Systems can often be configured to restrict the amount of traffic sent out on behalf of a client, based on the client's origin or access level. This is usually defined in a resource allocation policy. In the absence of a mechanism to keep track of transmissions, the system or application can be easily abused to transmit asymmetrically greater traffic than the request or client should be permitted to.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Operation
- **PHASE** Architecture and Design · **NOTE** If the application uses UDP, then it could potentially be subject to spoofing attacks that use the inherent weaknesses of UDP to perform traffic amplification, although this problem can exist in other protocols or contexts.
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

- **SCOPE** Availability · **IMPACT** DoS: Amplification · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** System resources can be quickly consumed leading to poor application performance or system crash. This may affect network performance and could be used to attack other systems and applications relying on network performance.

### Observed examples

- **REFERENCE** CVE-1999-0513 · **DESCRIPTION** Classic Smurf attack, using spoofed ICMP packets to broadcast addresses. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0513
- **REFERENCE** CVE-1999-1379 · **DESCRIPTION** DNS query with spoofed source address causes more traffic to be returned to spoofed address than was sent by the attacker. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1379
- **REFERENCE** CVE-2000-0041 · **DESCRIPTION** Large datagrams are sent in response to malformed datagrams. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0041
- **REFERENCE** CVE-1999-1066 · **DESCRIPTION** Game server sends a large amount. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1066
- **REFERENCE** CVE-2013-5211 · **DESCRIPTION** composite: NTP feature generates large responses (high amplification factor) with spoofed UDP source addresses. · **LINK** https://www.cv

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** An application must make network resources available to a client commensurate with the client's access level.
- **PHASE** Policy · **DESCRIPTION** Define a clear policy for network resource allocation and consumption.
- **PHASE** Implementation · **DESCRIPTION** An application must, at all times, keep track of network resources and meter their usage appropriately.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:405:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Network Amplification

## Notes

::TYPE:Relationship:NOTE:This can be resultant from weaknesses that simplify spoofing attacks.::TYPE:Theoretical:NOTE:Network amplification, when performed with spoofing, is normally a multi-channel attack from attacker (acting as user) to amplifier, and amplifier to victim.::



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
