---
name: cwe-184-incomplete-list-of-disallowed-inputs
description: "CWE-184 — Incomplete List of Disallowed Inputs. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-184 — Incomplete List of Disallowed Inputs

**ID:** CWE-184  ·  **Category:** cwe  ·  **Tags:** cwe, base, incomplete, list, disallowed, inputs

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product implements a protection mechanism that relies on a list of inputs (or properties of inputs) that are not allowed by policy or otherwise require other action to neutralize before additional processing takes place, but the list is incomplete.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Developers often try to protect their products against malicious input by checking against lists of known bad inputs, such as special characters that can invoke new commands. However, such lists often only address the most well-known bad inputs. As a quick fix, developers might rely on these lists instead of addressing the root cause of the issue. See [REF-141].
- **PHASE** Architecture and Design · **NOTE** The design might rely solely on detection of malicious inputs as a protection mechanism.

**Alternate terms**

- **TERM** Denylist / Deny List · **DESCRIPTION** This is used by CWE and CAPEC instead of other commonly-used terms. Its counterpart is allowlist.
- **TERM** Blocklist / Block List · **DESCRIPTION** This is often used by security tools such as firewalls, email or web gateways, proxies, etc.
- **TERM** Blacklist / Black List · **DESCRIPTION** This term is frequently used, but usage has been declining as organizations have started to adopt other terms.

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** Exploitation of a vulnerability with commonly-used manipulations might fail, but minor variations might succeed.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **NOTE** Attackers may be able to find other malicious inputs that were not expected by the developer, allowing them to bypass the intended protection mechanism.

### Observed examples

- **REFERENCE** CVE-2024-6091 · **DESCRIPTION** Chain: AI agent platform does not restrict pathnames containing internal /./ sequences (CWE-55), leading to an incomplete denylist (CWE-184) that does not prevent OS command injection (CWE-78) · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-6091
- **REFERENCE** CVE-2024-4315 · **DESCRIPTION** Chain: API for text generation using Large Language Models (LLMs) does not include the Windows folder separator in its denylist (CWE-184) when attempting to prevent Local File Inclusion via path traversal (CWE-22), allowing deletion of arbitrary files on Windows systems. · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-4315
- **REFERENCE** CVE-2024-44335 · **DESCRIPTION** Chain: filter only checks for some shell-injection characters (CWE-184), enabling OS command injection (CWE-78) · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-44335
- *

## Remediation

- **PHASE** Implementation · **STRATEGY** Input Validation · **DESCRIPTION** Do not rely exclusively on detecting disallowed inputs. There are too many variants to encode a character, especially when different environments are used, so there is a high likelihood of missing some variants. Only use detection of disallowed inputs as a mechanism for detecting suspicious activity. Ensure that you are using other protection mechanisms that only identify good input - such as lists of allowed inputs - and ensure that you are properly encoding your outputs.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:1023:VIEW ID:1000 NATURE:CanPrecede:CWE ID:79:VIEW ID:1000:CHAIN ID:692 NATURE:CanPrecede:CWE ID:78:VIEW ID:1000 NATURE:CanPrecede:CWE ID:434:VIEW ID:1000 NATURE:CanPrecede:CWE ID:98:VIEW ID:1000

**Related attack patterns (CAPEC):** 120 15 182 3 43 6 71 73 85

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Incomplete Blacklist
- **TAXONOMY NAME** OpenSSF Secure Coding Guide for Python · **ENTRY ID** pyscg-0047 · **ENTRY NAME** Use Allow Lists Over Deny Lists

## Notes

::TYPE:Relationship:NOTE:Multiple interpretation errors can indirectly introduce inputs that should be disallowed. For example, a list of dangerous shell metacharacters might not include a metacharacter that only has meaning in one particular shell, not all of them; or a check for XSS manipulations might ignore an unusual construct that is supported by one web browser, but not others.::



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
