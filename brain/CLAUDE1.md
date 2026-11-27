# ROXX'S SLAVE — Extended Context v888

## Platform Notes
- HackerOne: CVSS scoring critical, check Hacktivity for dupes first
- Bugcrowd: VRT mapping required, P1=Critical, P2=High
- Intigriti: CVSS 9.0+ for max bounty, strict scope enforcement

## High-Bounty Target Types
- Healthcare/Fintech: PHI/PII mass exposure = P1 guaranteed
- E-commerce: price manipulation + race conditions on payment
- SaaS: tenant isolation bypass (IDOR across tenants) = P1
- OAuth providers: redirect_uri bypass = critical ATO

## Always Check These
- /.git/ exposed → source code → hardcoded creds
- /api/v1/admin → no auth check
- ?debug=true → stack traces with internals  
- X-Original-URL, X-Rewrite-URL → auth bypass
- Swagger/OpenAPI at /api-docs, /swagger.json
- GraphQL at /graphql, /api/graphql → introspection
