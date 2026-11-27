#!/usr/bin/env python3
"""
ROXXPOOL — Autonomous Multi-Account Antigravity & AI Token Vault & Auto-Rotator
Purpose-built for relentless bug hunting with zero prompt loss and 100% automatic failover.
"""

import os
import sys
import json
import time
import shutil
import re
import subprocess
import urllib.request
import urllib.parse
import argparse
from pathlib import Path
from datetime import datetime

CONFIG_DIR = Path(os.path.expanduser("~/.roxxpool"))
VAULT_FILE = CONFIG_DIR / "vault.json"
PID_FILE = CONFIG_DIR / "daemon.pid"
LOG_FILE = CONFIG_DIR / "roxxpool.log"

ANTIGRAVITY_CLIENT_ID = "1071006060591-tmhssin2h21lcre235vtolojh4g403ep.apps.googleusercontent.com"
GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token"

TARGET_TOKEN_PATHS = [
    Path("/root/.gemini/antigravity-cli/antigravity-oauth-token"),
    Path(os.path.expanduser("~/.gemini/antigravity-cli/antigravity-oauth-token")),
    Path("/home/roxx/.gemini/antigravity-cli/antigravity-oauth-token")
]

CLI_LOG_PATHS = [
    Path("/root/.gemini/antigravity-cli/cli.log"),
    Path(os.path.expanduser("~/.gemini/antigravity-cli/cli.log")),
    Path("/home/roxx/.gemini/antigravity-cli/cli.log")
]

EXHAUSTION_PATTERNS = [
    re.compile(r"RESOURCE_EXHAUSTED", re.IGNORECASE),
    re.compile(r"QuotaFailure", re.IGNORECASE),
    re.compile(r"status[:=\s]+429", re.IGNORECASE),
    re.compile(r"code[:=\s]+429", re.IGNORECASE),
    re.compile(r"httpStatus[:=\s]+429", re.IGNORECASE),
    re.compile(r"quota\s*exceeded", re.IGNORECASE),
    re.compile(r"rate\s*limit\s*reached", re.IGNORECASE),
    re.compile(r"rate\s*limit\s*exceeded", re.IGNORECASE),
    re.compile(r"RemainingFcaQuota[:=\s]+0", re.IGNORECASE),
]

def log(msg):
    ts = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    formatted = f"[{ts}] {msg}"
    print(formatted)
    try:
        CONFIG_DIR.mkdir(parents=True, exist_ok=True)
        with open(LOG_FILE, "a") as f:
            f.write(formatted + "\n")
    except Exception:
        pass

def init_vault():
    CONFIG_DIR.mkdir(parents=True, exist_ok=True)
    if not VAULT_FILE.exists():
        initial_data = {
            "active_account": None,
            "accounts": {}
        }
        with open(VAULT_FILE, "w") as f:
            json.dump(initial_data, f, indent=2)
    with open(VAULT_FILE, "r") as f:
        return json.load(f)

def save_vault(data):
    with open(VAULT_FILE, "w") as f:
        json.dump(data, f, indent=2)

def refresh_google_token(refresh_token):
    """Refreshes a Google OAuth access token using refresh_token."""
    payload = {
        "client_id": ANTIGRAVITY_CLIENT_ID,
        "grant_type": "refresh_token",
        "refresh_token": refresh_token
    }
    data = urllib.parse.urlencode(payload).encode("utf-8")
    req = urllib.request.Request(GOOGLE_TOKEN_URL, data=data, method="POST")
    req.add_header("Content-Type", "application/x-www-form-urlencoded")
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            res_json = json.loads(resp.read().decode("utf-8"))
            return res_json.get("access_token"), res_json.get("expires_in", 3600)
    except Exception as e:
        sys.stderr.write(f"[!] Error refreshing token: {e}\n")
        return None, 0

def sync_active_token_to_system(account_data):
    """Writes the active account token to all Antigravity CLI token paths."""
    token_obj = {
        "token": {
            "access_token": account_data["access_token"],
            "token_type": "Bearer",
            "refresh_token": account_data["refresh_token"],
            "expiry": account_data.get("expiry", "")
        },
        "auth_method": "consumer"
    }
    updated = []
    for path in TARGET_TOKEN_PATHS:
        try:
            path.parent.mkdir(parents=True, exist_ok=True)
            with open(path, "w") as f:
                json.dump(token_obj, f)
            os.chmod(path, 0o600)
            updated.append(str(path))
        except Exception:
            pass
    return updated

