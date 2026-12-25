---
name: cwe-918-server-side-request-forgery
description: "CWE-918 — Server-Side Request Forgery. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-918 — Server-Side Request Forgery

**ID:** CWE-918  ·  **Category:** cwe  ·  **Tags:** cwe, base, server, side, request, forgery

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The web server receives a URL or similar request from an upstream component and retrieves the contents of this URL, but it does not sufficiently ensure that the request is being sent to the expected destination.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

**Alternate terms**

- **TERM** XSPA · **DESCRIPTION** Cross Site Port Attack
- **TERM** SSRF · **DESCRIPTION** Server-Side Request Forgery

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data
- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** By providing URLs to unexpected hosts or ports, attackers can make it appear that the server is sending the request, possibly bypassing access controls such as firewalls that prevent the attackers from accessing the URLs directly. The server can be used as a proxy to conduct port scanning of hosts in internal networks, use other URLs such as that can access documents on the system (using file://), or use other protocols such as gopher:// or tftp://, which may provide greater control over the contents of requests.

### Observed examples

- **REFERENCE** CVE-2026-33626 · **DESCRIPTION** SSRF in LLM toolkit accesses arbitrary URLs for images, as exploited in the wild in April 2026 to conduct port scanning [REF-1519] · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-33626
- **REFERENCE** CVE-2024-3095 · **DESCRIPTION** SSRF in LLM application development framework because the URL retriever allows connections to local addresses using a crafted Location header · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-3095
- **REFERENCE** CVE-2023-32786 · **DESCRIPTION** Chain: LLM integration framework has prompt injection (CWE-1427) that allows an attacker to force the service to retrieve data from an arbitrary URL, essentially providing SSRF (CWE-918) and potentially injecting content into downstream tasks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-32786
- **REFERENCE** CVE-2021-26855 · **DESCRIPTION** Server Side 

## Remediation

- **PHASE** Implementation Operation · **DESCRIPTION** If there is a known list of applications, IP, hostname, and/or domains to which the product is allowed to communicate, then use allowlists to ensure that outgoing requests are restricted to these known entities. The allowlists could be in the application code or possibly enforced by firewalls or network segmentation [REF-1511].
- **PHASE** Implementation Operation · **DESCRIPTION** If the product is expected to be able to connect to arbitrary IP addresses or domains, consider using a denylist that includes private network addresses, internal domain names, etc. The denylist could be in the application code or possibly enforced by firewalls or network segmentation [REF-1511]. · **EFFECTIVENESS** Moderate
- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Assume all input is malicious. Use an accept known good input validation strategy, i.e., use a list of acceptable inputs that strictly conform to specifications. Reject any input that does not strictly conform to specifications, or transform it into something that does. When performing input validation, consider all potentially relevant properties, including length, type of input, the full range of acceptable values, missing or extra inputs, syntax, consistency across related fields, and conformance to business rules. As an example of business rule logic, boat may be syntactically valid because it only contains alphanumeric characters, but it is no

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:441:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:610:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 664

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
