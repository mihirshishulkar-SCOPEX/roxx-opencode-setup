---
name: cwe-916-use-of-password-hash-with-insufficient-computational-eff
description: "CWE-916 — Use of Password Hash With Insufficient Computational Effort. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-916 — Use of Password Hash With Insufficient Computational Effort

**ID:** CWE-916  ·  **Category:** cwe  ·  **Tags:** cwe, base, password, hash, computational, effort

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product generates a hash for a password, but it uses a scheme that does not provide a sufficient level of computational effort that would make password cracking attacks infeasible or expensive.

### Extended description

Many password storage mechanisms compute a hash and store the hash, instead of storing the original password in plaintext. In this design, authentication involves accepting an incoming password, computing its hash, and comparing it to the stored hash. Many hash algorithms are designed to execute quickly with minimal overhead, even cryptographic hashes. However, this efficiency is a problem for password storage, because it can reduce an attacker's workload for brute-force password cracking. If an attacker can obtain the hashes through some other method (such as SQL injection on a database that stores hashes), then the attacker can store the hashes offline and use various techniques to crack the passwords by computing hashes efficiently. Without a built-in workload, modern attacks can compute large numbers of hashes, or even exhaust the entire space of all possible passwords, within a very short amount of time, using massively-parallel computing (such as cloud computing) and GPU, ASIC, or FPGA hardware. In such a scenario, an efficient hash algorithm helps the attacker. There are several properties of a hash scheme that are relevant to its strength against an offline, massively-paral

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Detection methods

- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Binary Weakness Analysis - including disassembler + source code weakness analysis · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Binary / Bytecode disassembler - then use manual analysis for vulnerabilities & anomalies · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Focused Manual Spotcheck - Focused manual analysis of source Manual Source Code Review (not inspections) · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis - Source Code · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Source code Weak

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** If an attacker can gain access to the hashes, then the lack of sufficient computational effort will make it easier to conduct brute force attacks using techniques such as rainbow tables, or specialized hardware such as GPUs, which can be much faster than general-purpose CPUs for computing hashes.

### Observed examples

- **REFERENCE** CVE-2008-1526 · **DESCRIPTION** Router does not use a salt with a hash, making it easier to crack passwords. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-1526
- **REFERENCE** CVE-2006-1058 · **DESCRIPTION** Router does not use a salt with a hash, making it easier to crack passwords. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-1058
- **REFERENCE** CVE-2008-4905 · **DESCRIPTION** Blogging software uses a hard-coded salt when calculating a password hash. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-4905
- **REFERENCE** CVE-2002-1657 · **DESCRIPTION** Database server uses the username for a salt when encrypting passwords, simplifying brute force attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1657
- **REFERENCE** CVE-2001-0967 · **DESCRIPTION** Server uses a constant salt when encrypting passwords, simplifying brute force attacks. · **LI

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use an adaptive hash function that can be configured to change the amount of computational effort needed to compute the hash, such as the number of iterations (stretching) or the amount of memory required. Some hash functions perform salting automatically. These functions can significantly increase the overhead for a brute force attack compared to intentionally-fast functions such as MD5. For example, rainbow table attacks can become infeasible due to the high computing overhead. Finally, since computing power gets faster and cheaper over time, the technique can be reconfigured to increase the workload without forcing an entire replacement of the algorithm in use. Some hash functions that have one or more of these desired properties include bcrypt [REF-291], scrypt [REF-292], and PBKDF2 [REF-293]. While there is active debate about which of these is the most effective, they are all stronger than using salts with hash functions with very little computing overhead. Note that using these functions can have an impact on performance, so they require special consideration to avoid denial-of-service attacks. However, their configurability provides finer control over how much CPU and memory is used, so it could be adjusted to suit the environment's needs. · **EFFECTIVENESS** High
- **PHASE** Implementation Architecture and Design · **DESCRIPTION** When using industry-approved techniques, use them correctly. Don't cut corners by sk

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:328:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:327:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 55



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
