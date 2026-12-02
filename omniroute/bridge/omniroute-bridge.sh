#!/bin/bash
while true; do
    HOST_IP=$(ip route show default 2>/dev/null | awk '{print $3}')
    if [ -n "$HOST_IP" ]; then
        TARGET_PORT=""
        for p in 20128 20129; do
            if timeout 1 bash -c "</dev/tcp/${HOST_IP}/${p}" 2>/dev/null; then
                TARGET_PORT="$p"
                break
            fi
        done
        if [ -n "$TARGET_PORT" ]; then
            /usr/bin/socat TCP-LISTEN:20128,fork,reuseaddr TCP:${HOST_IP}:${TARGET_PORT}
        fi
    fi
    sleep 2
done
