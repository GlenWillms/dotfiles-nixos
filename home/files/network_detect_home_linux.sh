#!/bin/bash
# Exits 0 when NOT on home network (ProxyJump applies), 1 when on home network (direct).
# Uses -W for timeout (Linux ping flag).
if ping -c 1 -W 1 "${SSH_HOME_GATEWAY:-192.168.4.1}" >/dev/null 2>&1; then
  exit 1
else
  exit 0
fi
