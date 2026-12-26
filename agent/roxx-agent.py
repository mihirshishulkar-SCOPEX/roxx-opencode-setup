#!/usr/bin/env python3
"""
ROXX'S SLAVE — KALI WSL OPERATOR CONSOLE (roxx-agent)

Self-branded terminal agent screen. No OpenCode branding in the UI — the
OpenCode engine runs invisibly behind `engine_run` (headless `run -m ... --auto`).

Pages: [1] Dashboard · [2] AI Engine · [3] Arsenal (10,766 SKILL.md) · [4] Hunt
       [5] Account · [6] Logs  + live console dock.

Dependencies: Python 3 stdlib only (curses).
"""
import curses
import json
import os
import re
import shutil
import subprocess
import sys
import textwrap
import threading
import time
from collections import deque
from datetime import datetime

HOME = os.path.expanduser("~")
SLAVE = os.environ.get("ROXX_SLAVE_DIR") or os.path.join(HOME, ".roxx-slave")
ARSENAL = os.environ.get("ROXX_ARSENAL_DIR") or os.path.join(SLAVE, "arsenal")
OC_SKILLS = os.path.join(HOME, ".config", "opencode", "skills")
PROVIDERS_ENV = os.path.join(SLAVE, "providers.env")
ACTIVE_ENGINE = os.path.join(SLAVE, "active-engine.json")
ACCOUNT_FILE = os.path.join(SLAVE, "account.json")
LOG_DIR = os.path.join(SLAVE, "logs")
LOG_FILE = os.path.join(LOG_DIR, "agent.log")
FINDINGS = os.path.join(HOME, "findings")

BRAND = "ROXX'S SLAVE"
SUB = "OPERATOR CONSOLE // KALI WSL"

# name, env var, default model, default base, engine provider id, key required
PROVIDERS = [
    ("ROXX Free (managed)", "", "opencode/deepseek-v4.1-flash-free", "", "", False),
    ("OmniRoute Gateway", "OMNIROUTE_API_KEY", "ROXX", "", "omniroute", True),
    ("OpenRouter", "OPENROUTER_API_KEY", "anthropic/claude-sonnet-4.5", "", "openrouter", True),
    ("Anthropic", "ANTHROPIC_API_KEY", "claude-sonnet-4-5", "", "anthropic", True),
    ("OpenAI", "OPENAI_API_KEY", "gpt-5", "", "openai", True),
    ("Google Gemini", "GEMINI_API_KEY", "gemini-2.5-pro", "", "google", True),
    ("Groq", "GROQ_API_KEY", "llama-4-maverick-17b-128e-instruct", "", "groq", True),
    ("DeepSeek", "DEEPSEEK_API_KEY", "deepseek-chat", "", "deepseek", True),
    ("Mistral AI", "MISTRAL_API_KEY", "mistral-large-latest", "", "mistral", True),
    ("xAI", "XAI_API_KEY", "grok-4", "", "xai", True),
    ("Together AI", "TOGETHER_API_KEY", "meta-llama/Llama-4-Maverick-17B-128E-Instruct-Turbo", "", "togetherai", True),
    ("Fireworks", "FIREWORKS_API_KEY", "accounts/fireworks/models/llama-v3p1-405b-instruct", "", "fireworks-ai", True),
    ("Cerebras", "CEREBRAS_API_KEY", "llama-4-maverick-17b-128e-instruct", "", "cerebras", True),
    ("Ollama (local)", "OLLAMA_HOST", "qwen3-coder:30b", "http://localhost:11434/v1", "ollama", False),
    ("Custom OpenAI-compatible", "CUSTOM_API_KEY", "gpt-4o-mini", "https://host/v1", "openai", True),
]
PROVIDER_BY_NAME = {p[0]: p for p in PROVIDERS}

TITANIUM_FALLBACK = (
    "Titanium Protocol: OBSERVE real evidence -> HYPOTHESIZE >=3 paths ranked by reachable impact -> "
    "PROBE minimally and non-destructively -> VERIFY with reproducible request/response evidence and "
    "self-critique -> CHAIN every hit to max impact (P3+P2=P1) -> ADAPT (log TRIED/RESULT/NEXT, switch "
    "technique after 3 failures) -> REPORT impact-first with CVSS, exact repro, raw evidence and fix. "
    "Never fabricate. Authorized scope only."
)

PALETTE_DARK = {
    "bg": "#070A17", "panel": "#0E1730", "element": "#172142",
    "primary": "#FF2D55", "text": "#F3F6FF", "muted": "#94A3C8",
    "accent": "#FFB23E", "success": "#2EE6A6", "violet": "#A78BFA",
    "border": "#2C3D6B", "error": "#FF5C7A",
}
FALLBACK = {
    "bg": curses.COLOR_BLACK, "panel": curses.COLOR_BLACK, "element": curses.COLOR_BLACK,
    "primary": curses.COLOR_RED, "text": curses.COLOR_WHITE, "muted": curses.COLOR_WHITE,
    "accent": curses.COLOR_YELLOW, "success": curses.COLOR_GREEN, "violet": curses.COLOR_MAGENTA,
    "border": curses.COLOR_RED, "error": curses.COLOR_RED,
}

# (fg slot, bg slot, bold)
PAIR_DEFS = {
    1: ("primary", "bg", True),    # brand
    2: ("text", "bg", False),      # body text
    3: ("muted", "bg", False),     # muted
    4: ("accent", "bg", True),     # accent
    5: ("success", "bg", False),
    6: ("error", "bg", True),
    7: ("violet", "bg", False),
    8: ("bg", "primary", True),    # selected
    9: ("text", "panel", False),   # panel text
    10: ("muted", "panel", False),
    11: ("primary", "panel", True),
    12: ("border", "bg", False),   # separators
    13: ("accent", "panel", True),
    14: ("primary", "element", True),
    15: ("text", "element", False),
    16: ("muted", "element", False),
    17: ("bg", "accent", True),
    18: ("bg", "success", True),
    19: ("error", "panel", True),
    20: ("violet", "bg", True),
}
C = {}  # pair cache


def hex_to_1000(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) * 1000 // 255 for i in (0, 2, 4))


def init_colors():
    global C
    try:
        curses.start_color()
        curses.use_default_colors()
    except Exception:
        pass
    custom = False
    try:
        custom = curses.can_change_color() and curses.COLORS >= 256
    except Exception:
        custom = False
    if custom:
        slots = {}
        idx = 30
        for name, hx in PALETTE_DARK.items():
            try:
                curses.init_color(idx, *hex_to_1000(hx))
                slots[name] = idx
                idx += 1
            except Exception:
                slots[name] = FALLBACK[name]
        # make sure fallback entries map to builtins
        for name in PALETTE_DARK:
            slots.setdefault(name, FALLBACK[name])
    else:
        slots = dict(FALLBACK)
    C = {}
    for pid, (fg, bg, bold) in PAIR_DEFS.items():
        try:
            curses.init_pair(pid, slots[fg], slots[bg])
            C[pid] = curses.color_pair(pid) | (curses.A_BOLD if bold else 0)
        except Exception:
            C[pid] = 0
    try:
        curses.curs_set(0)
    except Exception:
        pass


def P(pid):
    return C.get(pid, 0)


def safe_add(scr, y, x, text, attr=0, maxw=None):
    try:
        h, w = scr.getmaxyx()
        if y < 0 or y >= h or x < 0 or x >= w:
            return
        if maxw is not None:
            text = text[:max(0, maxw)]
        avail = w - x - 1 if x + len(text) >= w else w - x
        if avail <= 0:
            return
        scr.addstr(y, x, text[:avail], attr)
    except curses.error:
        pass


def fill_line(scr, y, x, w, ch=" ", attr=0):
    try:
        if 0 <= y < scr.getmaxyx()[0] and w > 0:
            scr.addnstr(y, x, ch * w, w, attr)
    except curses.error:
        pass


