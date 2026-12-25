---
name: cwe-564-use-of-hibernate-with-hql-sql-query-string-containing-ex
description: "CWE-564 — Use of Hibernate with HQL/SQL Query String Containing External Input. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-564 — Use of Hibernate with HQL/SQL Query String Containing External Input

**ID:** CWE-564  ·  **Category:** cwe  ·  **Tags:** cwe, variant, hibernate, query, string, containing, external, input

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses Hibernate to execute a dynamic HQL or SQL statement, but the statement is built with user-controlled input.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** SQL · **LANGUAGE PREVALENCE** Often
- **TECHNOLOGY NAME** Database Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Alternate terms**

- **TERM** HQL Injection · **DESCRIPTION** a common attack-oriented phrase for injection into Hibernate Query Language (HQL) statements

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **NOTE** If an attacker can insert input directly into the SQL query string, even when the string contains parameter bindings, an attacker can modify the statement's structure and meaning, possibly execute arbitrary SQL commands (i.e., SQL injection).

### Observed examples

- **REFERENCE** CVE-2025-52472 · **DESCRIPTION** wiki platform REST API allows HQL injection via select and order clauses. · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-52472
- **REFERENCE** CVE-2023-26093 · **DESCRIPTION** middleware allows HQL injection via sort columns. · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-26093
- **REFERENCE** CVE-2016-1595 · **DESCRIPTION** file download functionality in service desk software allows HQL injection via user-controlled parameters · **LINK** https://www.cve.org/CVERecord?id=CVE-2016-1595

## Remediation

- **PHASE** Requirements · **DESCRIPTION** A non-SQL style database that is not subject to this flaw may be chosen.
- **PHASE** Architecture and Design · **DESCRIPTION** Follow the principle of least privilege when creating user accounts to a SQL database. Users should only have the minimum privileges necessary to use their account. If the requirements of the system indicate that a user can read and modify their own data, then limit their privileges so they cannot read/write others' data.
- **PHASE** Architecture and Design · **DESCRIPTION** For any security checks that are performed on the client side, ensure that these checks are duplicated on the server side, in order to avoid CWE-602. Attackers can bypass the client-side checks by modifying values after the checks have been performed, or by changing the client to remove the client-side checks entirely. Then, these modified values would be submitted to the server.
- **PHASE** Implementation · **DESCRIPTION** Implement SQL strings using prepared statements that bind variables. Prepared statements that do not bind variables can be vulnerable to attack.
- **PHASE** Implementation · **DESCRIPTION** Use vigorous allowlist style checking on any user input that may be used in a SQL command. Rather than escape meta-characters, it is safest to disallow them entirely. Reason: Later use of data that have been entered in the database may neglect to escape meta-characters before use. Narrowly define the set of safe characters based on 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:89:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:89:VIEW ID:928:ORDINAL:Primary NATURE:ChildOf:CWE ID:89:VIEW ID:1305:ORDINAL:Primary

**Related attack patterns (CAPEC):** 109

**Taxonomy mappings**

- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Terminology:NOTE:This weakness might be referred to as SQL injection because Hibernate processes HQL queries by translating them into SQL queries. However, HQL is a distinct language.::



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
