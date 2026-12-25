---
name: cwe-291-reliance-on-ip-address-for-authentication
description: "CWE-291 — Reliance on IP Address for Authentication. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-291 — Reliance on IP Address for Authentication

**ID:** CWE-291  ·  **Category:** cwe  ·  **Tags:** cwe, variant, reliance, address, authentication

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses an IP address for authentication.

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

- **SCOPE** Access Control · **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **IMPACT** Gain Privileges or Assume Identity · **NOTE** IP addresses can be easily spoofed. Malicious users can fake authentication information, impersonating any IP address. Attackers can forge the source IP address of the packets they send, but response packets will return to the forged IP address. To see the response packets, the attacker has to sniff the traffic between the victim machine and the forged IP address. In order to accomplish the required sniffing, attackers typically attempt to locate themselves on the same subnet as the victim machine, or to compromise an intermediary such as a router or proxy. Attackers may be able to circumvent this requirement by using source routing, but source routing is disabled across much of the Internet today.

### Observed examples

- **REFERENCE** CVE-2022-30319 · **DESCRIPTION** S-bus functionality in a home automation product performs access control using an IP allowlist, which can be bypassed by a forged IP address. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30319

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use other means of identity verification that cannot be simply spoofed. Possibilities include a username/password or certificate. While IP address verification can be a useful part of an authentication scheme, but it should not be the single factor required for authentication.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:290:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:923:VIEW ID:1000

**Related attack patterns (CAPEC):** 4

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Trusting self-reported IP address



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
