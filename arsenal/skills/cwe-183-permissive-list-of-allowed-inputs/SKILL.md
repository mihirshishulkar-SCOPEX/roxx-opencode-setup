---
name: cwe-183-permissive-list-of-allowed-inputs
description: "CWE-183 — Permissive List of Allowed Inputs. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-183 — Permissive List of Allowed Inputs

**ID:** CWE-183  ·  **Category:** cwe  ·  **Tags:** cwe, base, permissive, list, inputs

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product implements a protection mechanism that relies on a list of inputs (or properties of inputs) that are explicitly allowed by policy because the inputs are assumed to be safe, but the list is too permissive - that is, it allows an input that is unsafe, leading to resultant weaknesses.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Allowlist / Allow List · **DESCRIPTION** This is used by CWE and CAPEC instead of other commonly-used terms. Its counterpart is denylist.
- **TERM** Safelist / Safe List · **DESCRIPTION** This is often used by security tools such as firewalls, email or web gateways, proxies, etc.
- **TERM** Whitelist / White List · **DESCRIPTION** This term is frequently used, but usage has been declining as organizations have started to adopt other terms.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2019-12799 · **DESCRIPTION** Chain: bypass of untrusted deserialization issue (CWE-502) by using an assumed-trusted class (CWE-183) · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-12799
- **REFERENCE** CVE-2019-10458 · **DESCRIPTION** CI/CD pipeline feature has unsafe elements in allowlist, allowing bypass of script restrictions · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-10458
- **REFERENCE** CVE-2017-1000095 · **DESCRIPTION** Default allowlist includes unsafe methods, allowing bypass of sandbox · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-1000095

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:697:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:434:VIEW ID:1000

**Related attack patterns (CAPEC):** 120 3 43 71

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Permissive Whitelist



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
