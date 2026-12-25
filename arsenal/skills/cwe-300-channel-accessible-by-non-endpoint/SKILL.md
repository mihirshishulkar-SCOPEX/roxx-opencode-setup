---
name: cwe-300-channel-accessible-by-non-endpoint
description: "CWE-300 — Channel Accessible by Non-Endpoint. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-300 — Channel Accessible by Non-Endpoint

**ID:** CWE-300  ·  **Category:** cwe  ·  **Tags:** cwe, class, channel, accessible, endpoint

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not adequately verify the identity of actors at both ends of a communication channel, or does not adequately ensure the integrity of the channel, in a way that allows the channel to be accessed or influenced by an actor that is not an endpoint.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Alternate terms**

- **TERM** Adversary-in-the-Middle / AITM
- **TERM** Attacker-in-the-Middle / AITM
- **TERM** Man-in-the-Middle / MITM
- **TERM** Person-in-the-Middle / PITM
- **TERM** Monkey-in-the-Middle
- **TERM** Monster-in-the-Middle
- **TERM** Manipulator-in-the-Middle
- **TERM** On-path attack
- **TERM** Interception attack

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Some tools can act as proxy servers that allow the tester to intercept packets or messages, inspect them, and modify them before sending them to the destination in order to see if the modified packets are still accepted by the receiving component.
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Dynamic Application Security Testing (DAST) tools can be used to detect network traffic without encryption and/or verification. The affected protocol may be subject to Adversary-in-the-Middle attacks. Some tools act as proxy servers that allow the tester to inspect and modify packets/messages to see if they are still accepted by the receiving component.
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **IMPACT** Gain Privileges or Assume Identity · **NOTE** There can be misplaced trust in the entity at the other end of the channel. An attacker can interpose between the communicating entities and masquerade as the original entity. In the absence of sufficient verification of identity, such an attacker can eavesdrop and potentially modify the communication between the original entities.

### Observed examples

- **REFERENCE** CVE-2014-1266 · **DESCRIPTION** Chain: incorrect goto in Apple SSL product bypasses certificate validation, allowing Adversary-in-the-Middle (AITM) attack (Apple goto fail bug). CWE-705 (Incorrect Control Flow Scoping) -> CWE-561 (Dead Code) -> CWE-295 (Improper Certificate Validation) -> CWE-393 (Return of Wrong Status Code) -> CWE-300 (Channel Accessible by Non-Endpoint). The code's whitespace indentation did not reflect the actual control flow (CWE-1114) and did not explicitly delimit the block (CWE-483), which could have made it more difficult for human code auditors to detect the vulnerability. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-1266

## Remediation

- **PHASE** Implementation · **DESCRIPTION** In order to establish secure communication between two parties, it is often important to adequately verify the identity of entities at each end of the communication channel. Always fully authenticate both ends of any communications channel.
- **PHASE** Architecture and Design · **DESCRIPTION** Adhere to the principle of complete mediation.
- **PHASE** Implementation · **DESCRIPTION** A certificate binds an identity to a cryptographic key to authenticate a communicating party. Often, the certificate takes the encrypted form of the hash of the identity of the subject, the public key, and information such as time of issue or expiration using the issuer's private key. The certificate can be validated by deciphering the certificate with the issuer's public key. See also X.509 certificate signature chains and the PGP certification structure.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:923:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 466 57 589 590 612 613 615 662 94

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Man-in-the-middle (MITM)
- **TAXONOMY NAME** WASC · **ENTRY ID** 32 · **ENTRY NAME** Routing Detour
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC06-J · **ENTRY NAME** Do not rely on the default automatic signature verification provided by URLClassLoader and java.util.jar

## Notes

::TYPE:Maintenance:NOTE:The summary identifies multiple distinct possibilities, suggesting that this is a category that must be broken into more specific weaknesses.::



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
