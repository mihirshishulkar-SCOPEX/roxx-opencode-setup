---
name: cwe-116-improper-encoding-or-escaping-of-output
description: "CWE-116 — Improper Encoding or Escaping of Output. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-116 — Improper Encoding or Escaping of Output

**ID:** CWE-116  ·  **Category:** cwe  ·  **Tags:** cwe, class, encoding, escaping, output

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product prepares a structured message for communication with another component, but encoding or escaping of the data is either missing or done incorrectly. As a result, the intended structure of the message is not preserved.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Often
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Database Server · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Often

**Background**

- Most products follow a certain protocol that uses structured messages for communication between components, such as queries or commands. These structured messages can contain raw data interspersed with metadata or control information. For example, GET /index.html HTTP/1.1 is a structured message containing a command (GET) with a single argument (/index.html) and metadata about which protocol version is being used (HTTP/1.1).

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Operation

**Alternate terms**

- **TERM** Output Sanitization
- **TERM** Output Validation
- **TERM** Output Encoding

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** This weakness can often be detected using automated static analysis tools. Many modern tools use data flow analysis or constraint-based techniques to minimize the number of false positives. · **EFFECTIVENESS** Moderate
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Modify Application Data · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Bypass Protection Mechanism · **NOTE** The communications between components can be modified in unexpected ways. If an application uses attacker-supplied inputs to construct a structured message without properly encoding or escaping, then the attacker could insert special characters that will cause the data to be misinterpreted as control information or metadata. As a result, the component that receives the output will perform the wrong operations, or otherwise interpret the data incorrectly. Attackers could change the commands that are sent to another component, inserting malicious commands instead, bypassing other security mechanisms.

### Observed examples

- **REFERENCE** CVE-2021-41232 · **DESCRIPTION** Chain: authentication routine in Go-based agile development product does not escape user name (CWE-116), allowing LDAP injection (CWE-90) · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-41232
- **REFERENCE** CVE-2008-4636 · **DESCRIPTION** OS command injection in backup software using shell metacharacters in a filename; correct behavior would require that this filename could not be changed. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-4636
- **REFERENCE** CVE-2008-0769 · **DESCRIPTION** Web application does not set the charset when sending a page to a browser, allowing for XSS exploitation when a browser chooses an unexpected encoding. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-0769
- **REFERENCE** CVE-2008-0005 · **DESCRIPTION** Program does not set the charset when sending a page to a browser, allowing for XSS expl

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, consider using the ESAPI Encoding control [REF-45] or a similar tool, library, or framework. These will help the programmer encode outputs in a manner less prone to error. Alternately, use built-in functions, but consider using wrappers in case those functions are discovered to have a vulnerability.
- **PHASE** Architecture and Design · **STRATEGY** Parameterization · **DESCRIPTION** If available, use structured mechanisms that automatically enforce the separation between data and code. These mechanisms may be able to provide the relevant quoting, encoding, and validation automatically, instead of relying on the developer to provide this capability at every point where output is generated. For example, stored procedures can enforce database query structure and reduce the likelihood of SQL injection.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Understand the context in which your data will be used and the encoding that will be expected. This is especially important when transmitting data between different components, or when generating outputs that can contain multiple encodings at the same time, such as web pages or multi-part mail messages. Study all expected communication protocols and data representations 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:707:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:74:VIEW ID:1000

**Related attack patterns (CAPEC):** 104 73 81 85

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 22 · **ENTRY NAME** Improper Output Handling
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** IDS00-J · **ENTRY NAME** Sanitize untrusted data passed across a trust boundary · **MAPPING FIT** Exact
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** IDS05-J · **ENTRY NAME** Use a subset of ASCII for file and path names
- **TAXONOMY NAME** SEI CERT Oracle Coding Standard for Java · **ENTRY ID** IDS00-J · **ENTRY NAME** Prevent SQL injection · **MAPPING FIT** Imprecise
- **TAXON

## Notes

::TYPE:Maintenance:NOTE:The relationships between encoding/escaping as a protection mechanism (CWE-116) and its contribution to injection (CWE-74) needs to be better clarified in this entry and others.::TYPE:Relationship:NOTE:This weakness can be primary to all weaknesses related to injection (CWE-74) since the inherent nature of injection involves the violation of structured messages.::TYPE:Relationship:NOTE:CWE-116 and CWE-20 have a close association because, depending on the nature of the structured message, proper input validation can indirectly prevent special characters from changing the meaning of a structured message. For example, by validating that a numeric ID field should only contain the 0-9 characters, the programmer effectively prevents injection attacks. However, input valid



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
