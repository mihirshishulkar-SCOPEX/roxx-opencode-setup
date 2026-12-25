---
name: payload-subdomain-takeover
description: "Subdomain Takeover Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Subdomain Takeover Playbook and verifying injection points."
---

# Subdomain Takeover Playbook

**ID:** PAYLOAD-subdomain-takeover  ·  **Category:** payload  ·  **Tags:** payload, subdomain-takeover, dns, recon

**Tags:** subdomain-takeover, dns, recon

**Detection:** dangling CNAMEs to unclaimed services — S3, GitHub Pages, Heroku, Azure (`*.azurewebsites.net`, `cloudapp.azure.com`), Shopify, Fastly, CloudFront, Netlify, Vercel, Surge, Zendesk, Tumblr, WordPress.com, Agora, Cargo, Unbounce, Statuspage, Readthedocs, Pantheon, Sendgrid.

**Steps**
1. Enumerate subdomains (subfinder, amass, crt.sh, DNS brute).
2. Resolve CNAMEs and fingerprints (`dnsx`, `subzy`, `nuclei -t takeovers`).
3. Confirm NXDOMAIN + service error page ("NoSuchBucket", "There isn't a GitHub Pages site here", 404).
4. Claim the resource in a **safe lab-owned account** and serve only a harmless verification file/token to prove control.

**Other DNS issues:** dangling NS/MX, zone transfer, subdomain wildcard, typosquats, SPF/DKIM/DMARC weaknesses (spoofing).

**Validation:** prove control of the dangling host with static harmless content (unique token). Remove it after reporting.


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
