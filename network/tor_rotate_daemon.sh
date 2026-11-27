#!/usr/bin/env bash
# Tor circuit rotator daemon — called by systemd tor-rotator.service
# Rotates Tor exit IP every 3 minutes via SIGNAL NEWNYM

INTERVAL=90
SOCKS_PORT=9050
CONTROL_PORT=9051

stamp() { date '+%H:%M:%S'; }
log()   { echo "[$(stamp)] $*"; }

tor_ip() {
  local ip
  for svc in "https://api.ipify.org" "https://ifconfig.me" "https://icanhazip.com"; do
    ip=$(curl -s --socks5-hostname "127.0.0.1:${SOCKS_PORT}" \
         --connect-timeout 12 --max-time 20 "$svc" 2>/dev/null | tr -d '[:space:]')
    [[ -n "$ip" ]] && { echo "$ip"; return; }
  done
  echo "<unreachable>"
}

new_identity() {
  local cookie
  cookie=$(find /run/tor /var/lib/tor -name "control_auth_cookie" 2>/dev/null | head -1)
  if [[ -n "$cookie" ]]; then
    python3 - "$cookie" "$CONTROL_PORT" <<'PYEOF'
import sys, socket, binascii, time
cookie_path, port = sys.argv[1], int(sys.argv[2])
with open(cookie_path, 'rb') as f:
    cookie = binascii.hexlify(f.read()).decode()
s = socket.socket()
s.settimeout(10)
try:
    s.connect(('127.0.0.1', port))
    time.sleep(0.3)
    s.sendall(f'AUTHENTICATE {cookie}\r\n'.encode())
    time.sleep(0.3)
    s.recv(1024)
    s.sendall(b'SIGNAL NEWNYM\r\n')
    time.sleep(0.3)
    resp = s.recv(1024).decode()
    s.close()
    print("OK" if '250' in resp else f"WARN:{resp.strip()}")
except Exception as e:
    print(f"ERR:{e}")
PYEOF
  else
    pkill -HUP -x tor 2>/dev/null && echo "SIGHUP"
  fi
}

# Wait for Tor SOCKS to come up (up to 60s)
log "[*] Waiting for Tor SOCKS on :${SOCKS_PORT}..."
for i in $(seq 1 30); do
  ss -tlnp 2>/dev/null | grep -q ":${SOCKS_PORT}" && break
  sleep 2
done

log "[★] Tor IP Rotator started — interval: ${INTERVAL}s"

prev_ip=$(tor_ip)
log "[✓] Initial Tor exit IP: ${prev_ip}"

n=0
while true; do
  sleep "$INTERVAL"
  ((n++))
  log ""
  log "━━━ Circuit Rotation #${n} ━━━"
  log "[~] Sending NEWNYM signal..."
  result=$(new_identity)
  log "    Reply: ${result}"
  sleep 5
  new_ip=$(tor_ip)
  if [[ "$new_ip" != "$prev_ip" ]]; then
    log "[✓] IP rotated: ${prev_ip} → ${new_ip}"
  else
    log "[~] IP same: ${new_ip} (Tor reused guard — normal)"
  fi
  prev_ip="$new_ip"
  log "[→] Next rotation in ${INTERVAL}s"
done
