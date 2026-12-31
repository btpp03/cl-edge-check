#!/bin/sh
IP=$(curl -fsS -m 8 https://api.ipify.org 2>&1 || true)
TRACE=$(curl -fsS -m 8 https://1.1.1.1/cdn-cgi/trace 2>&1 | tr '\n' ' ')
GETH=$(curl -fsS -m 8 https://api.github.com 2>&1 | head -c 80 || true)
printf 'arch=%s\nexit_ip=%s\ntrace=%s\ngithub=%s\n' "$(uname -m)" "$IP" "$TRACE" "$GETH" > /www/index.html
echo "PROBE arch=$(uname -m) exit_ip=$IP trace=$TRACE github=$GETH"
exec python3 -m http.server 3000 --directory /www --bind 0.0.0.0
