#!/bin/sh
IP=$(curl -fsS -m 8 https://api.ipify.org 2>/dev/null || echo no-ip)
TRACE=$(curl -fsS -m 8 https://1.1.1.1/cdn-cgi/trace 2>/dev/null | tr '\n' ' ')
printf 'arch=%s\nexit_ip=%s\ntrace=%s\n' "$(uname -m)" "$IP" "$TRACE" > /www/index.html
echo "exit_ip=$IP trace=$TRACE"
exec httpd -f -p 3000 -h /www
