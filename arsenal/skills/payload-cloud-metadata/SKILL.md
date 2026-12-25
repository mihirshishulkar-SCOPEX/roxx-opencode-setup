---
name: payload-cloud-metadata
description: "Cloud Metadata & SSRF Chaining Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Cloud Metadata & SSRF Chaining Playbook and verifying injection points."
---

# Cloud Metadata & SSRF Chaining Playbook

**ID:** PAYLOAD-cloud-metadata  ·  **Category:** payload  ·  **Tags:** payload, cloud, ssrf, metadata

**Tags:** cloud, ssrf, metadata

**Endpoints**
- AWS IMDSv1: `http://169.254.169.254/latest/meta-data/` (iam/security-credentials/<role>), user-data.
- AWS IMDSv2: `PUT /latest/api/token` with `X-aws-ec2-metadata-token-ttl-seconds`.
- GCP: `http://metadata.google.internal/computeMetadata/v1/` header `Metadata-Flavor: Google`.
- Azure: `http://169.254.169.254/metadata/instance?api-version=2021-01-01` header `Metadata: true`.
- DigitalOcean: `http://169.254.169.254/metadata/v1/`.
- Alibaba: `http://100.100.100.200/latest/meta-data/`.
- Oracle: `http://192.0.0.192/opc/v1/`.
- K8s: `https://kubernetes.default.svc`, service account token at `/var/run/secrets/kubernetes.io/serviceaccount/token`.

**SSRF to creds chain:** find URL fetch → redirect/allowlist bypass → metadata hit → temporary credentials → verify minimal read-only permission (e.g. STS get-caller-identity) → report. Do not use the credentials beyond proof.

**Also:** ECS task metadata `169.254.170.2`, Lambda env vars, Cloud Run `metadata.google.internal`, Docker socket `http://localhost:2375/`, Redis/etcd/Consul.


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
