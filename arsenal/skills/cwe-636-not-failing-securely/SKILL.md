---
name: cwe-636-not-failing-securely
description: "CWE-636 — Not Failing Securely. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-636 — Not Failing Securely

**ID:** CWE-636  ·  **Category:** cwe  ·  **Tags:** cwe, class, failing, securely

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

When the product encounters an error condition or failure, its design requires it to fall back to a state that is less secure than other options that are available, such as selecting the weakest encryption algorithm or using the most permissive access control restrictions.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This weakness typically occurs as a result of wanting to fail functional to minimize administration and support costs, instead of failing safe.
- **PHASE** Implementation

**Alternate terms**

- **TERM** Failing Open

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Varies by Context · **NOTE** By entering a less secure state, the product inherits the weaknesses associated with that state, making it easier to compromise. At the least, it causes administrators to have a false sense of security.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** Intended access restrictions can be bypassed, which is often contradictory to what the product's administrator expects.

### Observed examples

- **REFERENCE** CVE-2007-5277 · **DESCRIPTION** The failure of connection attempts in a web browser resets DNS pin restrictions. An attacker can then bypass the same origin policy by rebinding a domain name to a different IP address. This was an attempt to fail functional. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-5277
- **REFERENCE** CVE-2006-4407 · **DESCRIPTION** Incorrect prioritization leads to the selection of a weaker cipher. Although it is not known whether this issue occurred in implementation or design, it is feasible that a poorly designed algorithm could be a factor. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-4407

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Subdivide and allocate resources and components so that a failure in one part does not affect the entire product.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:657:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:755:VIEW ID:1000 NATURE:PeerOf:CWE ID:280:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A7 · **ENTRY NAME** Improper Error Handling · **MAPPING FIT** CWE More Specific

## Notes

::TYPE:Research Gap:NOTE:Since design issues are hard to fix, they are rarely publicly reported, so there are few CVE examples of this problem as of January 2008. Most publicly reported issues occur as the result of an implementation error instead of design, such as CVE-2005-3177 (Improper handling of large numbers of resources) or CVE-2005-2969 (inadvertently disabling a verification step, leading to selection of a weaker protocol).::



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
