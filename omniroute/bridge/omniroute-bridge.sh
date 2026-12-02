#!/bin/bash
while true; do
    HOST_IP=$(ip route show default 2>/dev/null | awk '{print $3}')
    if [ -n "$HOST_IP" ]; then
        /usr/bin/socat TCP-LISTEN:20128,fork,reuseaddr TCP:${HOST_IP}:20128
    fi
    sleep 2
done
