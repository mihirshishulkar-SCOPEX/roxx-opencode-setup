#!/bin/bash
LOG=/root/.roxxpool/roxxproxy.log
nohup /home/roxx/tools/roxxproxy/roxxproxy >> "$LOG" 2>&1 &
echo $! > /root/.roxxpool/roxxproxy.pid
echo "[+] roxxproxy started (PID $(cat /root/.roxxpool/roxxproxy.pid))"
echo "[*] Logs: $LOG"
echo "[*] Status: curl http://127.0.0.1:20130/__roxxproxy/status"