def cmd_import_current(args):
    """Imports whatever token is currently active in the CLI."""
    source_path = None
    for p in TARGET_TOKEN_PATHS:
        if p.exists():
            source_path = p
            break
    if not source_path:
        print("[-] No active antigravity-oauth-token file found to import.")
        sys.exit(1)

    with open(source_path, "r") as f:
        data = json.load(f)

    tok = data.get("token", {})
    acc_token = tok.get("access_token")
    ref_token = tok.get("refresh_token")
    expiry = tok.get("expiry", "")

    if not ref_token:
        print("[-] No refresh_token found in file.")
        sys.exit(1)

    name = args.name or f"acc_{int(time.time())}"
    vault = init_vault()
    vault["accounts"][name] = {
        "name": name,
        "access_token": acc_token,
        "refresh_token": ref_token,
        "expiry": expiry,
        "status": "healthy",
        "cooldown_until": 0,
        "request_count": 0,
        "added_at": datetime.now().isoformat()
    }
    if not vault["active_account"]:
        vault["active_account"] = name

    save_vault(vault)
    print(f"[+] Successfully imported active token as: '{name}'")
    print(f"[*] Total accounts in pool: {len(vault['accounts'])}")

def cmd_add(args):
    """Directly adds an account via raw refresh token or token JSON."""
    name = args.name
    ref_token = args.refresh_token
    acc_token = args.access_token

    if not ref_token and args.json_file:
        with open(args.json_file, "r") as f:
            raw = json.load(f)
            tok = raw.get("token", raw)
            ref_token = tok.get("refresh_token")
            acc_token = tok.get("access_token")

    if not ref_token:
        print("[-] Must provide --refresh-token or --json-file")
        sys.exit(1)

    if not acc_token:
        print("[*] Fetching fresh access token from Google OAuth endpoint...")
        new_acc, exp = refresh_google_token(ref_token)
        if not new_acc:
            print("[-] Failed to validate refresh token with Google.")
            sys.exit(1)
        acc_token = new_acc

    vault = init_vault()
    vault["accounts"][name] = {
        "name": name,
        "access_token": acc_token,
        "refresh_token": ref_token,
        "expiry": datetime.now().isoformat(),
        "status": "healthy",
        "cooldown_until": 0,
        "request_count": 0,
        "added_at": datetime.now().isoformat()
    }
    if not vault["active_account"]:
        vault["active_account"] = name
        sync_active_token_to_system(vault["accounts"][name])

    save_vault(vault)
    print(f"[+] Account '{name}' added successfully and saved to vault.")

def cmd_login(args):
    """Triggers genuine interactive Google OAuth flow for a new account without destroying pool."""
    name = args.name
    vault = init_vault()
    
    backup_file = CONFIG_DIR / "temp_backup_token.json"
    for p in TARGET_TOKEN_PATHS:
        if p.exists():
            shutil.copyfile(p, backup_file)
            try:
                os.remove(p)
            except Exception:
                pass

    print(f"\n[*] INITIATING OAUTH LOGIN FOR ACCOUNT: '{name}'")
    print("[*] Launching Antigravity authentication prompt...")
    print("[*] Complete the login in your browser when prompted below:\n")

    try:
        proc = subprocess.run(["agy", "--print", "ping"], check=False)
    except Exception as e:
        print(f"[!] Error launching agy: {e}")

    new_token_path = None
    for p in TARGET_TOKEN_PATHS:
        if p.exists():
            new_token_path = p
            break

    if new_token_path:
        with open(new_token_path, "r") as f:
            new_data = json.load(f)
        tok = new_data.get("token", {})
        if tok.get("refresh_token"):
            vault["accounts"][name] = {
                "name": name,
                "access_token": tok.get("access_token"),
                "refresh_token": tok.get("refresh_token"),
                "expiry": tok.get("expiry", ""),
                "status": "healthy",
                "cooldown_until": 0,
                "request_count": 0,
                "added_at": datetime.now().isoformat()
            }
            vault["active_account"] = name
            save_vault(vault)
            sync_active_token_to_system(vault["accounts"][name])
            print(f"\n[+] SUCCESS: Account '{name}' authenticated and added to pool!")
            if backup_file.exists():
                os.remove(backup_file)
            return

    print("\n[!] No new credentials captured.")
    if backup_file.exists():
        print("[*] Restoring previous token...")
        with open(backup_file, "r") as f:
            prev_data = json.load(f)
        for p in TARGET_TOKEN_PATHS:
            try:
                p.parent.mkdir(parents=True, exist_ok=True)
                with open(p, "w") as f:
                    json.dump(prev_data, f)
            except Exception:
                pass
        os.remove(backup_file)

