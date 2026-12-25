---
name: cwe-327-use-of-a-broken-or-risky-cryptographic-algorithm
description: "CWE-327 — Use of a Broken or Risky Cryptographic Algorithm. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-327 — Use of a Broken or Risky Cryptographic Algorithm

**ID:** CWE-327  ·  **Category:** cwe  ·  **Tags:** cwe, class, broken, risky, cryptographic, algorithm

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses a broken or risky cryptographic algorithm or protocol.

### Extended description

Cryptographic algorithms are the methods by which data is scrambled to prevent observation or influence by unauthorized actors. Insecure cryptography can be exploited to expose sensitive information, modify data in unexpected ways, spoof identities of other users or devices, or other impacts. It is very difficult to produce a secure algorithm, and even high-profile algorithms by accomplished cryptographic experts have been broken. Well-known techniques exist to break or weaken various kinds of cryptography. Accordingly, there are a small number of well-understood and heavily studied algorithms that should be used by most products. Using a non-standard or known-insecure algorithm is dangerous because a determined adversary may be able to break the algorithm and compromise whatever data has been protected. Since the state of cryptography advances so rapidly, it is common for an algorithm to be considered unsafe even if it was once thought to be strong. This can happen when new attacks are discovered, or if computing power increases so much that the cryptographic algorithm no longer provides the amount of protection that was originally thought. For a number of reasons, this weakness i

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Verilog · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** VHDL · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Implementation · **NOTE** With hardware, the Architecture or Design Phase might start with compliant cryptography, but it is replaced with a non-compliant crypto during the later Implementation phase due to implementation constraints (e.g., not enough entropy to make it function properly, or not enough silicon real estate available to implement). Or, in rare cases (especially for long projects that span over years), the Architecture specifications might start with cryptography that was originally compliant at the time the Architectural specs were written, but over the time it became non-compliant due to progress made in attacking the crypto.

## Detection methods

- **METHOD** Automated Analysis · **DESCRIPTION** Automated methods may be useful for recognizing commonly-used libraries or features that have become obsolete. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session.
- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Bytecode Weakness Analysis - including disassembler + source code weakness analysis Binary Weakness Analysis - including disassembler + source code weakness analysis Binary / Bytecode simple extractor - strings, ELF readers, etc. · **EFFECTIVENESS** SOAR Partial
- **METHOD** Manual Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Binary / Bytecode disassembler - then use manual analysis for vulnerabilities & anomalie

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** The confidentiality of sensitive data may be compromised by the use of a broken or risky cryptographic algorithm.
- **SCOPE** Integrity · **IMPACT** Modify Application Data · **NOTE** The integrity of sensitive data may be compromised by the use of a broken or risky cryptographic algorithm.
- **SCOPE** Accountability · **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** If the cryptographic algorithm is used to ensure the identity of the source of the data (such as digital signatures), then a broken algorithm will compromise this scheme and the source of the data cannot be proven.

### Observed examples

- **REFERENCE** CVE-2022-30273 · **DESCRIPTION** SCADA-based protocol supports a legacy encryption mode that uses Tiny Encryption Algorithm (TEA) in ECB mode, which leaks patterns in messages and cannot protect integrity · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30273
- **REFERENCE** CVE-2022-30320 · **DESCRIPTION** Programmable Logic Controller (PLC) uses a protocol with a cryptographically insecure hashing algorithm for passwords. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30320
- **REFERENCE** CVE-2008-3775 · **DESCRIPTION** Product uses ROT-25 to obfuscate the password in the registry. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3775
- **REFERENCE** CVE-2007-4150 · **DESCRIPTION** product only uses XOR to obfuscate sensitive data · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-4150
- **REFERENCE** CVE-2007-5460 · **DESCRIPTION** product only uses XO

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** When there is a need to store or transmit sensitive data, use strong, up-to-date cryptographic algorithms to encrypt that data. Select a well-vetted algorithm that is currently considered to be strong by experts in the field, and use well-tested implementations. As with all cryptographic mechanisms, the source code should be available for analysis. For example, US government systems require FIPS 140-2 certification [REF-1192]. Do not develop custom or private cryptographic algorithms. They will likely be exposed to attacks that are well-understood by cryptographers. Reverse engineering techniques are mature. If the algorithm can be compromised if attackers find out how it works, then it is especially weak. Periodically ensure that the cryptography has not become obsolete. Some older algorithms, once thought to require a billion years of computing time, can now be broken in days or hours. This includes MD4, MD5, SHA1, DES, and other algorithms that were once regarded as strong. [REF-267]
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that the design allows one cryptographic algorithm to be replaced with another in the next generation or version. Where possible, use wrappers to make the interfaces uniform. This will make it easier to upgrade to stronger algorithms. With hardware, design the product at the Intellectual Property (IP) level so that one cryptographic algorithm

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:311:VIEW ID:1000

**Related attack patterns (CAPEC):** 20 459 473 475 608 614 97

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Using a broken or risky cryptographic algorithm
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MSC30-C · **ENTRY NAME** Do not use the rand() function for generating pseudorandom numbers · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MSC32-C · **ENTRY NAME** Properly seed pseudorandom number generators · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** The CERT Oracle 

## Notes

::TYPE:Maintenance:NOTE:Since CWE 4.4, various cryptography-related entries, including CWE-327 and CWE-1240, have been slated for extensive research, analysis, and community consultation to define consistent terminology, improve relationships, and reduce overlap or duplication. As of CWE 4.6, this work is still ongoing.::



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