def wrap_text(text, width):
    out = []
    for raw in str(text).splitlines():
        if not raw:
            out.append("")
            continue
        out.extend(textwrap.wrap(raw, max(8, width)) or [""])
    return out


def parse_env(path):
    vals = {}
    try:
        with open(path, encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                m = re.match(r"^(?:export\s+)?([A-Za-z_][A-Za-z0-9_]*)=(.*)$", line)
                if not m:
                    continue
                k, v = m.group(1), m.group(2).strip()
                if (len(v) >= 2) and v[0] == v[-1] and v[0] in "'\"":
                    v = v[1:-1]
                    if m.group(2).strip()[0] == "'":
                        v = v.replace("'\"'\"'", "'")
                vals[k] = v
    except Exception:
        pass
    return vals


def sh_quote(v):
    return "'" + str(v).replace("'", "'\"'\"'") + "'"


def read_json(path, default=None):
    try:
        with open(path, encoding="utf-8") as f:
            return json.load(f)
    except Exception:
        return default if default is not None else {}


def write_json(path, obj, mode=None):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    tmp = path + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(obj, f, ensure_ascii=False, indent=2)
    os.replace(tmp, path)
    if mode is not None:
        try:
            os.chmod(path, mode)
        except Exception:
            pass


def os_name():
    try:
        for line in open("/etc/os-release", encoding="utf-8"):
            if line.startswith("PRETTY_NAME="):
                return line.split("=", 1)[1].strip().strip('"')
    except Exception:
        pass
    return "Linux"


class App:
    def __init__(self):
        os.makedirs(LOG_DIR, exist_ok=True)
        self.lock = threading.Lock()
        self.logs = deque(maxlen=3000)
        self._load_tail()
        self.env = {}
        self.active = {}
        self.account = {}
        self.manifest = None
        self.manifest_err = ""
        self.tab = 1
        self.pages = {i: {} for i in range(1, 7)}
        self.hunt_proc = None
        self.hunt_thread = None
        self.hunt_running = False
        self.hunt_target = ""
        self.hunt_started = 0.0
        self.hunt_lines = deque(maxlen=4000)
        self.hunt_scroll = 0
        self.hunt_follow = True
        self.hunt_prefill = ""
        self.engine_ver = self._engine_version()
        self.opencode_bin = self._find_engine()
        self.refresh()
        self.ars_init()

    # ------------------------------------------------------------------ data
    def _load_tail(self):
        try:
            with open(LOG_FILE, encoding="utf-8", errors="ignore") as f:
                lines = f.readlines()[-200:]
            for ln in lines:
                self.logs.append(ln.rstrip("\n"))
        except Exception:
            pass

    def _find_engine(self):
        cands = [os.environ.get("ROXX_OPENCODE_BIN", ""), shutil.which("opencode") or "",
                 os.path.join(HOME, ".opencode", "bin", "opencode"),
                 os.path.join(HOME, ".local", "bin", "opencode"),
                 "/usr/local/bin/opencode"]
        for c in cands:
            if c and os.path.exists(c) and os.access(c, os.X_OK):
                return c
        return ""

    def _engine_version(self):
        exe = self._find_engine()
        if not exe:
            return ""
        try:
            r = subprocess.run([exe, "--version"], capture_output=True, text=True, timeout=5,
                               env={**os.environ, "ROXX_LAUNCHED": "1"})
            return (r.stdout or r.stderr or "").strip().splitlines()[-1][:30]
        except Exception:
            return ""

    def refresh(self):
        self.env = parse_env(PROVIDERS_ENV)
        self.active = read_json(ACTIVE_ENGINE, {})
        self.account = read_json(ACCOUNT_FILE, {})

    def log(self, msg):
        stamp = datetime.now().strftime("%H:%M:%S")
        line = f"[{stamp}] {msg}"
        with self.lock:
            self.logs.append(line)
        try:
            with open(LOG_FILE, "a", encoding="utf-8") as f:
                f.write(line + "\n")
        except Exception:
            pass

    def active_info(self):
        """Return (provider_name, model, backend_model, base_url) for current engine."""
        a = self.active or {}
        name = a.get("provider") or ""
        model = a.get("model") or ""
        backend = a.get("backendModel") or ""
        base = a.get("baseUrl") or ""
        if not name:
            envp = self.env.get("ROXX_ACTIVE_PROVIDER", "")
            if envp:
                name = envp
                model = self.env.get("ROXX_ACTIVE_MODEL", "")
                base = self.env.get("ROXX_ACTIVE_BASE_URL", "")
        if name and not backend:
            pres = PROVIDER_BY_NAME.get(name)
            if pres and model:
                backend = f"{pres[4]}/{model}" if pres[4] else model
        if not backend:
            backend = self.config_default_model()
        return name, model, backend, base

    def config_default_model(self):
        try:
            txt = open(os.path.join(HOME, ".config", "opencode", "opencode.jsonc"), encoding="utf-8").read()
            m = re.search(r'"model"\s*:\s*"([^"]+)"', txt)
            if m:
                return m.group(1)
        except Exception:
            pass
        return ""

    def save_engine(self, active_name=None):
        """Rewrite providers.env and active-engine.json from self.env + self.active."""
        lines = ["# ROXX operator engine — generated by roxx-agent (Kali WSL console)"]
        for name, envv, _m, _b, _pid, _kr in PROVIDERS:
            v = self.env.get(envv, "")
            if v:
                lines.append(f"export {envv}={sh_quote(v)}")
        if self.env.get("OPENAI_BASE_URL"):
            lines.append(f"export OPENAI_BASE_URL={sh_quote(self.env['OPENAI_BASE_URL'])}")
        a = self.active or {}
        if a.get("provider"):
            lines.append(f"export ROXX_ACTIVE_PROVIDER={sh_quote(a.get('provider', ''))}")
            lines.append(f"export ROXX_ACTIVE_MODEL={sh_quote(a.get('model', ''))}")
            if a.get("backendModel"):
                lines.append(f"export ROXX_ACTIVE_BACKEND_MODEL={sh_quote(a['backendModel'])}")
            if a.get("baseUrl"):
                lines.append(f"export ROXX_ACTIVE_BASE_URL={sh_quote(a['baseUrl'])}")
        os.makedirs(SLAVE, exist_ok=True)
        tmp = PROVIDERS_ENV + ".tmp"
        with open(tmp, "w", encoding="utf-8") as f:
            f.write("\n".join(lines) + "\n")
        os.replace(tmp, PROVIDERS_ENV)
        try:
            os.chmod(PROVIDERS_ENV, 0o600)
        except Exception:
            pass
        if a.get("provider"):
            write_json(ACTIVE_ENGINE, a)
        # source hook in .bashrc for future shells
        try:
            rc = os.path.join(HOME, ".bashrc")
            hook = '[ -f "$HOME/.roxx-slave/providers.env" ] && . "$HOME/.roxx-slave/providers.env"'
            txt = open(rc, encoding="utf-8").read() if os.path.exists(rc) else ""
            if "roxx-slave/providers.env" not in txt:
                with open(rc, "a", encoding="utf-8") as f:
                    f.write("\n" + hook + "\n")
        except Exception:
            pass

    def provider_state(self, pres):
        name, envv, defmodel, defbase, pid, key_req = pres
        key = self.env.get(envv, "") or (self.env.get("OPENAI_API_KEY", "") if name == "Custom OpenAI-compatible" else "")
        key = key or self.env.get(envv, "")
        cur_model = ""
        cur_base = ""
        if (self.active or {}).get("provider") == name:
            cur_model = self.active.get("model", "")
            cur_base = self.active.get("baseUrl", "")
        model = cur_model or defmodel
        base = cur_base or defbase
        if name == "Custom OpenAI-compatible":
            base = cur_base or self.env.get("OPENAI_BASE_URL", "") or defbase
        env_key_set = (not envv) or bool(self.env.get(envv) or os.environ.get(envv))
        return {"key": self.env.get(envv, ""), "has_key": env_key_set, "model": model,
                "base": base, "active": (self.active or {}).get("provider") == name,
                "backend": (f"{pid}/{model}" if pid else model) if model else ""}

    # ---------------------------------------------------------------- arsenal
    def load_manifest(self):
        if self.manifest is not None or self.manifest_err:
            return self.manifest
        try:
            with open(os.path.join(ARSENAL, "manifest.json"), encoding="utf-8") as f:
                self.manifest = json.load(f)
        except Exception as e:
            self.manifest_err = str(e)
            self.manifest = {"entries": [], "counts": {}, "total": 0}
        return self.manifest

    def ars_init(self):
        st = self.pages[3]
        st.setdefault("query", "")
        st.setdefault("idx", 0)
        st.setdefault("top", 0)
        st.setdefault("results", None)

    def ars_filter(self, query):
        m = self.load_manifest()
        all_e = m.get("entries", [])
        q = (query or "").lower().split()
        if q:
            res = []
            for e in all_e:
                hay = (e.get("name", "") + " " + e.get("id", "") + " " + e.get("title", "") + " " +
                       e.get("summary", "") + " " + " ".join(e.get("tags", [])) + " " + e.get("category", "")).lower()
                if all(t in hay for t in q):
                    res.append(e)
            return res
        prio = {"agent": 0, "workflow": 1, "stack": 2, "payload": 3, "cwe": 6, "cve": 7}
        def key(e):
            cat = e.get("category", "")
            c = cat.lstrip("owasp") if cat.startswith("owasp") else cat
            pr = 4 if cat.startswith("owasp") else 5 if cat == "wstg" else prio.get(cat, 8)
            return (pr, e.get("name", ""))
        return sorted(all_e, key=key)

    def activate_skill(self, e):
        name = e.get("name") or ""
        if not name:
            return False, "no skill name"
        src = os.path.join(ARSENAL, e.get("file", ""))
        if not os.path.exists(src):
            return False, "SKILL.md missing"
        os.makedirs(OC_SKILLS, exist_ok=True)
        dst = os.path.join(OC_SKILLS, name)
        if os.path.lexists(dst):
            return True, f"already active: {name}"
        try:
            os.symlink(os.path.dirname(src), dst)
            return True, f"activated {name} -> {dst}"
        except Exception as ex:
            return False, f"activate failed: {ex}"

    # ------------------------------------------------------------------ engine
    def start_hunt(self, target, objective=""):
        if self.hunt_running:
            self.log("Hunt already running — press x in HUNT to stop it first.")
            return False
        target = (target or "").strip()
        if not target:
            self.log("Hunt cancelled — no target/objective entered.")
            return False
        name, model, backend, base = self.active_info()
        if not backend:
            self.log("No engine model set — open [2] AI ENGINE, add a key + model, press s. Or run the installer with --key.")
            return False
        if not self.opencode_bin:
            self.log("Agent engine not found in PATH — reinstall or run: curl -fsSL https://opencode.ai/install | bash")
            return False
        proto = TITANIUM_FALLBACK
        try:
            txt = open(os.path.join(ARSENAL, "skills", "titanium-hunt-protocol", "SKILL.md"), encoding="utf-8").read()
            if txt.startswith("---"):
                end = txt.find("\n---\n", 4)
                if end != -1:
                    txt = txt[end + 5:]
            proto = txt.strip()
        except Exception:
            pass
        op_line = "Operator: not onboarded (open [5] ACCOUNT)"
        if self.account.get("name"):
            op_line = f"Operator: {self.account.get('name')} (@{self.account.get('handle', 'operator')})"
        obj = ("Objective: " + objective.strip()) if objective.strip() else "Objective: find HIGH and CRITICAL vulnerabilities, chain to P1 maximum impact."
        prompt = "\n".join([
            proto,
            "",
            "=== ENGAGEMENT ===",
            op_line,
            f"Target / scope: {target}",
            obj,
            f"Environment: {os_name()} (Kali WSL). ROXX arsenal at {ARSENAL} — 10,766 real SKILL.md skills.",
            "Use `roxx-arsenal search <terms>` and `roxx-arsenal show <name>` to load relevant skills before probing.",
            "Use `roxx-cve search <product>` for the 453,800-CVE vault. Use `roxx-evolve` to learn new CVEs.",
            "Run the Titanium loop: OBSERVE -> HYPOTHESIZE -> PROBE -> VERIFY -> CHAIN -> ADAPT -> REPORT.",
            "Only HIGH/CRITICAL findings, evidence-first, non-destructive, authorized scope only.",
            f"Write artifacts under {FINDINGS}/<target>/ and output finding blocks [FOUND-CRITICAL]/[FOUND-HIGH] with CVSS, repro and evidence.",
        ])
        try:
            os.makedirs(LOG_DIR, exist_ok=True)
            with open(os.path.join(LOG_DIR, "last_hunt_prompt.md"), "w", encoding="utf-8") as f:
                f.write(prompt)
        except Exception:
            pass
        env = dict(os.environ)
        env["ROXX_LAUNCHED"] = "1"
        env.update({k: v for k, v in self.env.items() if v})
        if base:
            env["OPENAI_BASE_URL"] = base
        cmd = [self.opencode_bin, "run", "-m", backend, "--auto", "--title", f"ROXX hunt: {target[:60]}", prompt]
        with self.lock:
            self.hunt_lines.clear()
        self.hunt_target = target
        self.hunt_started = time.time()
        self.hunt_scroll = 0
        self.hunt_follow = True
        self.hunt_running = True
        self.log(f"HUNT START — target: {target} · engine: {backend}")
        ts = datetime.now().strftime("%Y%m%d-%H%M%S")
        safe_t = re.sub(r"[^A-Za-z0-9._-]+", "_", target)[:40]
        hlog = os.path.join(LOG_DIR, f"hunt-{safe_t}-{ts}.log")

        def reader():
            code = -1
            try:
                self.hunt_proc = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                                  stdin=subprocess.DEVNULL, text=True, bufsize=1,
                                                  cwd=HOME, env=env, errors="replace")
                with open(hlog, "a", encoding="utf-8") as hf:
                    for line in self.hunt_proc.stdout:
                        line = line.rstrip("\n")
                        with self.lock:
                            self.hunt_lines.append(line)
                        with self.lock:
                            self.logs.append(line if line.startswith("[") else "  " + line)
                        try:
                            hf.write(line + "\n")
                            hf.flush()
                        except Exception:
                            pass
                code = self.hunt_proc.wait()
            except Exception as ex:
                with self.lock:
                    self.hunt_lines.append(f"[hunt error] {ex}")
                self.log(f"HUNT ERROR: {ex}")
            finally:
                self.hunt_running = False
                self.hunt_proc = None
                self.log(f"HUNT FINISHED — exit {code} · log: {hlog}")

        self.hunt_thread = threading.Thread(target=reader, daemon=True)
        self.hunt_thread.start()
        return True

    def stop_hunt(self):
        if self.hunt_proc and self.hunt_running:
            try:
                self.hunt_proc.terminate()
                self.log("HUNT STOP requested (terminate).")
            except Exception:
                pass

    def recent(self, n=3):
        with self.lock:
            return list(self.logs)[-n:]

    def hunt_tail_lines(self):
        with self.lock:
            return list(self.hunt_lines)


