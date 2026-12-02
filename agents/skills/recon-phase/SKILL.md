---
name: recon-phase
description: >-
  Use this skill when starting reconnaissance on a new bug bounty or VRP target
  domain, ASN, or repository to map subdomains, live HTTP services, historical
  URLs, parameters, and JavaScript endpoints/secrets in parallel.
---

# Recon Phase Runbook

For full payload pipelines and advanced enumeration, read [DEVIL_RECON_MASTER.md](./references/DEVIL_RECON_MASTER.md).

## Execution Steps
1. Initialize target workspace and record active target:
   ```bash
   TARGET="<domain>"
   echo "$TARGET" > ~/.roxx-slave/current_target
   OUT=~/findings/$TARGET/recon
   mkdir -p ~/findings/$TARGET/{recon,critical,high,chains,pocs}
   ```
2. Run passive + active discovery in parallel:
   ```bash
   subfinder -d "$TARGET" -all -silent | anew "$OUT/subs.txt" &
   assetfinder --subs-only "$TARGET" 2>/dev/null | anew "$OUT/subs.txt" &
   waybackurls "$TARGET" 2>/dev/null | anew "$OUT/urls.txt" &
   gau "$TARGET" --threads 5 2>/dev/null | anew "$OUT/urls.txt" &
   wait
   ```
3. Probe live hosts and fingerprint tech stack:
   ```bash
   httpx -l "$OUT/subs.txt" -silent -sc -title -td -cl -location -o "$OUT/live.txt"
   ```
4. Crawl live apps and extract JS endpoints/secrets:
   ```bash
   katana -list "$OUT/live.txt" -jc -d 3 -silent -o "$OUT/crawl.txt"
   ```
5. Prioritize targets: auth/SSO endpoints, `/api/`, `/graphql`, admin/internal portals, cloud buckets, Swagger/OpenAPI specs, and non-prod (`dev`/`staging`/`qa`) hosts.
