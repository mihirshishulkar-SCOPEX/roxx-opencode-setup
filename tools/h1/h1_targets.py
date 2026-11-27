#!/usr/bin/env python3
"""
HackerOne Target Fetcher — ROXX Bug Bounty Toolkit
Fetches all accessible programs, scope assets, and structured target data.
Usage: python3 h1_targets.py [OPTIONS]
"""

import os
import sys
import json
import time
import argparse
import requests
from pathlib import Path

CONFIG_PATH = Path.home() / ".config" / "h1" / "config.json"
H1_BASE = "https://api.hackerone.com/v1"

# ── Config ────────────────────────────────────────────────────────────────────

def load_config() -> dict:
    env_user = os.environ.get("H1_USERNAME", "")
    env_token = os.environ.get("H1_TOKEN", "")
    if env_user and env_token:
        return {"username": env_user, "api_token": env_token}

    if CONFIG_PATH.exists():
        cfg = json.loads(CONFIG_PATH.read_text())
        if cfg.get("api_token"):
            return cfg
    print("[!] No credentials found. Set H1_USERNAME + H1_TOKEN env vars, or populate ~/.config/h1/config.json")
    sys.exit(1)


def get_session(cfg: dict) -> requests.Session:
    s = requests.Session()
    username = cfg.get("username") or ""
    token = cfg["api_token"]
    s.auth = (username, token)
    s.headers.update({
        "Accept": "application/json",
        "Content-Type": "application/json",
    })
    return s


# ── API helpers ───────────────────────────────────────────────────────────────

def paginate(session: requests.Session, url: str, params: dict = None) -> list:
    results = []
    params = params or {}
    params.setdefault("page[size]", 100)
    while url:
        r = session.get(url, params=params)
        if r.status_code == 401:
            print("[!] 401 Unauthorized — check your username/token")
            sys.exit(1)
        if r.status_code == 429:
            retry = int(r.headers.get("Retry-After", 60))
            print(f"[~] Rate limited. Sleeping {retry}s…")
            time.sleep(retry)
            continue
        r.raise_for_status()
        data = r.json()
        results.extend(data.get("data", []))
        url = data.get("links", {}).get("next")
        params = {}  # next URL already has params embedded
    return results


def fetch_me(session: requests.Session) -> dict:
    r = session.get(f"{H1_BASE}/me")
    if r.status_code == 401:
        print("[!] 401 — wrong username or token")
        sys.exit(1)
    r.raise_for_status()
    return r.json().get("data", {})


def fetch_programs(session: requests.Session) -> list:
    return paginate(session, f"{H1_BASE}/hackers/me/programs")


def fetch_scope(session: requests.Session, handle: str) -> list:
    return paginate(session, f"{H1_BASE}/programs/{handle}/structured_scopes")


def fetch_opportunities(session: requests.Session) -> list:
    return paginate(session, f"{H1_BASE}/opportunities/programs", {"filter[open_for_submission]": True})


# ── Formatting ────────────────────────────────────────────────────────────────

def format_program(p: dict, show_scope: bool, session: requests.Session) -> dict:
    attrs = p.get("attributes", {})
    handle = attrs.get("handle", "")
    bounties = attrs.get("offers_bounties", False)
    state = attrs.get("submission_state", "unknown")
    currency = attrs.get("currency", "USD")

    entry = {
        "handle": handle,
        "name": attrs.get("name", ""),
        "submission_state": state,
        "offers_bounties": bounties,
        "currency": currency,
        "url": f"https://hackerone.com/{handle}",
    }

    if attrs.get("bounty_table"):
        table = attrs["bounty_table"]
        entry["min_bounty"] = table.get("low", {}).get("minimum")
        entry["max_bounty"] = table.get("critical", {}).get("maximum")

    if show_scope and state in ("open", "soft_launched"):
        try:
            scopes = fetch_scope(session, handle)
            in_scope = []
            for s in scopes:
                sa = s.get("attributes", {})
                if sa.get("eligible_for_submission"):
                    in_scope.append({
                        "asset": sa.get("asset_identifier"),
                        "type": sa.get("asset_type"),
                        "max_severity": sa.get("max_severity"),
                        "bounty": sa.get("eligible_for_bounty"),
                    })
            entry["scope"] = in_scope
        except Exception:
            entry["scope"] = []

    return entry


