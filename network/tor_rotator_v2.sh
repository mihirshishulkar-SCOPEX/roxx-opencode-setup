#!/bin/bash
COOKIE_FILE="/tmp/tor_data2/control_auth_cookie"
INTERVAL=180

rotate_ip() {
    COOKIE_HEX=$(od -An -tx1 $COOKIE_FILE 2>/dev/null | tr -d ' \n')
    echo -e "AUTHENTICATE $COOKIE_HEX\r\nSIGNAL NEWNYM\r\nQUIT" | nc 127.0.0.1 9051 > /dev/null 2>&1
    sleep 5
    NEW_IP=$(curl -s --socks5-hostname 127.0.0.1:9050 --max-time 10 https://api.ipify.org 2>/dev/null)
    echo "[$(date '+%H:%M:%S')] [ROTATED] New Exit IP: $NEW_IP"
}

echo "[*] TOR ROTATOR V2 STARTED - Cookie auth - Rotating every ${INTERVAL}s"
while true; do
    sleep $INTERVAL
    rotate_ip
done
