---
name: cwe-862-missing-authorization
description: "CWE-862 — Missing Authorization. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-862 — Missing Authorization

**ID:** CWE-862  ·  **Category:** cwe  ·  **Tags:** cwe, class, authorization

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product does not perform an authorization check when an actor attempts to access a resource or perform an action.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Database Server · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- An access control list (ACL) represents who/what has permissions to a given object. Different operating systems implement (ACLs) in different ways. In UNIX, there are three types of permissions: read, write, and execute. Users are divided into three classes for file access: owner, group owner, and all other users where each class has a separate set of rights. In Windows NT, there are four basic types of permissions for files: No access, Read access, Change access, and Full control. Windows NT extends the concept of three types of users in UNIX to include a list of users and groups along with their associated permissions. A user can create an object (file) and assign specified permissions to that object.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase. Authorization weaknesses may arise when a single-user application is ported to a multi-user environment.
- **PHASE** Implementation · **NOTE** A developer may introduce authorization weaknesses because of a lack of understanding about the underlying technologies. For example, a developer may assume that attackers cannot modify certain inputs such as headers or cookies.
- **PHASE** Operation

**Alternate terms**

- **TERM** AuthZ · **DESCRIPTION** AuthZ is typically used as an abbreviation of authorization within the web application security community. It is distinct from AuthN (or, sometimes, AuthC) which is an abbreviation of authentication. The use of Auth as an abbreviation is discouraged, since it could be used for either authentication or authorization.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis is useful for detecting commonly-used idioms for authorization. A tool may be able to analyze related configuration files, such as .htaccess in Apache web servers, or detect the usage of commonly-used authorization libraries. Generally, automated static analysis tools have difficulty detecting custom authorization schemes. In addition, the software's design may include some functionality that is accessible to any user and does not require an authorization check; an automated technique that detects the absence of authorization may report false positives. · **EFFECTIVENESS** Limited
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Automated dynamic analysis may find many or all possible interfaces that do not require authorization, but manual analysis is required to determine if the lack of authorization violates business logic.
- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active sessio

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **IMPACT** Read Files or Directories · **NOTE** An attacker could read sensitive data, either by reading the data directly from a data store that is not restricted, or by accessing insufficiently-protected, privileged functionality to read the data.
- **SCOPE** Integrity · **IMPACT** Modify Application Data · **IMPACT** Modify Files or Directories · **NOTE** An attacker could modify sensitive data, either by writing the data directly to a data store that is not restricted, or by accessing insufficiently-protected, privileged functionality to write the data.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker could gain privileges by modifying or reading critical data directly, or by accessing privileged functionality.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** An attacker could gain unauthorized access to resources on the system and excessively consume those re

### Observed examples

- **REFERENCE** CVE-2026-32228 · **DESCRIPTION** workflow management product does not check authorization for running a workflow, allowing UI and API users to trigger workflow objects for which they have no access · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-32228
- **REFERENCE** CVE-2024-6845 · **DESCRIPTION** chatbot Wordpress plugin does not perform authorization on a REST endpoint, allowing retrieval of an API key · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-6845
- **REFERENCE** CVE-2025-2224 · **DESCRIPTION** AI-enabled WordPress plugin has a missing capability check for a particular function, allowing changing public status of posts · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-2224
- **REFERENCE** CVE-2022-24730 · **DESCRIPTION** Go-based continuous deployment product does not check that a user has certain privileges to update or create an app, allowing adve

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Divide the product into anonymous, normal, privileged, and administrative areas. Reduce the attack surface by carefully mapping roles with data and functionality. Use role-based access control (RBAC) [REF-229] to enforce the roles at the appropriate boundaries. Note that this approach may not protect against horizontal authorization, i.e., it will not protect a user from attacking others with the same role.
- **PHASE** Architecture and Design · **DESCRIPTION** Ensure that access control checks are performed related to the business logic. These checks may be different than the access control checks that are applied to more generic resources such as files, connections, processes, memory, and database records. For example, a database may restrict access for medical records to a specific database user, but each record might only be intended to be accessible to the patient and the patient's doctor [REF-7].
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, consider using authorization frameworks such as the JAAS Authorization Framework [REF-233] and the OWASP ESAPI Access Control feature [REF-45].
- **PHASE** Architecture and Design · **DESCRIPTION** For web applications, make sure that the access control mechanism is enforced correctl

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:285:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:284:VIEW ID:1340:ORDINAL:Primary

**Related attack patterns (CAPEC):** 665

**Taxonomy mappings**

- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 2-1 · **ENTRY NAME** Req 4.3.3.7
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 3-3 · **ENTRY NAME** Req SR 2.1
- **TAXONOMY NAME** ISA/IEC 62443 · **ENTRY ID** Part 4-2 · **ENTRY NAME** Req CR 2.1
- **TAXONOMY NAME** OWASP Golang Secure Coding Practices Guide · **ENTRY NAME** Access Control

## Notes

::TYPE:Terminology:NOTE:Assuming a user with a given identity, authorization is the process of determining whether that user can access a given resource, based on the user's privileges and any permissions or other access-control specifications that apply to the resource.::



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