def cmd_list(args=None):
    vault = init_vault()
    accounts = vault.get("accounts", {})
    active = vault.get("active_account")

    print("\n" + "=" * 65)
    print(f"{'STATUS':<8} | {'NAME':<15} | {'HEALTH':<10} | {'COOLDOWN':<15} | {'REQUESTS'}")
    print("=" * 65)
    if not accounts:
        print(" [!] No accounts registered in pool yet. Run 'roxxpool import-current' or 'roxxpool login'.")
    for name, acc in accounts.items():
        prefix = " ACTIVE " if name == active else "        "
        now = time.time()
        cd = acc.get("cooldown_until", 0)
        cd_str = "READY" if now >= cd else f"{int(cd - now)}s left"
        health = acc.get("status", "healthy")
        reqs = acc.get("request_count", 0)
        print(f"{prefix} | {name:<15} | {health:<10} | {cd_str:<15} | {reqs}")
    print("=" * 65)
    
    # Show daemon status
    if PID_FILE.exists():
        try:
            pid = int(open(PID_FILE).read().strip())
            os.kill(pid, 0)
            print(f"[*] Auto-Failover Daemon: RUNNING (PID {pid})")
        except Exception:
            print("[*] Auto-Failover Daemon: STOPPED")
    else:
        print("[*] Auto-Failover Daemon: STOPPED (Start with 'roxxpool start')")
    print()

def cmd_switch(args):
    name = args.name
    vault = init_vault()
    if name not in vault.get("accounts", {}):
        print(f"[-] Account '{name}' not found in vault.")
        sys.exit(1)

    acc = vault["accounts"][name]
    new_acc, _ = refresh_google_token(acc["refresh_token"])
    if new_acc:
        acc["access_token"] = new_acc
    
    vault["active_account"] = name
    save_vault(vault)
    updated = sync_active_token_to_system(acc)
    print(f"[+] Switched active Antigravity account to: '{name}'")
    for p in updated:
        print(f"    -> Synced: {p}")

def cmd_rotate(args=None, reason="manual"):
    vault = init_vault()
    accounts = vault.get("accounts", {})
    if not accounts:
        log("[-] No accounts available in pool to rotate.")
        return None

    active = vault.get("active_account")
    now = time.time()
    
    exhausted_flag = getattr(args, "exhausted", False) if args else True
    cooldown_sec = getattr(args, "cooldown", 1800) if args else 1800

    if active in accounts and exhausted_flag:
        accounts[active]["status"] = "exhausted"
        accounts[active]["cooldown_until"] = now + cooldown_sec
        log(f"[!] Marked active account '{active}' as EXHAUSTED (Cooldown: {cooldown_sec}s, Reason: {reason})")

    candidates = []
    for name, acc in accounts.items():
        if name == active and len(accounts) > 1:
            continue
        if now >= acc.get("cooldown_until", 0):
            candidates.append((acc.get("request_count", 0), name))

    if not candidates:
        log("[-] All accounts in pool are currently exhausted. Selecting account with earliest cooldown reset...")
        best_name = min(accounts.keys(), key=lambda n: accounts[n].get("cooldown_until", 0))
    else:
        candidates.sort()
        best_name = candidates[0][1]

    target = accounts[best_name]
    new_acc, _ = refresh_google_token(target["refresh_token"])
    if new_acc:
        target["access_token"] = new_acc
    target["status"] = "healthy"
    target["request_count"] = target.get("request_count", 0) + 1
    vault["active_account"] = best_name
    save_vault(vault)
    updated = sync_active_token_to_system(target)
    
    log(f"[⚡ AUTO-FAILOVER] Switched Antigravity token to account: '{best_name}'")
    for p in updated:
        log(f"    -> Updated: {p}")
    return best_name

