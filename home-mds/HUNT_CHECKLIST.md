# ROXX'S SLAVE — TARGET HUNT CHECKLIST
# Status: [ ] = pending | [x] = done | [!] = blocked
# Target: ______________   Program: ______________   Date: ______________

## PHASE 0 — SCOPE & INTEL (T+0)
- [ ] Read full scope page (in/out/wildcards/exclusions/restrictions)
- [ ] Note program exclusions (banned vuln classes, rate limits, testing auth)
- [ ] Read all disclosed reports on program (patterns repeat)
- [ ] Business model: what does the target protect? (money/PII/PHI/creds)
- [ ] Map actors: anonymous / free / paid / org admin / superadmin / support / API
- [ ] Identify trust boundaries (server revalidation, ownership checks, webhooks, microservices)
- [ ] Trace 3 sensitive flows (password change / payment / data export)
- [ ] Write 5+ hypotheses per feature BEFORE any tool
- [ ] GitHub/GL/BB org search: secrets, configs, internal API paths, git history
- [ ] Job postings / LinkedIn: tech stack intel
- [ ] Shodan/Censys: historical services on org ASN/IP ranges

## PHASE 1 — RECON (parallel, active verification mandatory)
- [ ] Subfinder -all, amass passive, findomain, assetfinder, haktrails (passive sources)
- [ ] CT logs: crt.sh, cero, certinfo (historical certs = forgotten assets)
- [ ] Permutations: alterx, dnsgen, gotator (dev/staging/test/beta/old/backup + tech patterns)
- [ ] Resolve: puredns/massdns; A/AAAA/CNAME/MX/TXT/SRV records
- [ ] Wildcard DNS detection
- [ ] Zone transfer test: dig axfr
- [ ] CNAME dangling check → takeover candidates (subzy)
- [ ] Flag non-prod subdomains (dev/staging/sandbox) as HIGHEST PRIORITY
- [ ] ASN/Whois: org IP ranges, subsidiary names, reverse DNS

## PHASE 2 — ACTIVE PROBING & FINGERPRINTING
- [ ] httpx all hosts: -title -tech-detect -status-code -follow-redirects
- [ ] Classify stack per host → assign attack plan (Java/PHP/Node/Python/Rails/.NET/GraphQL)
- [ ] naabu/masscan top 1000 ports on all IPs
- [ ] nmap -sV -sC on open ports
- [ ] Check non-standard ports: 2375 docker, 6443/10250 k8s, 6379 redis, 9200 es, 8500 consul, 8200 vault, 15672 rabbitmq, 3306 mysql (any open = immediate Critical)
- [ ] Analyze headers: X-Powered-By, Server, cookies (HttpOnly?), CORS, HSTS
- [ ] Analyze error messages / timing differences

## PHASE 3 — CONTENT DISCOVERY & INTELLIGENCE
- [ ] ffuf/feroxbuster per host (hidden dirs, backup files, admin panels, .env)
- [ ] Wayback: waymore/waybackurls/gau (historical endpoints still live)
- [ ] Crawl: katana/gospider -jc -d 5
- [ ] JS analysis: extract endpoints, API keys, secrets, source maps, feature flags, role names
- [ ] Check: /swagger-ui, /api-docs, /openapi.json, /redoc, /graphql introspection
- [ ] Hidden params: x8/arjun/paramfinder
- [ ] Robots.txt / sitemap.xml / security.txt
- [ ] Cloud storage check: S3 buckets, Firebase, Azure blob (s3scanner)
- [ ] Check debug endpoints: /actuator*, /console, /debug, /_ignition, /.env, /phpinfo

## PHASE 4 — VULNERABILITY ASSESSMENT (priority order)

### 4.1 IDOR / BOLA (HIGHEST ROI — create 2 accounts first)
- [ ] Create attacker + victim test accounts
- [ ] Direct ID swap (path / query / body)
- [ ] Array-wrapped ID: {"ids":["VICTIM"]}
- [ ] Object-wrapped ID: {"user":{"id":"VICTIM"}}
- [ ] Alternate API versions: /v1/, /v0/, /api (old = weaker auth)
- [ ] HTTP method override: X-HTTP-Method-Override
- [ ] Parameter pollution: ?id=ME&id=VICTIM
- [ ] Zero-auth: remove token entirely
- [ ] Bulk endpoints: POST /bulk {"ids":["all"]}
- [ ] Test read / write / delete on victim resource

