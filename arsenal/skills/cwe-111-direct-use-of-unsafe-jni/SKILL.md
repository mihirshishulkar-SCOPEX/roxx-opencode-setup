---
name: cwe-111-direct-use-of-unsafe-jni
description: "CWE-111 — Direct Use of Unsafe JNI. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-111 — Direct Use of Unsafe JNI

**ID:** CWE-111  ·  **Category:** cwe  ·  **Tags:** cwe, variant, direct, unsafe

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

When a Java application uses the Java Native Interface (JNI) to call code written in another programming language, it can expose the application to weaknesses in that code, even if those weaknesses cannot occur in Java.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Many safety features that programmers may take for granted do not apply for native code. The languages used to implement native code may be more susceptible to buffer overflows and other attacks. Native code is unprotected by the security features enforced by the runtime environment, such as strong typing and array bounds checking.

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

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Implement error handling around the JNI call.
- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** Do not use JNI calls if the native library can't be trusted.
- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** Be reluctant to use JNI calls. A Java API equivalent may exist.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:695:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:20:VIEW ID:700:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Unsafe JNI
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC08-J · **ENTRY NAME** Define wrappers around native methods
- **TAXONOMY NAME** SEI CERT Oracle Coding Standard for Java · **ENTRY ID** JNI01-J · **ENTRY NAME** Safely invoke standard APIs that perform tasks using the immediate caller's class loader instance (loadLibrary)
- **TAXONOMY NAME** SEI CERT Oracle Coding Standard for Java · **ENTRY ID** JNI00-J · **ENTRY NAME** Define wrappers around native methods · **MAPPING FIT** Impreci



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
