---
name: stack-drupal
description: "Drupal — Testing Playbook — fingerprinting, attack surface, known vulnerability classes, endpoints, test commands and chaining for this technology."
---

# Drupal — Security Testing Playbook

**ID:** STACK-drupal  ·  **Category:** stack  ·  **Tags:** stack, drupal, cms

**Category:** CMS

## Fingerprint

X-Generator: Drupal, /sites/default/files, /core/, CHANGELOG.txt

## High-value paths

- `/CHANGELOG.txt`
- `/core/CHANGELOG.txt`
- `/user/login`
- `/node/1`
- `/rest/`
- `/jsonapi/`
- `/sites/default/settings.php`
- `/sites/default/files/`
- `/admin/config`

## Vulnerability focus

- Drupalgeddon 1/2/3 (CVE-2014-3704, CVE-2018-7600, CVE-2018-7602)
- JSON:API / REST user & node enumeration
- PHP filter / Twig SSTI (CVE-2019-6340 etc.)
- File upload defaults & .htaccess bypass
- Anonymous user enumeration via /user/1
- Outdated modules

## Tooling

- droopescan
- nuclei -t drupal
- ffuf
- searchsploit drupal

## Generic checks

- [ ] Confirm the version/fingerprint and map it to known CVEs (nuclei, searchsploit, vendor advisories).
- [ ] Test authentication/authorization on every discovered endpoint (two accounts, different roles).
- [ ] Check exposed configs, backups, debug endpoints and default credentials.
- [ ] Validate any candidate with a minimal reproducible PoC before reporting.

## Reporting cue

Describe the affected component, version evidence, exact request/response, and the concrete impact for a Drupal deployment.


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
