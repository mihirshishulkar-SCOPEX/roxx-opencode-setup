---
name: cwe-451-user-interface-ui-misrepresentation-of-critical-informat
description: "CWE-451 — User Interface (UI) Misrepresentation of Critical Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-451 — User Interface (UI) Misrepresentation of Critical Information

**ID:** CWE-451  ·  **Category:** cwe  ·  **Tags:** cwe, class, user, interface, misrepresentation, critical, information

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The user interface (UI) does not properly represent critical information to the user, allowing the information - or its source - to be obscured or spoofed. This is often a component in phishing attacks.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Non-Repudiation · **SCOPE** Access Control · **IMPACT** Hide Activities · **IMPACT** Bypass Protection Mechanism · **IMPACT** Varies by Context · **NOTE** If an attacker can cause the UI to display erroneous data, or to otherwise convince the user to display information that appears to come from a trusted source, then the attacker could trick the user into performing the wrong action. This is often a component in phishing attacks, but other kinds of problems exist. For example, if the UI is used to monitor the security state of a system or network, then omitting or obscuring an important indicator could prevent the user from detecting and reacting to a security-critical event.

### Observed examples

- **REFERENCE** CVE-2024-27936 · **DESCRIPTION** Chain: JavaScript-based application removes ANSI escape sequences in a dialog that asks permission for a particular file, causing the wrong filename to be visually presented for user approval (CWE-451), but the filename still contains the ANSI escape sequences (CWE-150), potentially causing the user to grant access to the wrong file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-27936
- **REFERENCE** CVE-2004-2227 · **DESCRIPTION** Web browser's filename selection dialog only shows the beginning portion of long filenames, which can trick users into launching executables with dangerous extensions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-2227
- **REFERENCE** CVE-2001-0398 · **DESCRIPTION** Attachment with many spaces in filename bypasses dangerous content warning and uses different icon. Likely resultant. · **LINK** https

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Perform data validation (e.g. syntax, length, etc.) before interpreting the data.
- **PHASE** Architecture and Design · **STRATEGY** Output Encoding · **DESCRIPTION** Create a strategy for presenting information, and plan for how to display unusual characters.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:684:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:221:VIEW ID:1000 NATURE:PeerOf:CWE ID:346:VIEW ID:1000

**Related attack patterns (CAPEC):** 154 163 164 173 98

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** UI Misrepresentation of Critical Information

## Notes

::TYPE:Maintenance:NOTE:This entry should be broken down into more precise entries. See extended description.::TYPE:Research Gap:NOTE:Misrepresentation problems are frequently studied in web browsers, but there are no known efforts for classifying these kinds of problems in terms of the shortcomings of the interface. In addition, many misrepresentation issues are resultant.::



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
