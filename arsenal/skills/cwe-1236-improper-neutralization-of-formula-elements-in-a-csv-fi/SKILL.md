---
name: cwe-1236-improper-neutralization-of-formula-elements-in-a-csv-fi
description: "CWE-1236 — Improper Neutralization of Formula Elements in a CSV File. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1236 — Improper Neutralization of Formula Elements in a CSV File

**ID:** CWE-1236  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, formula, elements, file

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product saves user-provided information into a Comma-Separated Value (CSV) file, but it does not neutralize or incorrectly neutralizes special elements that could be interpreted as a command when the file is opened by a spreadsheet product.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Other · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- User-provided data is often saved to traditional databases. This data can be exported to a CSV file, which allows users to read the data using spreadsheet software such as Excel, Numbers, or Calc. This software interprets entries beginning with '=' as formulas, which are then executed by the spreadsheet software. The software's formula language often allows methods to access hyperlinks or the local command line, and frequently allows enough characters to invoke an entire script.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** The weakness is in the implementation of a software's CSV export feature, in particular how it formats formula entries as the output gets flattened into a text file.

**Alternate terms**

- **TERM** CSV Injection
- **TERM** Formula Injection
- **TERM** Excel Macro Injection

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **IMPACT** Execute Unauthorized Code or Commands · **LIKELIHOOD** Low · **NOTE** Attackers can populate data fields which, when saved to a CSV file, may attempt information exfiltration or other malicious activity when automatically executed by the spreadsheet software. Note that current versions of Excel warn users of untrusted content.

### Observed examples

- **REFERENCE** CVE-2019-12134 · **DESCRIPTION** Low privileged user can trigger CSV injection through a contact form field value · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-12134
- **REFERENCE** CVE-2019-4521 · **DESCRIPTION** Cloud management product allows arbitrary command execution via CSV injection · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-4521
- **REFERENCE** CVE-2019-17661 · **DESCRIPTION** CSV injection in content management system via formula code in a first or last name · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-17661

## Remediation

- **PHASE** Implementation · **DESCRIPTION** When generating CSV output, ensure that formula-sensitive metacharacters are effectively escaped or removed from all data before storage in the resultant CSV. Risky characters include '=' (equal), '+' (plus), '-' (minus), and '@' (at). · **EFFECTIVENESS** Moderate
- **PHASE** Implementation · **DESCRIPTION** If a field starts with a formula character, prepend it with a ' (single apostrophe), which prevents Excel from executing the formula. · **EFFECTIVENESS** Moderate
- **PHASE** Architecture and Design · **DESCRIPTION** Certain implementations of spreadsheet software might disallow formulas from executing if the file is untrusted, or if the file is not authored by the current user. · **EFFECTIVENESS** Limited

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:74:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:74:VIEW ID:1003:ORDINAL:Primary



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
