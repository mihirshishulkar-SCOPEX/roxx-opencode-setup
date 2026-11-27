#!/usr/bin/env bash
# IP ROTATOR - Tor NEWNYM circuit rotator
# Usage: ./ip_rotator.sh [interval_seconds]

INTERVAL=${1:-90}
TOR_CONTROL_PORT=9051
TOR_SOCKS_PORT=9050
COOKIE_PATH="/run/tor/control.authcookie"
LOG_FILE="/var/log/ip_rotator.log"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

get_current_ip() {
  local ip
  ip=$(curl -s --socks5-hostname 127.0.0.1:${TOR_SOCKS_PORT} \
    --connect-timeout 12 --max-time 20 "https://api.ipify.org" 2>/dev/null)
  if [ -z "$ip" ]; then
    ip=$(curl -s --socks5-hostname 127.0.0.1:${TOR_SOCKS_PORT} \
      --connect-timeout 12 --max-time 20 "https://ifconfig.me/ip" 2>/dev/null)
  fi
  echo "${ip:-UNKNOWN}"
}

get_geo() {
  local ip="$1"
  local result
  result=$(curl -s --max-time 10 "https://ipapi.co/${ip}/json/" 2>/dev/null | \
    python3 -c "
import sys, json
try:
    d = json.load(sys.stdin)
    print(d.get('country_name','?') + ' | ' + d.get('city','?') + ' | ' + d.get('org','?'))
except:
    print('unavailable')
" 2>/dev/null)
  echo "${result:-unavailable}"
}

rotate_identity() {
  python3 - 2>&1 <<PYEOF
import socket, sys

cookie_path = "$COOKIE_PATH"
try:
    with open(cookie_path, "rb") as f:
        cookie = f.read().hex()
except Exception as e:
    print("Cookie read error:", e)
    sys.exit(1)

try:
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.settimeout(10)
    s.connect("/run/tor/control")
except Exception:
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        s.settimeout(10)
        s.connect(("127.0.0.1", $TOR_CONTROL_PORT))
    except Exception as e:
        print("Control connect error:", e)
        sys.exit(1)

def send(sock, cmd):
    sock.sendall((cmd + "\r\n").encode())
    return sock.recv(4096).decode().strip()

r1 = send(s, "AUTHENTICATE " + cookie)
r2 = send(s, "SIGNAL NEWNYM")
s.close()
print("AUTH:", r1, "| NEWNYM:", r2)
PYEOF
}

preflight() {
  log "=== IP Rotator Starting | Interval=${INTERVAL}s ==="
  if ! systemctl is-active --quiet tor; then
    log "Tor not active, starting..."
    systemctl start tor
    sleep 8
  fi
  log "Tor: $(systemctl is-active tor) | SOCKS5: :${TOR_SOCKS_PORT} | Control: :${TOR_CONTROL_PORT}"

  # Patch proxychains
  for f in /etc/proxychains4.conf /etc/proxychains.conf; do
    if [ -f "$f" ]; then
      grep -q "socks5.*9050" "$f" || echo "socks5  127.0.0.1 9050" >> "$f"
      sed -i 's/^dynamic_chain/strict_chain/' "$f" 2>/dev/null || true
      log "proxychains patched: $f"
      break
    fi
  done
}

main() {
  preflight

  local rotation=0
  local prev_ip=""
  local new_ip=""

  while true; do
    rotation=$((rotation + 1))
    log "--- Rotation #${rotation} ---"

    # Request new circuit
    RESULT=$(rotate_identity)
    log "Rotate: $RESULT"

    # Wait for circuit to build
    sleep 12

    # Get new IP
    new_ip=$(get_current_ip)

    # If same IP, try once more
    if [ "$new_ip" = "$prev_ip" ] && [ -n "$prev_ip" ]; then
      log "Same IP ($new_ip), requesting again..."
      rotate_identity > /dev/null 2>&1
      sleep 10
      new_ip=$(get_current_ip)
    fi

    if [ "$new_ip" = "UNKNOWN" ]; then
      log "ERROR: Could not resolve exit IP. Circuit may be rebuilding..."
    else
      GEO=$(get_geo "$new_ip")
      log "EXIT IP: ${new_ip}"
      log "GEO    : ${GEO}"
      if [ -n "$prev_ip" ] && [ "$prev_ip" != "$new_ip" ]; then
        log "CHANGED: ${prev_ip} --> ${new_ip}"
      fi
      prev_ip="$new_ip"
    fi

    # Sleep remaining interval
    WAIT=$((INTERVAL - 12))
    log "Next rotation in ${WAIT}s..."
    sleep $WAIT
  done
}

main
