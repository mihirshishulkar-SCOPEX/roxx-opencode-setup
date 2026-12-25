---
name: cwe-683-function-call-with-incorrect-order-of-arguments
description: "CWE-683 — Function Call With Incorrect Order of Arguments. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-683 — Function Call With Incorrect Order of Arguments

**ID:** CWE-683  ·  **Category:** cwe  ·  **Tags:** cwe, variant, function, call, incorrect, order, arguments

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product calls a function, procedure, or routine, but the caller specifies the arguments in an incorrect order.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** This problem typically occurs when the programmer makes a typo, or copy and paste errors. While this weakness might be caught by the compiler in some languages, it can occur more frequently in cases in which the called function accepts variable numbers or types of arguments, such as format strings in C. It also can occur in languages or environments that do not enforce strong typing.

## Detection methods

- **METHOD** Automated Analysis · **DESCRIPTION** Because this function call often produces incorrect behavior, it will usually be detected during testing or normal operation of the product.
- **METHOD** Automated Analysis · **DESCRIPTION** Exercising all possible control paths will typically expose this weakness, except in rare cases when the incorrect function call accidentally produces the correct results, or if the provided argument type is very similar to the expected argument type.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Quality Degradation · **IMPACT** Varies by Context · **NOTE** This can lead to resultant weaknesses. The consequences will vary depending on which function is called and the context in which the function is used.

### Observed examples

- **REFERENCE** CVE-2006-7049 · **DESCRIPTION** Application calls functions with arguments in the wrong order, allowing attacker to bypass intended access restrictions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-7049

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use the function, procedure, or routine as specified.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:628:VIEW ID:1000:ORDINAL:Primary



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
