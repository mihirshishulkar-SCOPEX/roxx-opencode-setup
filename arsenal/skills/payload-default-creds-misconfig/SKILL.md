---
name: payload-default-creds-misconfig
description: "Default Credentials, Debug & Misconfiguration Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Default Credentials, Debug & Misconfiguration Playbook and verifying injection points."
---

# Default Credentials, Debug & Misconfiguration Playbook

**ID:** PAYLOAD-default-creds-misconfig  ·  **Category:** payload  ·  **Tags:** payload, defaults, misconfig, debug

**Tags:** defaults, misconfig, debug

**High-value targets**
- Admin panels: `/admin`, `/manage`, `/console`, `/actuator`, `/server-status`, `/phpinfo.php`, `/debug`, `/metrics`.
- Default creds: router/IoT, Jenkins, Tomcat manager, Grafana, Kibana, RabbitMQ, Redis, MongoDB, Elasticsearch, phpMyAdmin, adminer, Jupyter, Airflow, Docker API.
- Files: `.env`, `.git/config`, `wp-config.php`, `config.json`, `backup.zip`, `.DS_Store`, `swagger.json`.
- Cloud: open S3/GCS buckets, Azure blobs, exposed Metadata endpoints.
- Framework debug: Django DEBUG=True, Laravel Ignition, Symfony profiler, Rails dev, Next.js source maps, GraphQL playground, Spring Boot actuator `/env`, `/heapdump`.

**Method:** content discovery (ffuf/feroxbuster with custom wordlists), Google/GitHub dorks, portscan, version-based CVEs (nuclei), directory listing, HTTP methods (`OPTIONS`, `TRACE`).

**Validation:** prove access to administrative functionality/data with minimal footprint; report exact endpoint.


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
