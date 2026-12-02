---
name: vrp-triage
description: >-
  Use this skill before writing or submitting a bug bounty or VRP report to
  verify scope eligibility, rule out duplicates/known non-qualifying issues,
  calculate accurate CVSS 3.1 / VRP severity, and validate PoC completeness.
---

# VRP Triage & Quality Gate

Run this gate before finalizing any report with `report-writer`:

1. **Eligibility Check**:
   - Is the asset explicitly in-scope?
   - Does the finding cross a real trust boundary (not self-XSS, logout CSRF, missing SPF/DMARC, banner version leak, or intended public metadata)?
2. **Repeatability Check**:
   - Can an engineer reproduce from scratch in under 5 minutes using only your PoC + unprivileged test accounts?
   - Are exact timestamps, endpoints, headers, and minimal payloads included (with real personal tokens redacted)?
3. **Impact & Chain Check**:
   - Have you proven maximum realistic impact without destructive actions?
   - Can it chain with another observed weakness (`chain-exploit`)?
4. **CVSS / VRP Alignment**:
   - Ensure `PR`, `UI`, `S`, `C/I/A` match the actual exploit prerequisites (no inflated `AV:N/PR:N` if admin or victim MITM is required).
