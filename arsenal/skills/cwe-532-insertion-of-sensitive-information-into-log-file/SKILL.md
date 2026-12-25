---
name: cwe-532-insertion-of-sensitive-information-into-log-file
description: "CWE-532 — Insertion of Sensitive Information into Log File. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-532 — Insertion of Sensitive Information into Log File

**ID:** CWE-532  ·  **Category:** cwe  ·  **Tags:** cwe, base, insertion, sensitive, information, file

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product writes sensitive information to a log file.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Implementation
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** Logging sensitive user data, full path names, or system information often provides attackers with an additional, less-protected path to acquiring the information.

### Observed examples

- **REFERENCE** CVE-2017-9615 · **DESCRIPTION** verbose logging stores admin credentials in a world-readable log file · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-9615
- **REFERENCE** CVE-2018-1999036 · **DESCRIPTION** SSH password for private key stored in build log · **LINK** https://www.cve.org/CVERecord?id=CVE-2018-1999036

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Consider seriously the sensitivity of the information written into log files. Do not write secrets into the log files.
- **PHASE** Distribution · **DESCRIPTION** Remove debug log files before deploying the application into production.
- **PHASE** Operation · **DESCRIPTION** Protect log files against unauthorized read/write.
- **PHASE** Implementation · **DESCRIPTION** Adjust configurations appropriately when software is transitioned from a debug state to production.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:538:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:200:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 215

**Taxonomy mappings**

- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** FIO13-J · **ENTRY NAME** Do not log sensitive information outside a trust boundary
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0019 · **ENTRY NAME** Exclude Sensitive Data From Logs
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Error Handling and Logging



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
