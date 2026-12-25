---
name: cwe-561-dead-code
description: "CWE-561 — Dead Code. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-561 — Dead Code

**ID:** CWE-561  ·  **Category:** cwe  ·  **Tags:** cwe, base, dead, code

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product contains dead code, which can never be executed.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Architecture or Design Review · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Inspection (IEEE 1028 standard) (can apply to requirements, design, source code, etc.) Formal Methods / Correct-By-Construction Cost effective for partial coverage: Attack Modeling · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Highly cost effective: Binary / Bytecode Quality Analysis Compare binary / bytecode to application permission manifest · **EFFECTIVENESS** High
- **METHOD** Dynamic Analysis with Manual Results Interpretation · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Automated Monitored Execution · **EFFECTIVENESS** SOAR Partial
- **METHOD** Automated Static Analysis · **DESCRIPTION** According to SOAR [REF-1479], the following detection techniques may be useful: Cost effective for partial coverage: Permission Manifest Analysis · **EFFECTIVENESS** SOAR Partial
- **METHOD** Automated Static

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Quality Degradation · **NOTE** Dead code that results from code that can never be executed is an indication of problems with the source code that needs to be fixed and is an indication of poor quality.
- **SCOPE** Other · **IMPACT** Reduce Maintainability
- **SCOPE** Other · **IMPACT** Varies by Context · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** In some cases, dead code can be reachable or exploitable by attackers after they exploit another weakness or vulnerability that can access the code. For example, some buffer overflow exploits could modify addresses to point to locations that contain dead code.

### Observed examples

- **REFERENCE** CVE-2014-1266 · **DESCRIPTION** Chain: incorrect goto in Apple SSL product bypasses certificate validation, allowing Adversary-in-the-Middle (AITM) attack (Apple goto fail bug). CWE-705 (Incorrect Control Flow Scoping) -> CWE-561 (Dead Code) -> CWE-295 (Improper Certificate Validation) -> CWE-393 (Return of Wrong Status Code) -> CWE-300 (Channel Accessible by Non-Endpoint). The code's whitespace indentation did not reflect the actual control flow (CWE-1114) and did not explicitly delimit the block (CWE-483), which could have made it more difficult for human code auditors to detect the vulnerability. · **LINK** https://www.cve.org/CVERecord?id=CVE-2014-1266

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Remove dead code before deploying the application.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1164:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MSC07-C · **ENTRY NAME** Detect and remove dead code
- **TAXONOMY NAME** SEI CERT Perl Coding Standard · **ENTRY ID** MSC00-PL · **ENTRY NAME** Detect and remove dead code · **MAPPING FIT** Exact
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP2 · **ENTRY NAME** Unused Entities
- **TAXONOMY NAME** OMG ASCMM · **ENTRY ID** ASCMM-MNT-20

## Notes

::TYPE:Terminology:NOTE:The CWE Team believes that there are multiple interpretations of dead code across stakeholders.::TYPE:Maintenance:NOTE:After the release of CWE 5.0, the CWE Team plans to work with stakeholders to address the ambiguity of dead code phrase.::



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
