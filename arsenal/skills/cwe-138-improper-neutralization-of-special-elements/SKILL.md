---
name: cwe-138-improper-neutralization-of-special-elements
description: "CWE-138 — Improper Neutralization of Special Elements. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-138 — Improper Neutralization of Special Elements

**ID:** CWE-138  ·  **Category:** cwe  ·  **Tags:** cwe, class, neutralization, special, elements

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product receives input from an upstream component, but it does not neutralize or incorrectly neutralizes special elements that could be interpreted as control elements or syntactic markers when they are sent to a downstream component.

### Extended description

Most languages and protocols have their own special elements such as characters and reserved words. These special elements can carry control implications. If product does not prevent external control or influence over the inclusion of such special elements, the control flow of the program may be altered from what was intended. For example, both Unix and Windows interpret the symbol < (less than) as meaning read input from a file.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Alter Execution Logic · **IMPACT** DoS: Crash, Exit, or Restart

### Observed examples

- **REFERENCE** CVE-2001-0677 · **DESCRIPTION** Read arbitrary files from mail client by providing a special MIME header that is internally used to store pathnames for attachments. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0677
- **REFERENCE** CVE-2000-0703 · **DESCRIPTION** Setuid program does not cleanse special escape sequence before sending data to a mail program, causing the mail program to process those sequences. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0703
- **REFERENCE** CVE-2003-0020 · **DESCRIPTION** Multi-channel issue. Terminal escape sequences not filtered from log files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0020
- **REFERENCE** CVE-2003-0083 · **DESCRIPTION** Multi-channel issue. Terminal escape sequences not filtered from log files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0083

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Developers should anticipate that special elements (e.g. delimiters, symbols) will be injected into input vectors of their product. One defense is to create an allowlist (e.g. a regular expression) that defines valid input according to the requirements specifications. Strictly filter any input that does not match against the allowlist. Properly encode your output, and quote any elements that have special meaning to the component with which you are communicating.
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is not valid if the input is only expected to contain colors such as red or blue. Do not rely exclusively on looking for malicious or malformed inputs. This is likely to miss at least one undesirable input, especially if the code's environment changes. This ca

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:707:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 105 15 34

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Special Elements (Characters or Reserved Words)
- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Custom Special Character Injection
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Maintenance:NOTE:For many years, there have been significant subtree overlap challenges between CWE-138 (and descendants) and CWE-74 (and descendants) due to variances in the facets or dimensions of abstraction. Under CWE-138, entries are hierarchically organized around the type of special element that is not neutralized. Under CWE-74, hierarchical organization is around the type of data/command that is affected. This multi-faceted challenge will require extensive research and significant changes that have not been able to be resolved as of CWE 4.19.::TYPE:Relationship:NOTE:This weakness can be related to interpretation conflicts or interaction errors in intermediaries (such as proxies or application firewalls) when the intermediary's model of an endpoint does not account for protoc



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
