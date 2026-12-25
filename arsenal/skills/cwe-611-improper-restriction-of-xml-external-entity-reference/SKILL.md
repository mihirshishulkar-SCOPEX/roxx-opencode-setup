---
name: cwe-611-improper-restriction-of-xml-external-entity-reference
description: "CWE-611 — Improper Restriction of XML External Entity Reference. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-611 — Improper Restriction of XML External Entity Reference

**ID:** CWE-611  ·  **Category:** cwe  ·  **Tags:** cwe, base, restriction, external, entity, reference

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product processes an XML document that can contain XML entities with URIs that resolve to documents outside of the intended sphere of control, causing the product to embed incorrect documents into its output.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** XML · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- XML documents optionally contain a Document Type Definition (DTD), which, among other features, enables the definition of XML entities. It is possible to define an entity by providing a substitution string in the form of a URI. The XML parser can access the contents of this URI and embed these contents back into the XML document for further processing.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Alternate terms**

- **TERM** XXE · **DESCRIPTION** An acronym used for the term XML eXternal Entities

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **IMPACT** Read Files or Directories · **NOTE** If the attacker is able to include a crafted DTD and a default entity resolver is enabled, the attacker may be able to access arbitrary files on the system. By submitting an XML file that defines an external entity with a file:// URI, an attacker can cause the processing application to read the contents of a local file. For example, a URI such as file:///c:/winnt/win.ini designates (in Windows) the file C:Winntwin.ini, or file:///etc/passwd designates the password file in Unix-based systems. Once the content of the URI is read, it is fed back into the application that is processing the XML. This application may echo back the data (e.g., in an error message), thereby exposing the file contents.
- **SCOPE** Integrity · **IMPACT** Bypass Protection Mechanism · **NOTE** An attacker may supply a crafted DTD using URIs with schemes such as http://, forcing the application to make outgoing HTTP requests to servers that the attacker cannot reach directly, which can be used to bypass firewall restrictions; hide the source of attacks such as port scanning; or otherwise leverage th

### Observed examples

- **REFERENCE** CVE-2022-42745 · **DESCRIPTION** Recruiter software allows reading arbitrary files using XXE · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-42745
- **REFERENCE** CVE-2005-1306 · **DESCRIPTION** A browser control can allow remote attackers to determine the existence of files via Javascript containing XML script. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1306
- **REFERENCE** CVE-2012-5656 · **DESCRIPTION** XXE during SVG image conversion · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-5656
- **REFERENCE** CVE-2012-2239 · **DESCRIPTION** XXE in PHP application allows reading the application's configuration file. · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-2239
- **REFERENCE** CVE-2012-3489 · **DESCRIPTION** XXE in database server · **LINK** https://www.cve.org/CVERecord?id=CVE-2012-3489
- **REFERENCE** CVE-2012-4399 · **DESCRIPTION** XXE in rap

## Remediation

- **PHASE** Implementation System Configuration · **DESCRIPTION** Many XML parsers and validators can be configured to disable external entity expansion.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:610:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:610:VIEW ID:1003:ORDINAL:Primary NATURE:PeerOf:CWE ID:441:VIEW ID:1000

**Related attack patterns (CAPEC):** 221

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 43 · **ENTRY NAME** XML External Entities
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP24 · **ENTRY NAME** Tainted input to command

## Notes

::TYPE:Relationship:NOTE:CWE-918 (SSRF) and CWE-611 (XXE) are closely related, because they both involve web-related technologies and can launch outbound requests to unexpected destinations. However, XXE can be performed client-side, or in other contexts in which the software is not acting directly as a server, so the Server portion of the SSRF acronym does not necessarily apply.::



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
