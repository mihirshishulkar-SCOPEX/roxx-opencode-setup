---
name: stack-kubernetes
description: "Kubernetes — Testing Playbook — fingerprinting, attack surface, known vulnerability classes, endpoints, test commands and chaining for this technology."
---

# Kubernetes — Security Testing Playbook

**ID:** STACK-kubernetes  ·  **Category:** stack  ·  **Tags:** stack, kubernetes, cloud-native

**Category:** Cloud Native

## Fingerprint

Kubernetes, kubelet, api.Cluster, etcd

## High-value paths

- `/api/v1/namespaces`
- `/api/v1/nodes`
- `/version`
- `/metrics`
- `/pods`
- `/healthz`

## Vulnerability focus

- Anonymous API access / RBAC misconfig
- Kubelet port 10250/10255 exec & logs
- etcd unauth access (2379/2380)
- Exposed service account tokens
- Ingress / dashboard exposures
- Container escape & privileged pods

## Tooling

- kubectl
- kube-hunter
- kube-bench
- nuclei -t k8s

## Generic checks

- [ ] Confirm the version/fingerprint and map it to known CVEs (nuclei, searchsploit, vendor advisories).
- [ ] Test authentication/authorization on every discovered endpoint (two accounts, different roles).
- [ ] Check exposed configs, backups, debug endpoints and default credentials.
- [ ] Validate any candidate with a minimal reproducible PoC before reporting.

## Reporting cue

Describe the affected component, version evidence, exact request/response, and the concrete impact for a Kubernetes deployment.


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
