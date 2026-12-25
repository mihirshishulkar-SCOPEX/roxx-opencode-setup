---
name: cwe-1336-improper-neutralization-of-special-elements-used-in-a-t
description: "CWE-1336 — Improper Neutralization of Special Elements Used in a Template Engine. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1336 — Improper Neutralization of Special Elements Used in a Template Engine

**ID:** CWE-1336  ·  **Category:** cwe  ·  **Tags:** cwe, base, neutralization, special, elements, used, template, engine

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a template engine to insert or process externally-influenced input, but it does not neutralize or incorrectly neutralizes special elements or syntax that can be interpreted as template expressions or other code directives when processed by the engine.

### Extended description

In some cases, XSS-style attacks can work, which can obscure the root cause if the developer does not closely investigate the root cause of the error. Template engines can be used on the server or client, so both sides could be affected by injection. The mechanisms of attack or the affected technologies might be different, but the mistake is fundamentally the same.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** JavaScript · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Client Server · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Many web applications use template engines that allow developers to insert externally-influenced values into free text or messages in order to generate a full web page, document, message, etc. Such engines include Twig, Jinja2, Pug, Java Server Pages, FreeMarker, Velocity, ColdFusion, Smarty, and many others - including PHP itself. Some CMS (Content Management Systems) also use templates. Template engines often have their own custom command or expression language.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** The developer might choose a template engine that makes it easier for programmers to write vulnerable code.
- **PHASE** Implementation · **NOTE** The programmer might not use engine's built-in sandboxes or other capabilities to escape or otherwise prevent template injection from untrusted input.

**Alternate terms**

- **TERM** Server-Side Template Injection / SSTI · **DESCRIPTION** This term is used for injection into template engines being used by a server.
- **TERM** Client-Side Template Injection / CSTI · **DESCRIPTION** This term is used for injection into template engines being used by a client.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** If an attacker can influence input into a template before it is processed, then the attacker can invoke arbitrary expressions, i.e. perform injection attacks. For example, in some template languages, an attacker could inject the expression {{7*7}} and determine if the output returns 49 instead. The syntax varies depending on the language.

### Observed examples

- **REFERENCE** CVE-2024-34359 · **DESCRIPTION** Chain: Python bindings for LLM library do not use a sandboxed environment when parsing a template and constructing a prompt, allowing jinja2 Server Side Template Injection and code execution - one variant of a prompt injection attack. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-34359
- **REFERENCE** CVE-2017-16783 · **DESCRIPTION** server-side template injection in content management server · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-16783
- **REFERENCE** CVE-2020-9437 · **DESCRIPTION** authentication / identity management product has client-side template injection · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-9437
- **REFERENCE** CVE-2020-12790 · **DESCRIPTION** Server-Side Template Injection using a Twig template · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-12790
- **REFERENCE** CVE-2021-21244 · **DESCRIP

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Choose a template engine that offers a sandbox or restricted mode, or at least limits the power of any available expressions, function calls, or commands.
- **PHASE** Implementation · **DESCRIPTION** Use the template engine's sandbox or restricted mode, if available.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:94:VIEW ID:1000:ORDINAL:Primary

## Notes

::TYPE:Relationship:NOTE:Since expression languages are often used in templating languages, there may be some overlap with CWE-917 (Expression Language Injection). XSS (CWE-79) is also co-located with template injection.::TYPE:Maintenance:NOTE:The interrelationships and differences between CWE-917 and CWE-1336 need to be further clarified.::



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
