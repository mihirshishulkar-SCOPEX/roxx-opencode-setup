---
name: vuln-hunter
description: >-
  Use this skill when testing a mapped target endpoint, API, auth flow, or
  feature for high/critical vulnerabilities (JWT/OAuth, IDOR/BOLA, SSRF/cloud
  metadata, SQLi/XSS/SSTI, race conditions, deserialization, LLM/MCP flaws).
---

# Targeted Vulnerability Hunter

Select and read ONLY the matching reference module under `./references/` for the attack surface you are actively testing:

- **JWT / OAuth / SAML / SSO**: [DEVIL_JWT_OAUTH.md](./references/DEVIL_JWT_OAUTH.md)
- **ATO / Password Reset / MFA / Session**: [DEVIL_ATO_MFA.md](./references/DEVIL_ATO_MFA.md)
- **SSRF & Cloud Metadata (AWS/GCP/Azure)**: [DEVIL_CLOUD_SSRF.md](./references/DEVIL_CLOUD_SSRF.md)
- **REST / GraphQL / gRPC / WebSocket / IDOR**: [DEVIL_API_GRAPHQL.md](./references/DEVIL_API_GRAPHQL.md)
- **Deserialization / File Upload / Path Traversal**: [DEVIL_DESERIAL_UPLOAD.md](./references/DEVIL_DESERIAL_UPLOAD.md)
- **Race Conditions & Business Logic**: [DEVIL_RACE_LOGIC.md](./references/DEVIL_RACE_LOGIC.md)
- **AI / LLM / Agent / MCP Exploitation**: [DEVIL_LLM_AI.md](./references/DEVIL_LLM_AI.md)

## Workflow
1. Pick the highest-impact vector matching the observed endpoint behavior.
2. Run minimal, deterministic probes comparing two distinct accounts (`attacker` vs `victim`) or OOB callbacks (`interactsh`).
3. Confirm repeatability, capture raw request/response proof in `~/findings/<target>/pocs/`, and escalate via `chain-exploit` before reporting.
