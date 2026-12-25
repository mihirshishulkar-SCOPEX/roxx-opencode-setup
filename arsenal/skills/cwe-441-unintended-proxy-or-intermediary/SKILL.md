---
name: cwe-441-unintended-proxy-or-intermediary
description: "CWE-441 — Unintended Proxy or Intermediary. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-441 — Unintended Proxy or Intermediary

**ID:** CWE-441  ·  **Category:** cwe  ·  **Tags:** cwe, class, unintended, proxy, intermediary

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product receives a request, message, or directive from an upstream component, but the product does not sufficiently preserve the original source of the request before forwarding the request to an external actor that is outside of the product's control sphere.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Architecture and Design · **NOTE** Since proxy functionality and message-forwarding often serve a legitimate purpose, this issue only becomes a vulnerability when: The product runs with different privileges or on a different system, or otherwise has different levels of access than the upstream component; The attacker is prevented from making the request directly to the target; and The attacker can create a request that the proxy does not explicitly intend to be forwarded on the behalf of the requester. Such a request might point to an unexpected hostname, port number, hardware IP, or service. Or, the request might be sent to an allowed service, but the request could contain disallowed directives, commands, or resources.

**Alternate terms**

- **TERM** Confused Deputy · **DESCRIPTION** This weakness is sometimes referred to as the Confused deputy problem, in which an attacker misuses the authority of one victim (the confused deputy) to use that victim's legitimate (restricted) capabilities to target another victim.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Non-Repudiation · **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Hide Activities · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Bypass Protection Mechanism · **NOTE** If an attacker cannot directly contact a target, but the product has access to the target, then the attacker can send a request to the product and have it be forwarded to the target. The source of this request would appear to be coming from the product's system, not the attacker's system, leading the product/system to act as a proxy or other intermediary between the upstream component and the external actor. As a result, the attacker can bypass access controls (such as firewalls) or hide the source of malicious requests, since the requests would not be coming directly from the attacker.

### Observed examples

- **REFERENCE** CVE-1999-0017 · **DESCRIPTION** FTP bounce attack. The design of the protocol allows an attacker to modify the PORT command to cause the FTP server to connect to other machines besides the attacker's. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0017
- **REFERENCE** CVE-1999-0168 · **DESCRIPTION** RPC portmapper could redirect service requests from an attacker to another entity, which thinks the requests came from the portmapper. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0168
- **REFERENCE** CVE-2005-0315 · **DESCRIPTION** FTP server does not ensure that the IP address in a PORT command is the same as the FTP user's session, allowing port scanning by proxy. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0315
- **REFERENCE** CVE-2002-1484 · **DESCRIPTION** Web server allows attackers to request a URL from another server, including other ports, whic

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Enforce the use of strong mutual authentication mechanism between the two parties.
- **PHASE** Architecture and Design · **DESCRIPTION** Whenever a product is an intermediary or proxy for transactions between two other components, the proxy core should not drop the identity of the initiator of the transaction. The immutability of the identity of the initiator must be maintained and should be forwarded all the way to the target.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:610:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:668:VIEW ID:1000

**Related attack patterns (CAPEC):** 219 465

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unintended proxy/intermediary
- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Proxied Trusted Channel
- **TAXONOMY NAME** WASC · **ENTRY ID** 32 · **ENTRY NAME** Routing Detour

## Notes

::TYPE:Relationship:NOTE:This weakness has a chaining relationship with CWE-668 (Exposure of Resource to Wrong Sphere) because the proxy effectively provides the attacker with access to the target's resources that the attacker cannot directly obtain.::TYPE:Maintenance:NOTE:This could possibly be considered as an emergent resource.::TYPE:Theoretical:NOTE:It could be argued that the confused deputy is a fundamental aspect of most vulnerabilities that require an active attacker. Even for common implementation issues such as buffer overflows, SQL injection, OS command injection, and path traversal, the vulnerable program already has the authorization to run code or access files. The vulnerability arises when the attacker causes the program to run unexpected code or access unexpected files.::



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
