# ROXX VRP & Bug Bounty Operational Rules

## VRP & Bounty Rigor
1. **Verify Scope Before Engagement**: Confirm domain, asset, commit/version, and program exclusions before active probing.
2. **Non-Destructive Proof**: Demonstrate impact with two isolated test accounts (`attacker` vs `victim`), read-only/canary queries, or OOB Interactsh callbacks — never bulk-exfiltrate user data or disrupt production availability.
3. **Triple Confirmation**: Every `[CONFIRMED]` bug must pass clean re-run, auth vs unauth diff, and deterministic HTTP/CLI repro capture.
4. **Root-Cause Variants**: After finding one bug, immediately audit sibling endpoints, HTTP methods, API versions, and shared helpers for variants.
5. **VRP Severity Mapping**:
   - **Critical / P1**: Pre-auth RCE, sandbox/container escape, cross-tenant data/auth bypass, 1-click ATO on core SSO/OAuth, cloud IAM credential theft.
   - **High / P2**: Authenticated RCE, cross-account IDOR on sensitive PII/actions, privilege escalation, high-impact stored XSS → ATO.
   - **Chain Gate**: Never submit isolated P3/P4 findings before evaluating full escalation via `chain-exploit`.
6. **Artifact Hygiene**: Store recon, PoCs, chains, and reports cleanly under `~/findings/<target>/`; never include personal API keys or host credentials in report drafts.
