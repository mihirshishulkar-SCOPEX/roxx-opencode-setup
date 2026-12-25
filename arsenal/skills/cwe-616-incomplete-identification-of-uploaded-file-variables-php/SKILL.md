---
name: cwe-616-incomplete-identification-of-uploaded-file-variables-php
description: "CWE-616 — Incomplete Identification of Uploaded File Variables (PHP). Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-616 — Incomplete Identification of Uploaded File Variables (PHP)

**ID:** CWE-616  ·  **Category:** cwe  ·  **Tags:** cwe, variant, incomplete, identification, uploaded, file, variables

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The PHP application uses an old method for processing uploaded files by referencing the four global variables that are set for each file (e.g. $varname, $varname_size, $varname_name, $varname_type).

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Files or Directories · **IMPACT** Modify Files or Directories · **NOTE** These variables could be overwritten by attackers via POST requests, cookies, or other methods, causing the application to read or process unauthorized files.

### Observed examples

- **REFERENCE** CVE-2002-1460 · **DESCRIPTION** Forum does not properly verify whether a file was uploaded or if the associated variables were set by POST, allowing remote attackers to read arbitrary files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1460
- **REFERENCE** CVE-2002-1759 · **DESCRIPTION** Product doesn't check if the variables for an upload were set by uploading the file, or other methods such as $_POST. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1759
- **REFERENCE** CVE-2002-1710 · **DESCRIPTION** Product does not distinguish uploaded file from other files. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1710

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use PHP 4 or later.
- **PHASE** Architecture and Design · **DESCRIPTION** If you must support older PHP versions, write your own version of is_uploaded_file() and run it against $HTTP_POST_FILES['userfile']))
- **PHASE** Implementation · **DESCRIPTION** For later PHP versions, reference uploaded files using the $HTTP_POST_FILES or $_FILES variables, and use is_uploaded_file() or move_uploaded_file() to ensure that you are dealing with an uploaded file.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:473:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Incomplete Identification of Uploaded File Variables (PHP)
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP25 · **ENTRY NAME** Tainted input to variable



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