# ====================================================================== drawing
class UI:
    def __init__(self, stdscr, app):
        self.scr = stdscr
        self.app = app
        try:
            curses.curs_set(0)
        except Exception:
            pass
        try:
            self.scr.keypad(True)
        except Exception:
            pass

    def dims(self):
        h, w = self.scr.getmaxyx()
        return h, w

    def draw_chrome(self):
        scr, app = self.scr, self.app
        h, w = self.dims()
        scr.erase()
        try:
            scr.bkgd(" ", P(2))
        except Exception:
            pass
        now = datetime.now().strftime("%H:%M:%S")
        # header row 0
        fill_line(scr, 0, 0, w, " ", P(2))
        safe_add(scr, 0, 1, f" {BRAND}  //  {SUB} ", P(1) | curses.A_BOLD, max(1, w - 14))
        right = f"{os_name()[:24]}  {now} "
        safe_add(scr, 0, max(0, w - len(right) - 1), right, P(3), len(right))
        # status row 1
        fill_line(scr, 1, 0, w, " ", P(9))
        name, model, backend, base = app.active_info()
        eng_ok = bool(app.opencode_bin)
        eng = f"ENGINE {'ONLINE' if eng_ok else 'OFFLINE'} {app.engine_ver}".strip()
        op = app.account.get("name") or "not onboarded"
        active = f"{name} · {model}" if name else (backend or "no model set")
        status = f" [{eng}]   MODEL: {active}   OPERATOR: {op}"
        safe_add(scr, 1, 0, status, P(9), w)
        # separator
        fill_line(scr, 2, 0, w, "─", P(12))
        # nav row 3
        tabs = [(1, "DASHBOARD"), (2, "AI ENGINE"), (3, "ARSENAL"), (4, "HUNT"), (5, "ACCOUNT"), (6, "LOGS")]
        x = 1
        for num, label in tabs:
            txt = f" {num} {label} "
            if app.tab == num:
                safe_add(scr, 3, x, txt, P(8), len(txt))
            else:
                safe_add(scr, 3, x, txt, P(3), len(txt))
            x += len(txt) + 1
            if x >= w - 2:
                break
        fill_line(scr, 4, 0, w, "─", P(12))
        # live dock at bottom
        dock_h = 5
        dock_top = h - dock_h - 1
        fill_line(scr, dock_top, 0, w, "─", P(12))
        title = " LIVE CONSOLE "
        if app.hunt_running:
            el = int(time.time() - app.hunt_started)
            title += f"· HUNT RUNNING · {app.hunt_target[:38]} · {el}s   [x] stop"
            safe_add(scr, dock_top + 1, 1, title[:w - 2], P(6), w - 2)
        else:
            title += "· idle"
            safe_add(scr, dock_top + 1, 1, title, P(11), w - 2)
        tail = app.recent(dock_h - 2)
        for i in range(dock_h - 2):
            ln = tail[i] if i < len(tail) else ""
            prefix = "> " if ln else "  "
            safe_add(scr, dock_top + 2 + i, 1, prefix + ln, P(3) if ln else P(2), w - 3)
        # body rect
        self.body = (5, 0, dock_top - 5, w)
        return h, w

    def footer(self, hints):
        h, w = self.dims()
        fill_line(scr=self.scr, y=h - 1, x=0, w=w, ch=" ", attr=P(9))
        safe_add(self.scr, h - 1, 1, hints[:max(1, w - 2)], P(9), w - 2)

    def panel(self, y, x, hh, ww, title, lines, border_pid=11, text_pid=9, title_pid=13):
        scr = self.scr
        if hh < 3 or ww < 8:
            return
        top = "┌─ " + title + " " + "─" * max(0, ww - len(title) - 6) + "┐"
        safe_add(scr, y, x, top[:ww], P(border_pid), ww)
        for i in range(1, hh - 1):
            fill_line(scr, y + i, x, ww, " ", P(text_pid))
            safe_add(scr, y + i, x, "│", P(border_pid))
            safe_add(scr, y + i, x + ww - 1, "│", P(border_pid))
            if i - 1 < len(lines):
                safe_add(scr, y + i, x + 2, str(lines[i - 1]), P(text_pid), max(0, ww - 4))
        safe_add(scr, y + hh - 1, x, "└" + "─" * max(0, ww - 2) + "┘", P(border_pid), ww)

    def bar(self, y, x, w, text, attr=None):
        self.scr.addnstr(y, x, text, w, attr or P(2))

    # ---------------------------------------------------------------- modals
    def modal_input(self, title, fields, note=None, hints="Tab/Up/Down move · Enter save · Esc cancel"):
        """fields: list of (label, value, secret_bool). Returns list of values or None."""
        scr = self.scr
        buf = [f[1] for f in fields]
        labels = [f[0] for f in fields]
        secret = [f[2] for f in fields]
        idx = 0
        try:
            curses.curs_set(1)
        except Exception:
            pass
        try:
            while True:
                h, w = self.dims()
                bw = min(max(66, max(len(l) for l in labels) + 14), w - 4)
                note_lines = wrap_text(note, bw - 4) if note else []
                bh = 2 + len(fields) * 2 + (len(note_lines) + 1 if note_lines else 0) + 3
                bh = min(bh, h - 2)
                y0 = max(1, (h - bh) // 2)
                x0 = max(1, (w - bw) // 2)
                scr.erase()
                try:
                    scr.bkgd(" ", P(2))
                except Exception:
                    pass
                self.panel(y0, x0, bh, bw, title, [], border_pid=11, text_pid=9, title_pid=13)
                y = y0 + 1
                cur_pos = (y0 + 2, x0 + 2)
                for i in range(len(fields)):
                    if y >= y0 + bh - 1:
                        break
                    fill_line(scr, y, x0 + 1, bw - 2, " ", P(9))
                    safe_add(scr, y, x0 + 2, labels[i], P(11 if i == idx else 10), bw - 4)
                    y += 1
                    if y >= y0 + bh - 1:
                        break
                    fill_line(scr, y, x0 + 1, bw - 2, " ", P(15))
                    vis = buf[i]
                    if secret[i]:
                        vis = "•" * len(vis)
                    maxv = bw - 6
                    shown = vis[-maxv:] if len(vis) > maxv else vis
                    safe_add(scr, y, x0 + 2, "› " + shown, P(2), maxv)
                    if i == idx:
                        cur_pos = (y, x0 + 4 + len(shown))
                    y += 2
                if note_lines:
                    for nl in note_lines:
                        if y < y0 + bh - 1:
                            fill_line(scr, y, x0 + 1, bw - 2, " ", P(9))
                            safe_add(scr, y, x0 + 2, nl, P(10), bw - 4)
                            y += 1
                fill_line(scr, y0 + bh - 2, x0 + 1, bw - 2, " ", P(9))
                safe_add(scr, y0 + bh - 2, x0 + 2, hints[:bw - 4], P(10), bw - 4)
                try:
                    scr.move(cur_pos[0], min(cur_pos[1], w - 2))
                except Exception:
                    pass
                scr.refresh()
                try:
                    ch = scr.get_wch()
                except curses.error:
                    continue
                if ch == "\x1b" or ch == 27:
                    return None
                if ch in ("\n", "\r", curses.KEY_ENTER):
                    if idx < len(fields) - 1:
                        idx += 1
                    else:
                        return buf
                elif ch in (curses.KEY_UP, curses.KEY_BTAB):
                    idx = (idx - 1) % len(fields)
                elif ch in (curses.KEY_DOWN, "\t"):
                    idx = (idx + 1) % len(fields)
                elif ch in (curses.KEY_BACKSPACE, "\x7f", "\b"):
                    buf[idx] = buf[idx][:-1]
                elif ch == "\x15":
                    buf[idx] = ""
                elif isinstance(ch, str) and ch.isprintable():
                    buf[idx] += ch
        finally:
            try:
                curses.curs_set(0)
            except Exception:
                pass

    def modal_preview(self, entry):
        """Scrollable SKILL.md preview. Returns 'a' if activate requested else None."""
        scr, app = self.scr, self.app
        path = os.path.join(ARSENAL, entry.get("file", ""))
        try:
            raw = open(path, encoding="utf-8").read()
        except Exception as ex:
            raw = f"(could not read {path}: {ex})"
        lines = raw.splitlines()
        top = 0
        action = None
        try:
            while True:
                h, w = self.dims()
                bw = min(w - 4, 112)
                bh = h - 4
                y0, x0 = 2, max(1, (w - bw) // 2)
                scr.erase()
                try:
                    scr.bkgd(" ", P(2))
                except Exception:
                    pass
                title = f"{(entry.get('category', '')).upper()} · {entry.get('name', '')}"
                self.panel(y0, x0, bh, bw, title, [], border_pid=11, text_pid=2, title_pid=13)
                inner_h = bh - 2
                max_lines = len(lines)
                top = max(0, min(top, max(0, max_lines - inner_h)))
                for i in range(inner_h):
                    li = top + i
                    if li >= max_lines:
                        break
                    shown = lines[li].replace("\t", "    ")
                    pid = 9 if not shown.startswith("#") else 14
                    if shown.startswith("#"):
                        pid = 14
                    elif shown.startswith("**") or shown.startswith("- ["):
                        pid = 9
                    fill_line(scr, y0 + 1 + i, x0 + 1, bw - 2, " ", P(2))
                    safe_add(scr, y0 + 1 + i, x0 + 2, shown, P(pid), bw - 4)
                fill_line(scr, y0 + bh - 1, x0 + 1, bw - 2, "─", P(11))
                info = f" {entry.get('category', '')} · id {entry.get('id', '')} · lines {max_lines} · [a] activate for agent · Esc back "
                safe_add(scr, y0 + bh - 1, x0 + 2, info[:bw - 4], P(11), bw - 4)
                scr.refresh()
                try:
                    ch = scr.get_wch()
                except curses.error:
                    continue
                if ch == "\x1b" or ch == 27:
                    break
                if ch in (curses.KEY_UP, "k"):
                    top -= 1
                elif ch in (curses.KEY_DOWN, "j"):
                    top += 1
                elif ch == curses.KEY_PPAGE:
                    top -= max(1, inner_h - 2)
                elif ch == curses.KEY_NPAGE or ch == " ":
                    top += max(1, inner_h - 2)
                elif ch == curses.KEY_HOME or ch == "g":
                    top = 0
                elif ch == curses.KEY_END or ch == "G":
                    top = max_lines
                elif ch == "a":
                    action = ("a", entry)
                    break
        finally:
            pass
        return action

    # ------------------------------------------------------------------ pages
    def page_dashboard(self, key=None):
        app = self.app
        h, w = self.dims()
        y0, x0, bh, bw = self.body
        name, model, backend, base = app.active_info()
        acc = app.account or {}
        m = app.load_manifest()
        counts = m.get("counts", {})
        total_skills = m.get("total", 0)
        cve_meta = read_json(os.path.join(SLAVE, "cve-vault", "meta.json"), {})
        cve_total = cve_meta.get("total")
        tools = ["subfinder", "httpx", "nuclei", "katana", "ffuf", "dalfox", "sqlmap", "gau",
                 "waybackurls", "anew", "gf", "qsreplace", "subzy", "nmap", "curl"]
        have = sum(1 for t in tools if shutil.which(t))
        active_skills = 0
        try:
            active_skills = len([x for x in os.listdir(OC_SKILLS) if os.path.exists(os.path.join(OC_SKILLS, x, "SKILL.md"))]) if os.path.isdir(OC_SKILLS) else 0
        except Exception:
            pass
        colw = (bw - 4) // 2
        left_x, right_x = 1, 1 + colw + 2
        if bw < 96:
            colw = bw - 2
            right_x = 1
        lines_l1 = [
            f"Name      : {acc.get('name', 'not onboarded — press [5]')}",
            f"Handle    : @{acc.get('handle', '—')}",
            f"Created   : {acc.get('createdAt', '—')[:19]}",
            f"Operator  : {acc.get('operatorId', '—')[:28]}",
        ]
        lines_l2 = [
            f"Provider  : {name or 'not set — [2] AI ENGINE'}",
            f"Model     : {model or '—'}",
            f"Engine id : {backend or '—'}",
            f"API key   : {'set' if any(app.env.get(p[1]) for p in PROVIDERS[:1]) or app.env else 'check [2]'}",
        ]
        lines_r1 = [
            "OBSERVE -> HYPOTHESIZE -> PROBE -> VERIFY",
            "CHAIN -> ADAPT -> REPORT",
            "No evidence = not a finding.",
            "Lead with the Titanium Protocol skill.",
        ]
        lines_r2 = [
            f"Skills    : {total_skills:,} real SKILL.md files" if total_skills else "Skills    : run deploy / arsenal missing",
            f"Breakdown : {counts.get('cve', 0):,} CVE · {counts.get('cwe', 0):,} CWE · {counts.get('wstg', 0):,} WSTG",
            f"Vault     : {f'{cve_total:,} CVEs' if cve_total else 'not installed (optional)'}  · active: {active_skills}",
            f"Categories: {len(counts)} · self-evolving via roxx-evolve",
        ]
        lines_l3 = [
            f"OS        : {os_name()}",
            f"Engine CLI: {'online ' + app.engine_ver if app.opencode_bin else 'OFFLINE'}",
            f"Toolchain : {have}/{len(tools)} tools found",
            f"Hunt      : {'RUNNING · ' + app.hunt_target[:28] if app.hunt_running else 'idle'}",
        ]
        lines_r3 = [
            "[h] Hunt a target",
            "[e] AI engine & keys",
            "[a] Search 10,766 skills",
            "[5] Create operator account",
        ]
        top = y0
        if bw >= 96:
            gap = 2
            self.panel(top, left_x, 6, colw, "OPERATOR", lines_l1)
            self.panel(top, right_x, 6, colw, "TITANIUM PROTOCOL", lines_r1)
            self.panel(top + 6, left_x, 6, colw, "AI ENGINE", lines_l2)
            self.panel(top + 6, right_x, 6, colw, "ARSENAL", lines_r2)
            rem = bh - 12
            if rem >= 3:
                self.panel(top + 12, left_x, min(6, rem), colw, "SYSTEM", lines_l3)
                self.panel(top + 12, right_x, min(6, rem), colw, "NEXT", lines_r3)
        else:
            yy = top
            for title, ls in (("OPERATOR", lines_l1), ("AI ENGINE", lines_l2), ("ARSENAL", lines_r2), ("SYSTEM", lines_l3)):
                if yy + 3 > y0 + bh:
                    break
                self.panel(yy, 1, 6, bw - 2, title, ls)
                yy += 6
        self.footer("[1-6] pages  [h] hunt  [e] engine  [a] arsenal  [5] account  [q] quit")

    def page_engine(self, key=None):
        app = self.app
        y0, x0, bh, bw = self.body
        st = app.pages[2]
        st.setdefault("idx", 0)
        idx = max(0, min(st.get("idx", 0), len(PROVIDERS) - 1))
        st["idx"] = idx
        list_h = max(3, bh - 2)
        self.scr.addnstr(y0, 1, " AI ENGINE — any model · any key · keys stored in ~/.roxx-slave/providers.env (600)", bw - 2, P(11))
        self.scr.addnstr(y0 + 1, 1, " [Enter] edit key/model/base   [s] set active   [r] reload   · + = key set   o = missing", bw - 2, P(3))
        top = max(0, min(idx - list_h + 3, len(PROVIDERS) - list_h)) if len(PROVIDERS) > list_h else 0
        if idx < top:
            top = idx
        for row, pi in enumerate(range(top, min(len(PROVIDERS), top + (bh - 3)))):
            pres = PROVIDERS[pi]
            ps = app.provider_state(pres)
            mark = "*" if ps["active"] else " "
            kflag = "+" if ps["has_key"] else "o"
            keyreq = "" if pres[5] else " (no key req)"
            line = f" {mark} [{kflag}{keyreq}] {pres[0]:26s} {ps['model'][:42]:42s} -> {ps['backend'][:48]}"
            y = y0 + 2 + row
            fill_line(self.scr, y, 1, bw - 2, " ", P(8) if pi == idx else P(2))
            safe_add(self.scr, y, 1, line, P(8) if pi == idx else P(2), bw - 2)
        h, w = self.dims()
        dock_top = h - 6
        info_y = min(y0 + bh - 1, dock_top - 1)
        fill_line(self.scr, info_y, 0, w, "─", P(12))
        pres = PROVIDERS[idx]
        ps = app.provider_state(pres)
        detail = f" {pres[0]}  ·  env {pres[1]}  ·  key {'SET' if ps['has_key'] else 'MISSING'}  ·  model {ps['model']}  ·  base {ps['base'] or '—'}"
        safe_add(self.scr, info_y + 1 if info_y + 1 < dock_top else info_y, 1, detail[:w - 2], P(4), w - 2)
        self.footer("[↑↓] select  [Enter] edit  [s] set active  [1-6] pages  [q] quit")
        return st

    def engine_edit_modal(self, pres, ps):
        app = self.app
        managed = (pres[1] == "")
        if managed:
            fields = [("Model (engine-managed, free — no key needed)", ps["model"], False)]
        else:
            fields = [("API key", ps["key"], True), ("Model", ps["model"], False)]
            if pres[0] in ("Ollama (local)", "Custom OpenAI-compatible"):
                fields.append(("Base URL", ps["base"], False))
        res = self.modal_input(f"AI ENGINE · {pres[0]}",
                               fields,
                               note="ROXX Free: opencode/deepseek-v4.1-flash-free · opencode/big-pickle · opencode/hy4-flash-free — auth handled by the engine, no API key." if managed else "Saved to ~/.roxx-slave/providers.env (chmod 600). Use [s] on the list to make this the active engine.")
        if res is None:
            return
        if managed:
            key, model, base = "", (res[0].strip() or pres[2]), ""
            if "/" not in model: model = "opencode/" + model
        else:
            key, model = res[0].strip(), res[1].strip()
            base = res[2].strip() if len(res) > 2 else ""
        app.env[pres[1]] = key
        if pres[0] == "Custom OpenAI-compatible":
            if key:
                app.env["OPENAI_API_KEY"] = key
            if base:
                app.env["OPENAI_BASE_URL"] = base
        if (app.active or {}).get("provider") == pres[0] or not (app.active or {}).get("provider"):
            m = model or pres[2]
            app.active = {"provider": pres[0], "model": m, "baseUrl": base,
                          "backendModel": (f"{pres[4]}/{m}" if pres[4] else m),
                          "envVar": pres[1], "updatedAt": datetime.now().isoformat(timespec="seconds")}
        else:
            # remember edited model/base for this provider in active only when set active
            app.pages[2]["draft_" + pres[0]] = {"model": model or pres[2], "base": base}
        app.save_engine()
        app.refresh()
        app.log(f"Engine saved: {pres[0]} · model {model or pres[2]} · key {'set' if key else 'empty'}")

    def set_active_provider(self, pres):
        app = self.app
        draft = app.pages[2].get("draft_" + pres[0], {})
        ps = app.provider_state(pres)
        model = draft.get("model") or ps["model"] or pres[2]
        base = draft.get("base") or ps["base"] or ""
        app.active = {"provider": pres[0], "model": model, "baseUrl": base,
                      "backendModel": (f"{pres[4]}/{model}" if pres[4] else model),
                      "envVar": pres[1], "updatedAt": datetime.now().isoformat(timespec="seconds")}
        app.save_engine()
        app.refresh()
        app.log(f"ACTIVE ENGINE -> {pres[0]} · {model} ({pres[4]}/{model})")

    def page_arsenal(self, key=None):
        app = self.app
        st = app.pages[3]
        if st.get("results") is None:
            st["results"] = app.ars_filter(st.get("query", ""))
            st["idx"] = 0
            st["top"] = 0
        res = st["results"]
        y0, x0, bh, bw = self.body
        m = app.load_manifest()
        q = st.get("query", "")
        head = f" ARSENAL · {m.get('total', len(res)):,} real SKILL.md skills · {len(res):,} match(es)" + (f" · query: '{q}'" if q else " · / search")
        self.scr.addnstr(y0, 1, head[:bw - 2], bw - 2, P(11))
        self.scr.addnstr(y0 + 1, 1, " [/] search  [Enter] preview SKILL.md  [a] activate for agent  [h] hunt with skill  [r] reset  [Esc] clear search", bw - 2, P(3))
        list_top = y0 + 2
        rows = max(1, bh - 3)
        idx = st.get("idx", 0)
        if res:
            idx = max(0, min(idx, len(res) - 1))
        else:
            idx = 0
        if idx < st.get("top", 0):
            st["top"] = idx
        if idx >= st.get("top", 0) + rows:
            st["top"] = idx - rows + 1
        top = st.get("top", 0)
        st["idx"] = idx
        for r in range(rows):
            li = top + r
            if li >= len(res):
                break
            e = res[li]
            y = list_top + r
            line = f" [{e.get('category', '')[:10]:10s}] {e.get('name', ''):56s} {e.get('title', '')[:44]}"
            if li == idx:
                fill_line(self.scr, y, 1, bw - 2, " ", P(8))
                safe_add(self.scr, y, 1, line, P(8), bw - 2)
            else:
                safe_add(self.scr, y, 1, line, P(2), bw - 2)
        self.footer("[↑↓ PgUp PgDn] move  [/] search  [Enter] preview  [a] activate  [h] hunt  [1-6] pages  [q] quit")
        return st

    def page_hunt(self, key=None):
        app = self.app
        st = app.pages[4]
        y0, x0, bh, bw = self.body
        self.scr.addnstr(y0, 1, " HUNT — Titanium Protocol powered · engine: OpenCode backend (headless) "[:bw - 2], bw - 2, P(11))
        _, _, backend, _ = app.active_info()
        sub = f" [/] new hunt   [x] stop   [↑↓ PgUp PgDn] scroll   model: {backend or 'NONE — configure AI ENGINE [2]'}"
        self.scr.addnstr(y0 + 1, 1, sub[:bw - 2], bw - 2, P(3))
        lines = app.hunt_tail_lines()
        area_top = y0 + 2
        area_h = max(1, bh - 3)
        if lines:
            if st.get("follow", True):
                st["scroll"] = max(0, len(lines) - area_h)
            scroll = max(0, min(st.get("scroll", 0), max(0, len(lines) - 1)))
            st["scroll"] = scroll
            for r in range(area_h):
                li = scroll + r
                if li >= len(lines):
                    break
                ln = lines[li].replace("\t", "  ")
                pid = 2
                if any(k in ln for k in ("[FOUND-CRITICAL]", "[CONFIRMED]", "CRITICAL")):
                    pid = 6
                elif any(k in ln for k in ("[FOUND-HIGH]", "HIGH")):
                    pid = 13
                elif any(k in ln for k in ("[INTERESTING]", "[CHAIN]", "[SUSPECTED]")):
                    pid = 7
                elif ln.startswith("[hunt"):
                    pid = 4
                safe_add(self.scr, area_top + r, 1, ln, P(pid), bw - 2)
        elif app.hunt_running:
            safe_add(self.scr, area_top, 2, "Hunting… waiting for the engine stream (first tokens can take a few seconds)", P(4), bw - 4)
        else:
            intro = [
                "ROXX HUNT — evidence-first autonomous hunt driven by the Titanium Protocol.",
                "",
                "  [n] or [/] start a new hunt  —  enter a target domain / URL or a task objective.",
                f"  Engine model : {backend or 'not set — open [2] AI ENGINE to add a key & model'}",
                f"  Prompt file  : {os.path.join(LOG_DIR, 'last_hunt_prompt.md')}",
                f"  Logs         : {LOG_DIR}/hunt-*.log",
                f"  Findings dir : {FINDINGS}/<target>/",
                "",
                "The agent receives: Titanium Protocol + operator profile + target + arsenal/CVE commands,",
                "then runs recon -> hypothesis -> probe -> verify -> chain -> report until it has proof.",
                "Only HIGH/CRITICAL findings are reported. Authorized scope only.",
            ]
            for i, ln in enumerate(intro):
                if area_top + i < y0 + bh - 1:
                    safe_add(self.scr, area_top + i, 2, ln, P(9) if not ln.startswith("  [") else P(4), bw - 4)
            if st.get("last_msg"):
                safe_add(self.scr, min(area_top + len(intro) + 1, y0 + bh - 1), 2, st["last_msg"], P(3), bw - 4)
        self.footer("[n] new hunt  [x] stop  [↑↓ PgUp PgDn] scroll  [1-6] pages  [q] quit")

    def page_account(self, key=None):
        app = self.app
        y0, x0, bh, bw = self.body
        acc = app.account or {}
        self.scr.addnstr(y0, 1, " ACCOUNT — local operator profile · stored in ~/.roxx-slave/account.json"[:bw - 2], bw - 2, P(11))
        if acc.get("name"):
            lines = [
                f"Name        : {acc.get('name', '')}",
                f"Handle      : @{acc.get('handle', '')}",
                f"Email       : {acc.get('email', '—')}",
                f"Operator ID : {acc.get('operatorId', '—')}",
                f"Created     : {acc.get('createdAt', '—')}",
                "Authorization: self-attested — I only test my own accounts and authorized in-scope targets.",
            ]
            self.panel(y0 + 2, 1, min(len(lines) + 2, bh - 3), min(bw - 2, 92), "OPERATOR PROFILE", lines)
            self.scr.addnstr(y0 + min(len(lines) + 3, bh - 2), 2, "[e] edit profile   [d] reset (re-onboard)    — profile is injected into every hunt prompt", bw - 4, P(3))
        else:
            lines = [
                "No operator account yet.",
                "Create one to personalise the console and sign every hunt prompt.",
                "",
                "Fields: Name · Handle · Email (optional).",
                "By saving you confirm: I only test my own accounts and authorized in-scope targets.",
            ]
            self.panel(y0 + 2, 1, min(len(lines) + 2, bh - 3), min(bw - 2, 92), "ONBOARDING — CREATE OPERATOR ACCOUNT", lines)
            self.scr.addnstr(y0 + min(len(lines) + 3, bh - 2), 2, "[Enter] or [n] create operator account", bw - 4, P(4))
        self.footer("[Enter/n] create  [e] edit  [d] reset  [1-6] pages  [q] quit")

    def account_modal(self):
        app = self.app
        acc = app.account or {}
        res = self.modal_input("ACCOUNT · OPERATOR ONBOARDING", [
            ("Name", acc.get("name", ""), False),
            ("Handle", acc.get("handle", ""), False),
            ("Email (optional)", acc.get("email", ""), False),
        ], note="By saving you confirm that you only test your own accounts and explicitly authorized in-scope targets.")
        if res is None:
            return False
        name, handle, email = (x.strip() for x in res)
        if not name:
            app.log("Account not saved — name is required.")
            return False
        handle = re.sub(r"[^A-Za-z0-9_.-]", "", handle) or "operator"
        if not acc.get("operatorId"):
            import hashlib
            acc["operatorId"] = "ROXX-" + hashlib.sha1(f"{name}:{handle}:{time.time()}".encode()).hexdigest()[:10].upper()
            acc["createdAt"] = datetime.now().isoformat(timespec="seconds")
        acc.update({"name": name, "handle": handle, "email": email})
        app.account = acc
        write_json(ACCOUNT_FILE, acc)
        try:
            os.chmod(ACCOUNT_FILE, 0o600)
        except Exception:
            pass
        app.log(f"Operator account saved: {name} (@{handle}) · {acc.get('operatorId')}")
        return True

    def page_logs(self, key=None):
        app = self.app
        st = app.pages[6]
        y0, x0, bh, bw = self.body
        self.scr.addnstr(y0, 1, f" LOGS — {LOG_FILE} "[:bw - 2], bw - 2, P(11))
        self.scr.addnstr(y0 + 1, 1, " [↑↓ PgUp PgDn] scroll  [End] follow tail  [c] clear view", bw - 2, P(3))
        with app.lock:
            lines = list(app.logs)
        area_top = y0 + 2
        area_h = max(1, bh - 3)
        if st.get("follow", True):
            st["scroll"] = max(0, len(lines) - area_h)
        scroll = max(0, min(st.get("scroll", 0), max(0, len(lines) - 1)))
        st["scroll"] = scroll
        for r in range(area_h):
            li = scroll + r
            if li >= len(lines):
                break
            ln = lines[li].replace("\t", "  ")
            pid = 2
            if "[hunt" in ln.lower() or "HUNT" in ln:
                pid = 4
            elif "ERROR" in ln or "error" in ln:
                pid = 6
            elif "saved" in ln or "active" in ln.lower():
                pid = 5
            safe_add(self.scr, area_top + r, 1, ln, P(pid), bw - 2)
        self.footer("[↑↓ PgUp PgDn] scroll  [End] tail  [c] clear view  [1-6] pages  [q] quit")

    # ------------------------------------------------------------------ input
    def handle_page_key(self, ch):
        app = self.app
        if ch in ("1", "2", "3", "4", "5", "6"):
            app.tab = int(ch)
            return "switch"
        if ch == "\t":
            app.tab = app.tab % 6 + 1
            return "switch"
        if ch == "q" or ch == "Q":
            if app.hunt_running:
                app.log("Hunt still running in background thread — press x in HUNT to stop, or q again after finish.")
            return "quit"
        return None

    def page_engine_loop(self):
        app = self.app
        st = app.pages[2]
        while True:
            h, w = self.dims()
            self.draw_chrome()
            self.page_engine()
            self.scr.refresh()
            try:
                ch = self.scr.get_wch()
            except curses.error:
                continue
            act = self.handle_page_key(ch)
            if act == "quit":
                return "quit"
            if act == "switch":
                return None
            if ch == curses.KEY_UP:
                st["idx"] = (st.get("idx", 0) - 1) % len(PROVIDERS)
            elif ch == curses.KEY_DOWN:
                st["idx"] = (st.get("idx", 0) + 1) % len(PROVIDERS)
            elif ch in ("\n", "\r", curses.KEY_ENTER):
                pres = PROVIDERS[st.get("idx", 0)]
                self.engine_edit_modal(pres, app.provider_state(pres))
            elif ch == "s":
                pres = PROVIDERS[st.get("idx", 0)]
                self.set_active_provider(pres)
            elif ch == "r":
                app.refresh()
                app.log("Engine env reloaded from disk.")

    def page_arsenal_loop(self):
        app = self.app
        st = app.pages[3]
        while True:
            self.draw_chrome()
            self.page_arsenal()
            self.scr.refresh()
            try:
                ch = self.scr.get_wch()
            except curses.error:
                continue
            act = self.handle_page_key(ch)
            if act == "quit":
                return "quit"
            if act == "switch":
                return None
            res = st.get("results") or []
            rows = max(1, self.body[2] - 3)
            if ch == curses.KEY_UP:
                st["idx"] = max(0, st.get("idx", 0) - 1)
            elif ch == curses.KEY_DOWN:
                st["idx"] = min(max(0, len(res) - 1), st.get("idx", 0) + 1)
            elif ch == curses.KEY_PPAGE:
                st["idx"] = max(0, st.get("idx", 0) - rows)
            elif ch == curses.KEY_NPAGE:
                st["idx"] = min(max(0, len(res) - 1), st.get("idx", 0) + rows)
            elif ch == curses.KEY_HOME:
                st["idx"] = 0
            elif ch == curses.KEY_END:
                st["idx"] = max(0, len(res) - 1)
            elif ch == "/":
                q = self.modal_input("ARSENAL · SEARCH 10,766 SKILLS", [("Query", st.get("query", ""), False)],
                                     note="Examples: log4j · wordpress sqli · jwt oauth · cwe-79 · titanium-hunt-protocol · workflow recon")
                if q is not None:
                    st["query"] = q[0].strip()
                    st["results"] = app.ars_filter(st["query"])
                    st["idx"] = 0
                    st["top"] = 0
                    app.log(f"Arsenal search '{st['query']}' -> {len(st['results']):,} matches")
            elif ch == "r":
                st["query"] = ""
                st["results"] = app.ars_filter("")
                st["idx"] = 0
                st["top"] = 0
            elif ch == "\x1b":
                if st.get("query"):
                    st["query"] = ""
                    st["results"] = app.ars_filter("")
                    st["idx"] = 0
                    st["top"] = 0
            elif ch in ("\n", "\r", curses.KEY_ENTER):
                if res:
                    e = res[st.get("idx", 0)]
                    act2 = self.modal_preview(e)
                    if act2 and act2[0] == "a":
                        ok, msg = app.activate_skill(act2[1])
                        app.log(msg)
            elif ch == "a":
                if res:
                    ok, msg = app.activate_skill(res[st.get("idx", 0)])
                    app.log(msg)
            elif ch == "h":
                if res:
                    e = res[st.get("idx", 0)]
                    app.hunt_prefill = f"Use skill '{e.get('name')}' ({os.path.join(ARSENAL, e.get('file', ''))}) as the primary playbook. "
                    app.tab = 4
                    return None

    def page_hunt_loop(self):
        app = self.app
        st = app.pages[4]
        if app.hunt_prefill:
            pre = app.hunt_prefill
            app.hunt_prefill = ""
            self.new_hunt_modal(prefill=pre)
        while True:
            self.draw_chrome()
            self.page_hunt()
            self.scr.refresh()
            try:
                ch = self.scr.get_wch()
            except curses.error:
                continue
            act = self.handle_page_key(ch)
            if act == "quit":
                return "quit"
            if act == "switch":
                return None
            lines = app.hunt_tail_lines()
            area_h = max(1, self.body[2] - 3)
            if ch in ("n", "/", "\n", "\r", curses.KEY_ENTER):
                if not app.hunt_running:
                    self.new_hunt_modal()
            elif ch == "x":
                app.stop_hunt()
            elif ch == curses.KEY_UP:
                st["follow"] = False
                st["scroll"] = max(0, st.get("scroll", 0) - 1)
            elif ch == curses.KEY_DOWN:
                st["follow"] = False
                st["scroll"] = min(max(0, len(lines) - 1), st.get("scroll", 0) + 1)
            elif ch == curses.KEY_PPAGE:
                st["follow"] = False
                st["scroll"] = max(0, st.get("scroll", 0) - area_h)
            elif ch == curses.KEY_NPAGE:
                st["follow"] = False
                st["scroll"] = min(max(0, len(lines) - 1), st.get("scroll", 0) + area_h)
            elif ch == curses.KEY_END:
                st["follow"] = True

    def new_hunt_modal(self, prefill=""):
        app = self.app
        res = self.modal_input("HUNT · NEW ENGAGEMENT", [
            ("Target / scope", prefill, False),
            ("Objective (optional)", "", False),
        ], note="Authorized targets only. The engine receives the full Titanium Protocol, loads matching SKILL.md skills, and reports only HIGH/CRITICAL with evidence.")
        if res is None:
            return
        target, objective = res[0].strip(), res[1].strip()
        if target:
            app.pages[4]["last_target"] = target
            app.start_hunt(target, objective)

    def page_account_loop(self):
        app = self.app
        while True:
            self.draw_chrome()
            self.page_account()
            self.scr.refresh()
            try:
                ch = self.scr.get_wch()
            except curses.error:
                continue
            act = self.handle_page_key(ch)
            if act == "quit":
                return "quit"
            if act == "switch":
                return None
            if ch in ("\n", "\r", curses.KEY_ENTER, "n", "e"):
                self.account_modal()
            elif ch == "d":
                if app.account:
                    app.account = {}
                    try:
                        os.remove(ACCOUNT_FILE)
                    except Exception:
                        pass
                    app.log("Operator account reset.")

    def page_logs_loop(self):
        app = self.app
        st = app.pages[6]
        while True:
            self.draw_chrome()
            self.page_logs()
            self.scr.refresh()
            try:
                ch = self.scr.get_wch()
            except curses.error:
                continue
            act = self.handle_page_key(ch)
            if act == "quit":
                return "quit"
            if act == "switch":
                return None
            area_h = max(1, self.body[2] - 3)
            with app.lock:
                n = len(app.logs)
            if ch == curses.KEY_UP:
                st["follow"] = False
                st["scroll"] = max(0, st.get("scroll", 0) - 1)
            elif ch == curses.KEY_DOWN:
                st["follow"] = False
                st["scroll"] = min(max(0, n - 1), st.get("scroll", 0) + 1)
            elif ch == curses.KEY_PPAGE:
                st["follow"] = False
                st["scroll"] = max(0, st.get("scroll", 0) - area_h)
            elif ch == curses.KEY_NPAGE:
                st["follow"] = False
                st["scroll"] = min(max(0, n - 1), st.get("scroll", 0) + area_h)
            elif ch == curses.KEY_END:
                st["follow"] = True
            elif ch == "c":
                st["follow"] = True
                st["scroll"] = 0
                with app.lock:
                    keep = list(app.logs)[-1:]
                    app.logs.clear()
                    app.logs.extend(keep)
            elif ch == "r":
                pass

    def page_dashboard_loop(self):
        app = self.app
        while True:
            self.draw_chrome()
            self.page_dashboard()
            self.scr.refresh()
            try:
                ch = self.scr.get_wch()
            except curses.error:
                continue
            act = self.handle_page_key(ch)
            if act == "quit":
                return "quit"
            if act == "switch":
                return None
            if ch in ("h", "H"):
                app.tab = 4
                return None
            elif ch in ("e", "E"):
                app.tab = 2
                return None
            elif ch in ("a", "A"):
                app.tab = 3
                return None
            elif ch in ("5", "n", "N"):
                app.tab = 5
            elif ch == "r":
                app.refresh()
                app.manifest = None
                app.manifest_err = ""
                app.log("State refreshed from disk.")

    def main(self):
        app = self.app
        app.log(f"ROXX AGENT console started · {os_name()} · engine {'online' if app.opencode_bin else 'OFFLINE'}")
        loops = {1: self.page_dashboard_loop, 2: self.page_engine_loop, 3: self.page_arsenal_loop,
                 4: self.page_hunt_loop, 5: self.page_account_loop, 6: self.page_logs_loop}
        while True:
            res = loops[app.tab]()
            if res == "quit":
                break
        if app.hunt_running:
            app.log("Console closed — hunt continues in background (process detached? no: child is terminated with terminal).")


def main():
    os.makedirs(LOG_DIR, exist_ok=True)
    app = App()

    def wrapped(stdscr):
        init_colors()
        UI(stdscr, app).main()

    try:
        curses.wrapper(wrapped)
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