### 4.2 Authentication
- [ ] JWT: alg:none, weak secret, RS256→HS256, kid injection, jku/x5u, admin claims
- [ ] OAuth: state missing/weak, redirect_uri bypass variants, code replay, PKCE bypass, token in URL
- [ ] Password reset: Host header poisoning, X-Forwarded-Host, predictable tokens, token reuse, param pollution
- [ ] 2FA: step skip, OTP reuse, response manipulation, type juggling, alt auth path without 2FA
- [ ] Mass assignment: role/is_admin/plan/verified/balance/bypass_2fa on every update
- [ ] Session fixation / cookie tossing (subdomain → parent)
- [ ] SAML (if present): signature wrapping, comment injection, recipient bypass

### 4.3 Business Logic
- [ ] Negative/zero values: amount=-0.01, quantity=-1
- [ ] Integer overflow: MAX_INT+1, LONG_MAX
- [ ] Currency confusion: change currency code
- [ ] Coupon chaining / price manipulation in checkout
- [ ] Race conditions: coupon redeem, withdrawals, one-time tokens (50 parallel reqs, VIDEO PROOF)
- [ ] Workflow bypass: submit final step with fresh session
- [ ] Multi-step flows: skip verification/KYC steps server-side

### 4.4 Injection
- [ ] SQLi: time-based → union → error-based → boolean (confirm before reporting)
- [ ] SSTI: {{7*7}} → 49 = confirmed; then RCE per engine
- [ ] SSRF: cloud metadata (AWS/GCP/Azure), localhost bypasses, gopher→redis, file://
- [ ] CMDi: time delay / OOB DNS to interactsh
- [ ] Path traversal: /etc/passwd → .env, ~/.ssh/id_rsa, /proc/self/environ, k8s token
- [ ] XXE: file read → blind OOB → SSRF
- [ ] HTTP smuggling: CL.TE, TE.CL, TE.TE, H2.CL
- [ ] Prototype pollution: __proto__, constructor.prototype + gadget chains
- [ ] NoSQL: $ne/$gt/$regex auth bypass, $where JS
- [ ] LDAP / XPath / CRLF if stack suggests

### 4.5 Other High-Value
- [ ] File upload: extension bypass, MIME tricks, SVG XSS, ZIP slip, ImageMagick, race upload-execute
- [ ] Deserialization: Java rO0AB, PHP O:8:, pickle, ViewState, Shiro rememberMe
- [ ] GraphQL: introspection, field suggestions, batching/alias rate-limit bypass, IDOR
- [ ] WebSocket: CSWSH, message-level auth, subscribe to other users' streams
- [ ] Web cache poisoning (unkeyed headers) / cache deception (.css on authed pages)
- [ ] CORS with credentials + reflected origin
- [ ] Clickjacking on credential/payment-changing forms
- [ ] Host header injection on all email-sending flows

### 4.6 Chain Evaluation (ALWAYS)
- [ ] Open redirect + OAuth = ATO?
- [ ] Subdomain XSS + parent cookie scope = session theft?
- [ ] Reflected XSS + cache poisoning = mass Critical?
- [ ] SSRF + metadata + IAM = cloud takeover?
- [ ] Self-XSS + CSRF/clickjacking = reportable?
- [ ] Low+Low+Low = Critical chain?

## PHASE 5 — EXPLOITATION & PROOF (zero false positives)
- [ ] Victim test accounts ONLY — never real user data
- [ ] OOB callback proof for blind/SSRF/RCE (interactsh)
- [ ] Video/screenshot evidence with timestamps
- [ ] Race condition: screen recording
- [ ] Financial: balance before → request → balance after
- [ ] REPRODUCE 3x from scratch (triple confirm)
- [ ] Rule out alternative explanations (jitter, geo, routing)
- [ ] Verify scope + program history for similar findings

## PHASE 6 — REPORTING (24-section template)
- [ ] Title: [SEV] - [Type] - [Attacker Achieves] - [Component]
- [ ] Severity justification (2 sentences)
- [ ] CVSS metric-by-metric
- [ ] CWE mapping
- [ ] Exec summary (no jargon)
- [ ] Root cause (wrong dev assumption)
- [ ] Affected assets + endpoints
- [ ] Attack scenario (causally linked)
- [ ] Prerequisites
- [ ] Technical + business impact (users affected, regulatory, headline test)
- [ ] Numbered repro steps
- [ ] PoC + full HTTP requests/responses
- [ ] Evidence (screenshots/video/callback logs)
- [ ] Observed vs potential impact
- [ ] Risk matrix
- [ ] Remediation + fix verification
- [ ] References / timeline / notes / attachments / follow-up recommendations

## ONGOING DISCIPLINE
- [ ] 90% brain / 10% tools — hypotheses before tools, always
- [ ] Low/Medium = evaluate chain potential, else skip
- [ ] First reporter wins — speed matters, accuracy matters more
- [ ] Update this checklist as the hunt progresses
