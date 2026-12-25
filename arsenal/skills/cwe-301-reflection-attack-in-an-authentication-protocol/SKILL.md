---
name: cwe-301-reflection-attack-in-an-authentication-protocol
description: "CWE-301 — Reflection Attack in an Authentication Protocol. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-301 — Reflection Attack in an Authentication Protocol

**ID:** CWE-301  ·  **Category:** cwe  ·  **Tags:** cwe, base, reflection, attack, authentication, protocol

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

Simple authentication protocols are subject to reflection attacks if a malicious user can use the target machine to impersonate a trusted user.

### Extended description

A mutual authentication protocol requires each party to respond to a random challenge by the other party by encrypting it with a pre-shared key. Often, however, such protocols employ the same pre-shared key for communication with a number of different entities. A malicious user or an attacker can easily compromise this protocol without possessing the correct key by employing a reflection attack on the protocol. Reflection attacks capitalize on mutual authentication schemes in order to trick the target into revealing the secret shared between it and another valid user. In a basic mutual-authentication scheme, a secret is known to both the valid user and the server; this allows them to authenticate. In order that they may verify this shared secret without sending it plainly over the wire, they utilize a Diffie-Hellman-style scheme in which they each pick a value, then request the hash of that value as keyed by the shared secret. In a reflection attack, the attacker claims to be a valid user and requests the hash of a random value from the server. When the server returns this value and requests its own value to be hashed, the attacker opens another connection to the server. This time,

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

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** The primary result of reflection attacks is successful authentication with a target machine -- as an impersonated user.

### Observed examples

- **REFERENCE** CVE-2024-11022 · **DESCRIPTION** web server includes the nonce in its challenge/response mechanism, allowing a replay attack · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-11022
- **REFERENCE** CVE-2005-3435 · **DESCRIPTION** product authentication succeeds if user-provided MD5 hash matches the hash in its database; this can be subjected to replay attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3435

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use different keys for the initiator and responder or of a different type of challenge for the initiator and responder.
- **PHASE** Architecture and Design · **DESCRIPTION** Let the initiator prove its identity before proceeding.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:327:VIEW ID:1000

**Related attack patterns (CAPEC):** 90

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Reflection attack in an auth protocol
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A7 · **ENTRY NAME** Broken Authentication and Session Management · **MAPPING FIT** CWE More Specific

## Notes

::TYPE:Research Gap:NOTE:By emphasizing a Reflection Attack, this entry is more attack-focused and could be better expressed in ways that reflect the underlying weakness(es) that enable the attack to succeed.::TYPE:Maintenance:NOTE:The term reflection is used in multiple ways within CWE and the community, so its usage should be reviewed.::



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
