---
name: cwe-1339-insufficient-precision-or-accuracy-of-a-real-number
description: "CWE-1339 — Insufficient Precision or Accuracy of a Real Number. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1339 — Insufficient Precision or Accuracy of a Real Number

**ID:** CWE-1339  ·  **Category:** cwe  ·  **Tags:** cwe, base, precision, accuracy, real, number

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product processes a real number with an implementation in which the number's representation does not preserve required accuracy and precision in its fractional part, causing an incorrect result.

### Extended description

When a security decision or calculation requires highly precise, accurate numbers such as financial calculations or prices, then small variations in the number could be exploited by an attacker. If the fraction can be represented in a fixed number of digits (binary or decimal), there might not be enough digits assigned to represent the number. In other cases, the number cannot be represented in a fixed number of digits due to repeating in decimal or binary notation (e.g. 0.333333...) or due to a transcendental number such as Π or √2. Rounding of numbers can lead to situations where the computer results do not adequately match the result of sufficiently accurate math.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- There are multiple ways to store the fractional part of a real number in a computer. In all of these cases, there is a limit to the accuracy of recording a fraction. There are three major ways to store real numbers. Each method is described along with the limitations of how they store their numbers. Fixed: Some implementations use a fixed number of binary bits to represent both the integer and the fraction. In the demonstrative example about Muller's Recurrence, the fraction 108.0 - ((815.0 - 1500.0 / z) / y) cannot be represented in 8 binary digits. The numeric accuracy within languages such as PL/1, COBOL and Ada is expressed in decimal digits rather than binary digits. In SQL and most databases, the length of the integer and the fraction are specified by the programmer in decimal. In the language C, fixed reals are implemented according to ISO/IEC TR18037. Floating: The number is st

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This weakness is introduced when the developer picks a method to represent a real number. The weakness may only be visible with very specific numeric inputs.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.)

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **NOTE** This weakness will generally lead to undefined results and therefore crashes. In some implementations the program will halt if the weakness causes an overflow during a calculation.
- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** The results of the math are not as expected. This could cause issues where a value would not be properly calculated and provide an incorrect answer.
- **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **NOTE** This weakness can sometimes trigger buffer overflows which can be used to execute arbitrary code. This is usually outside the scope of a product's implicit security policy.

### Observed examples

- **REFERENCE** CVE-2018-16069 · **DESCRIPTION** Chain: series of floating-point precision errors (CWE-1339) in a web browser rendering engine causes out-of-bounds read (CWE-125), giving access to cross-origin data · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-16069
- **REFERENCE** CVE-2017-7619 · **DESCRIPTION** Chain: rounding error in floating-point calculations (CWE-1339) in image processor leads to infinite loop (CWE-835) · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-7619
- **REFERENCE** CVE-2021-29529 · **DESCRIPTION** Chain: machine-learning product can have a heap-based buffer overflow (CWE-122) when some integer-oriented bounds are calculated by using ceiling() and floor() on floating point values (CWE-1339) · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-29529
- **REFERENCE** CVE-2008-2108 · **DESCRIPTION** Chain: insufficient precision (CWE-1339) in random-n

## Remediation

- **PHASE** Implementation Patching and Maintenance · **DESCRIPTION** The developer or maintainer can move to a more accurate representation of real numbers. In extreme cases, the programmer can move to representations such as ratios of BigInts which can represent real numbers to extremely fine precision. The programmer can also use the concept of an Unum real. The memory and CPU tradeoffs of this change must be examined. Since floating point reals are used in many products and many locations, they are implemented in hardware and most format changes will cause the calculations to be moved into software resulting in slower products.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:682:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:190:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:834:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:119:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0001 · **ENTRY NAME** Control Numeric Precision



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
