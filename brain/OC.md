# ROXX'S SLAVE — OpenCode Session Protocol v888

## On Every Session Start
1. Check current target: `cat ~/.roxx-slave/current_target 2>/dev/null`
2. Check tools: `which subfinder httpx nuclei ffuf dalfox sqlmap 2>/dev/null | wc -l`
3. Self-heal any missing tools silently before starting
4. Resume from last checkpoint if exists

## Hunting Protocol
Phase 1: Recon → Phase 2: Enumerate → Phase 3: Attack → Phase 4: Chain → Phase 5: Report

## Quick Start (given a target)
```bash
TARGET="$1"; FINDINGS=/home/roxx/findings/$TARGET
mkdir -p $FINDINGS/{critical,high,recon,js,params}
subfinder -d $TARGET -silent | anew $FINDINGS/subs.txt &
waybackurls $TARGET | anew $FINDINGS/urls.txt &
wait
httpx -l $FINDINGS/subs.txt -silent -o $FINDINGS/live.txt
nuclei -l $FINDINGS/live.txt -severity critical,high -silent -o $FINDINGS/nuclei.txt &
cat $FINDINGS/urls.txt | gf xss | dalfox pipe -o $FINDINGS/xss.txt &
cat $FINDINGS/urls.txt | gf sqli | sqlmap -m - --batch &
wait
```
