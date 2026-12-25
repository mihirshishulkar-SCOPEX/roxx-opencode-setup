---
name: cwe-207-observable-behavioral-discrepancy-with-equivalent-produc
description: "CWE-207 — Observable Behavioral Discrepancy With Equivalent Products. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-207 — Observable Behavioral Discrepancy With Equivalent Products

**ID:** CWE-207  ·  **Category:** cwe  ·  **Tags:** cwe, variant, observable, behavioral, discrepancy, equivalent, products

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product operates in an environment in which its existence or specific identity should not be known, but it behaves differently than other products with equivalent functionality, in a way that is observable to an attacker.

### Extended description

For many kinds of products, multiple products may be available that perform the same functionality, such as a web server, network interface, or intrusion detection system. Often, an organization might intentionally allow the specific product to be identifiable. However, in some environments, the ability to identify a distinct product is unacceptable, and it is expected that every product would behave in exactly the same way. In these more restricted environments, a behavioral difference might pose an unacceptable risk if it makes it easier to identify the product's vendor, model, configuration, version, etc.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Bypass Protection Mechanism · **NOTE** Attackers often perform fingerprinting, which uses discrepancies in order to identify which specific product is in use. Once the specific product has been identified, the attacks can be made more customized and efficient.

### Observed examples

- **REFERENCE** CVE-2002-0208 · **DESCRIPTION** Product modifies TCP/IP stack and ICMP error messages in unusual ways that show the product is in use. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0208
- **REFERENCE** CVE-2004-2252 · **DESCRIPTION** Behavioral infoleak by responding to SYN-FIN packets. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2252
- **REFERENCE** CVE-2000-1142 · **DESCRIPTION** Honeypot generates an error with a pwd command in a particular directory, allowing attacker to know they are in a honeypot system. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1142

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:205:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** External behavioral inconsistency infoleak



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
