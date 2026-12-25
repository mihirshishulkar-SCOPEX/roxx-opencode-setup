---
name: cwe-405-asymmetric-resource-consumption-amplification
description: "CWE-405 — Asymmetric Resource Consumption (Amplification). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-405 — Asymmetric Resource Consumption (Amplification)

**ID:** CWE-405  ·  **Category:** cwe  ·  **Tags:** cwe, class, asymmetric, resource, consumption, amplification

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not properly control situations in which an adversary can cause the product to consume or produce excessive resources without requiring the adversary to invest equivalent work or otherwise prove authorization, i.e., the adversary's influence is asymmetric.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Client Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Amplification · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **LIKELIHOOD** High · **NOTE** This can lead to poor performance due to amplification of resource consumption, typically in a non-linear fashion. This situation is worsened if the product allows malicious users or attackers to consume more resources than their access level permits. Sometimes this is a factor in flood attacks, but other types of amplification exist.

### Observed examples

- **REFERENCE** CVE-1999-0513 · **DESCRIPTION** Classic Smurf attack, using spoofed ICMP packets to broadcast addresses. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-0513
- **REFERENCE** CVE-2003-1564 · **DESCRIPTION** Parsing library allows XML bomb · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1564
- **REFERENCE** CVE-2004-2458 · **DESCRIPTION** Tool creates directories before authenticating user. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2458
- **REFERENCE** CVE-2020-10735 · **DESCRIPTION** Python has quadratic complexity issue when converting string to int with many digits in unexpected bases · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-10735
- **REFERENCE** CVE-2020-5243 · **DESCRIPTION** server allows ReDOS with crafted User-Agent strings, due to overlapping capture groups that cause excessive backtracking. · **LINK** https://www.cve.org/CVERecord?

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** An application must make resources available to a client commensurate with the client's access level.
- **PHASE** Architecture and Design · **DESCRIPTION** An application must, at all times, keep track of allocated resources and meter their usage appropriately.
- **PHASE** System Configuration · **DESCRIPTION** Consider disabling resource-intensive algorithms on the server side, such as Diffie-Hellman key exchange. · **EFFECTIVENESS** High

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:400:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Asymmetric resource consumption (amplification)
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 41 · **ENTRY NAME** XML Attribute Blowup
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** TPS00-J · **ENTRY NAME** Use thread pools to enable graceful degradation of service during traffic bursts
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** FIO04-J · **E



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