def print_table(programs: list):
    print(f"\n{'HANDLE':<30} {'STATE':<15} {'BOUNTY':<8} {'URL'}")
    print("─" * 90)
    for p in programs:
        bounty = "YES" if p.get("offers_bounties") else "no"
        print(f"{p['handle']:<30} {p['submission_state']:<15} {bounty:<8} {p['url']}")
    print(f"\n  Total: {len(programs)} programs\n")


def print_scope_list(programs: list):
    for p in programs:
        if not p.get("scope"):
            continue
        print(f"\n┌─ {p['name']} ({p['handle']})")
        for s in p["scope"]:
            sev = s.get("max_severity", "?")
            bounty = "💰" if s.get("bounty") else "  "
            print(f"│  {bounty} [{s['type']:<20}] {s['asset']}  (max: {sev})")
        print("└" + "─" * 60)


# ── Main ──────────────────────────────────────────────────────────────────────

def main():
    ap = argparse.ArgumentParser(
        description="HackerOne target fetcher — pulls your enrolled programs + scope",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python3 h1_targets.py                        # list all programs
  python3 h1_targets.py --scope                # list programs + their in-scope assets
  python3 h1_targets.py --bounty-only          # only bounty-paying programs
  python3 h1_targets.py --state open           # filter by submission state
  python3 h1_targets.py --json out.json        # dump everything to JSON
  python3 h1_targets.py --assets-only          # flat list of all in-scope assets
  python3 h1_targets.py --opportunities        # public open programs (no enrollment needed)
""")
    ap.add_argument("--scope",        action="store_true", help="fetch and show in-scope assets per program")
    ap.add_argument("--bounty-only",  action="store_true", help="show only bounty-paying programs")
    ap.add_argument("--state",        default=None,        help="filter by state: open | paused | soft_launched | closed")
    ap.add_argument("--json",         metavar="FILE",      help="save full output as JSON")
    ap.add_argument("--assets-only",  action="store_true", help="print flat list of all in-scope asset identifiers")
    ap.add_argument("--opportunities",action="store_true", help="fetch public opportunity programs instead")
    ap.add_argument("--username",     metavar="USER",      help="H1 username (overrides config)")
    ap.add_argument("--token",        metavar="TOKEN",     help="H1 API token (overrides config)")
    args = ap.parse_args()

    cfg = load_config()
    if args.username:
        cfg["username"] = args.username
    if args.token:
        cfg["api_token"] = args.token

    session = get_session(cfg)

    # Identify self
    me = fetch_me(session)
    username = me.get("attributes", {}).get("username", cfg.get("username", "unknown"))
    print(f"[+] Authenticated as: {username}")

    # Fetch programs
    if args.opportunities:
        print("[*] Fetching public opportunities…")
        raw = fetch_opportunities(session)
    else:
        print("[*] Fetching enrolled programs…")
        raw = fetch_programs(session)

    if not raw:
        print("[!] No programs returned. Check enrollment or try --opportunities")
        sys.exit(0)

    print(f"[+] Got {len(raw)} programs. Processing…")

    programs = []
    need_scope = args.scope or args.assets_only
    for i, p in enumerate(raw):
        entry = format_program(p, need_scope, session)

        if args.bounty_only and not entry.get("offers_bounties"):
            continue
        if args.state and entry.get("submission_state") != args.state:
            continue

        programs.append(entry)
        if need_scope:
            n = entry.get("scope", [])
            print(f"  [{i+1}/{len(raw)}] {entry['handle']} — {len(n)} in-scope assets", end="\r")

    print()

    if args.assets_only:
        assets = []
        for p in programs:
            for s in p.get("scope", []):
                if s.get("asset"):
                    assets.append(s["asset"])
        print("\n".join(sorted(set(assets))))
        if args.json:
            Path(args.json).write_text(json.dumps(assets, indent=2))
            print(f"\n[+] Saved {len(assets)} assets → {args.json}")
        return

    # Display
    if args.scope:
        print_scope_list(programs)
    else:
        print_table(programs)

    # Save JSON
    if args.json:
        Path(args.json).write_text(json.dumps(programs, indent=2))
        print(f"[+] Saved {len(programs)} programs → {args.json}")


if __name__ == "__main__":
    main()