def run_auto_watchdog():
    """Tails Antigravity CLI logs in real-time and auto-swaps tokens on quota/429 errors."""
    log("ROXXPOOL AUTO-FAILOVER WATCHDOG ACTIVATED")
    log("Monitoring CLI execution logs for rate limits / quota exhaustion...")

    last_rotation_time = 0
    cooldown_between_rotations = 10  # prevent rapid loop triggers

    while True:
        log_path = None
        for p in CLI_LOG_PATHS:
            if p.exists():
                log_path = p.resolve() if p.is_symlink() else p
                break

        if not log_path or not log_path.exists():
            time.sleep(2)
            continue

        try:
            with open(log_path, "r") as f:
                # Seek to near end to only catch fresh runtime errors
                f.seek(0, os.SEEK_END)
                cur_pos = f.tell()
                # Read last 4KB
                f.seek(max(0, cur_pos - 4096), os.SEEK_SET)

                while True:
                    line = f.readline()
                    if not line:
                        time.sleep(0.5)
                        # Check if log file rotated or renewed
                        if log_path.exists() and os.path.getsize(log_path) < f.tell():
                            break
                        continue

                    # Check patterns
                    matched = False
                    for pattern in EXHAUSTION_PATTERNS:
                        if pattern.search(line):
                            matched = True
                            break

                    if matched:
                        now = time.time()
                        if (now - last_rotation_time) > cooldown_between_rotations:
                            log(f"\n[ALERT] Quota/Rate-limit detected in log: {line.strip()[:100]}")
                            cmd_rotate(reason="auto-detected 429/quota exhaustion")
                            last_rotation_time = now
        except Exception as e:
            time.sleep(2)

def cmd_start(args):
    """Starts the auto-failover watchdog as a background process."""
    if PID_FILE.exists():
        try:
            pid = int(open(PID_FILE).read().strip())
            os.kill(pid, 0)
            print(f"[*] Auto-Failover daemon is already running (PID {pid}).")
            return
        except Exception:
            pass

    cmd = [sys.executable, str(Path(__file__).resolve()), "watchdog"]
    proc = subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
    with open(PID_FILE, "w") as f:
        f.write(str(proc.pid))
    print(f"[+] Auto-Failover daemon started successfully in background (PID {proc.pid})")
    print(f"[*] Real-time logs available at: {LOG_FILE}")

def cmd_stop(args):
    """Stops the background auto-failover daemon."""
    if not PID_FILE.exists():
        print("[-] Daemon is not running.")
        return
    try:
        pid = int(open(PID_FILE).read().strip())
        os.kill(pid, 15)
        print(f"[+] Auto-Failover daemon (PID {pid}) stopped.")
    except Exception as e:
        print(f"[!] Error stopping daemon: {e}")
    try:
        os.remove(PID_FILE)
    except Exception:
        pass

def main():
    parser = argparse.ArgumentParser(description="ROXXPOOL — Multi-Account Antigravity Vault & 100% Auto-Failover")
    subparsers = parser.add_subparsers(dest="command")

    # start/stop
    subparsers.add_parser("start", help="Start background auto-failover daemon")
    subparsers.add_parser("stop", help="Stop background auto-failover daemon")

    # watchdog (internal)
    subparsers.add_parser("watchdog", help=argparse.SUPPRESS)

    # import-current
    p_imp = subparsers.add_parser("import-current", help="Import active token from antigravity-oauth-token")
    p_imp.add_argument("--name", "-n", default=None, help="Name for this account")

    # login
    p_login = subparsers.add_parser("login", help="Log into a new Google account via OAuth and add to pool")
    p_login.add_argument("--name", "-n", required=True, help="Name for the new account")

    # add
    p_add = subparsers.add_parser("add", help="Add account to pool via token or json file")
    p_add.add_argument("--name", "-n", required=True, help="Unique name for the account")
    p_add.add_argument("--refresh-token", "-r", default=None, help="OAuth refresh token")
    p_add.add_argument("--access-token", "-a", default=None, help="OAuth access token")
    p_add.add_argument("--json-file", "-f", default=None, help="Path to token JSON file")

    # list
    subparsers.add_parser("list", help="List all accounts in pool and daemon status")

    # switch
    p_sw = subparsers.add_parser("switch", help="Switch active account")
    p_sw.add_argument("name", help="Account name to switch to")

    # rotate
    p_rot = subparsers.add_parser("rotate", help="Rotate to next healthy account")
    p_rot.add_argument("--exhausted", "-e", action="store_true", help="Mark current account as exhausted")
    p_rot.add_argument("--cooldown", "-c", type=int, default=1800, help="Cooldown in seconds")

    args = parser.parse_args()
    if not args.command:
        parser.print_help()
        sys.exit(0)

    if args.command == "start":
        cmd_start(args)
    elif args.command == "stop":
        cmd_stop(args)
    elif args.command == "watchdog":
        run_auto_watchdog()
    elif args.command == "import-current":
        cmd_import_current(args)
    elif args.command == "login":
        cmd_login(args)
    elif args.command == "add":
        cmd_add(args)
    elif args.command == "list":
        cmd_list(args)
    elif args.command == "switch":
        cmd_switch(args)
    elif args.command == "rotate":
        cmd_rotate(args)

if __name__ == "__main__":
    main()
