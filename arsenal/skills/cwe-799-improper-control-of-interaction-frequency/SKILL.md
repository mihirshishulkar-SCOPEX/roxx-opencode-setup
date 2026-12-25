---
name: cwe-799-improper-control-of-interaction-frequency
description: "CWE-799 — Improper Control of Interaction Frequency. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-799 — Improper Control of Interaction Frequency

**ID:** CWE-799  ·  **Category:** cwe  ·  **Tags:** cwe, class, control, interaction, frequency

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not properly limit the number or frequency of interactions that it has with an actor, such as the number of incoming requests.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation
- **PHASE** Operation

**Alternate terms**

- **TERM** Insufficient anti-automation · **DESCRIPTION** The term insufficient anti-automation focuses primarily on non-human actors such as viruses or bots, but the scope of this CWE entry is broader.
- **TERM** Brute force · **DESCRIPTION** Vulnerabilities that can be targeted using brute force attacks are often symptomatic of this weakness.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **SCOPE** Access Control · **SCOPE** Other · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** Bypass Protection Mechanism · **IMPACT** Varies by Context · **NOTE** This can allow the actor to perform actions more frequently than expected. The actor could be a human or an automated process such as a virus or bot. The consequences vary based on the intended logic of the code. For example, humans might be able to vote multiple times in a poll, or to perform password-guessing attacks without any rate limits.

### Observed examples

- **REFERENCE** CVE-2024-50653 · **DESCRIPTION** Chain: e-commerce product has a front-end restriction for coupon use (CWE-602), but the server does not restrict the number of requests for the same coupon (CWE-799) · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-50653
- **REFERENCE** CVE-2002-1876 · **DESCRIPTION** Mail server allows attackers to prevent other users from accessing mail by sending a large number of rapid requests. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1876

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:691:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 21 · **ENTRY NAME** Insufficient Anti-Automation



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
