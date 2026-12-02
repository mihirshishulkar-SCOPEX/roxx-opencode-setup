---
name: vrp-hunter
description: >-
  Use this skill for Vulnerability Reward Programs (Google VRP, Chrome/V8 VRP,
  Android VRP, MSRC, AWS/GCP/Azure Cloud VRP) and high-signal bug bounty hunts
  (HackerOne, Bugcrowd, Intigriti, Synack) requiring strict scope validation,
  non-destructive PoC verification, root-cause isolation, and VRP-grade triage.
---

# VRP & Bug Bounty Hunter Protocol

## 1. Scope & Eligibility Gate (Run First)
Before sending packets or inspecting targets:
1. Verify exact in-scope domains, apps, repos, or binaries (`~/.roxx-slave/current_target` or program policy).
2. Flag known VRP exclusions early:
   - Self-XSS, clickjacking on non-sensitive actions, missing headers without exploit chain, CSRF on logout, rate-limiting without auth bypass, version banners without vulnerable code path.
   - Out-of-scope third-party SaaS endpoints (CNAMEs/hosted widgets unless explicitly covered).
3. Identify VRP class & reward driver:
   - **Web / Cloud VRP**: Cross-tenant isolation bypass, SSRF → metadata/internal RPC, OAuth/SSO ATO, authz bypass, SQLi/RCE, sensitive PII/secret exposure.
   - **Client / Browser / OS VRP**: Renderer/sandbox escape, UAF/OOB R/W, privilege escalation, intent/deep-link hijacking, signature/policy bypass.
   - **MSRC / Enterprise**: Tenant boundary escape, Entra/OAuth token resurrection, privilege elevation across RBAC roles.

## 2. Minimal Non-Destructive PoC Discipline
- Prove impact with **canary / read-only / self-owned test accounts** — never dump bulk third-party user PII or modify production state beyond two isolated test accounts (`attacker` vs `victim`).
- For RCE/SSRF: prove execution/reachability cleanly (`id`, `whoami`, DNS/HTTP OOB callback via Interactsh, or version/metadata key names without exfiltrating full secrets).
- Triple-confirm every candidate before marking `[CONFIRMED]`:
  1. Re-run with fresh session/clean headers (rule out caching/stale auth).
  2. Compare authorized vs unauthorized response diff (`victim` vs `attacker` vs `unauth`).
  3. Capture exact HTTP request/response or deterministic CLI reproducer.

## 3. Root-Cause & Variant Discovery
Once one bug is confirmed, hunt variants in the same codebase/API:
- Same middleware/auth check missing on sibling HTTP methods (`GET`/`POST`/`PUT`/`PATCH`/`DELETE`), API versions (`/v1/` vs `/v2/`), or GraphQL/gRPC equivalents.
- Same parser/deserializer/redirect helper imported across other endpoints.

## 4. VRP Submission Package
Write validated findings to `~/findings/<target>/` with:
- **Title**: `[Severity] <Vuln Class> in <Component/Endpoint> allows <Concrete Impact>`
- **Root Cause**: Exact file/function/header/parameter flaw.
- **Attack Scenario & Impact**: Realistic attacker prerequisites + security boundary crossed (CVSS 3.1 / VRP tier).
- **Deterministic Reproduction**: Step-by-step `curl` / Python script / minimal HTML PoC.
- **Remediation**: Concrete code/config fix.
