---
name: payload-deserialization
description: "Insecure Deserialization Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Insecure Deserialization Playbook and verifying injection points."
---

# Insecure Deserialization Playbook

**ID:** PAYLOAD-deserialization  ·  **Category:** payload  ·  **Tags:** payload, deserialization, rce, java, php, python

**Tags:** deserialization, rce, java, php, python

**Identify** serialized inputs: Java `rO0AB`, `aced0005`; PHP `O:`, `a:`, `s:`; .NET `AAEAAAD/////`; Python pickle `\x80`; Ruby `Marshal`; JSON with `__type`, `$type`; YAML (`!!python/object`).

**Sinks:** cookies, view state, message queues, API bodies, RMI/JMX, cache keys, import/export files.

**Tools**
- Java: ysoserial (`CommonsCollections`, `Spring`, `Hibernate`), marshalsec, JNDI (log4shell).
- .NET: ysoserial.net (`ObjectDataProvider`, `WindowsIdentity`, `PSObject`, `TypeConfuseDelegate`).
- PHP: PHPGGC (`Laravel/RCE`, `Symfony/RCE`, `Monolog/RCE`), phar metadata.
- Python: pickle RCE, PyYAML `load()`.
- Ruby: Marshal gadgets.
- Node: node-serialize (`_$$ND_FUNC$$_`), `serialize-javascript`.

**Validation:** DNS/HTTP OOB callback or harmless command (`id`/`nslookup`) in authorized lab. Do not weaponize beyond proof.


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
