---
name: cwe-1384-improper-handling-of-physical-or-environmental-conditio
description: "CWE-1384 — Improper Handling of Physical or Environmental Conditions. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1384 — Improper Handling of Physical or Environmental Conditions

**ID:** CWE-1384  ·  **Category:** cwe  ·  **Tags:** cwe, class, handling, physical, environmental, conditions

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not properly handle unexpected physical or environmental conditions that occur naturally or are artificially induced.

## Where it shows up

**Applicable platforms**

- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Hardware products are typically only guaranteed to behave correctly within certain physical limits or environmental conditions. Such products cannot necessarily control the physical or external conditions to which they are subjected. However, the inability to handle such conditions can undermine a product's security.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** The product's design might not consider checking and handling extreme conditions.
- **PHASE** Manufacturing · **NOTE** For hardware manufacturing, sub-par components might be chosen that are not able to handle the expected environmental conditions.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Varies by Context · **IMPACT** Unexpected State · **NOTE** Consequences of this weakness are highly dependent on the role of affected components within the larger product.

### Observed examples

- **REFERENCE** CVE-2019-17391 · **DESCRIPTION** Lack of anti-glitch protections allows an attacker to launch a physical attack to bypass the secure boot and read protected eFuses. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-17391

## Remediation

- **PHASE** Requirements · **DESCRIPTION** In requirements, be specific about expectations for how the product will perform when it exceeds physical and environmental boundary conditions, e.g., by shutting down.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Where possible, include independent components that can detect excess environmental conditions and have the capability to shut down the product.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Where possible, use shielding or other materials that can increase the adversary's workload and reduce the likelihood of being able to successfully trigger a security-related failure.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:703:VIEW ID:1000:ORDINAL:Primary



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
