#!/bin/sh
IP=$(curl -fsS -m 8 https://api.ipify.org 2>&1 || true)
TRACE=$(curl -fsS -m 8 https://1.1.1.1/cdn-cgi/trace 2>&1 | tr '\n' ' ')
GETH=$(curl -fsS -m 8 https://api.github.com 2>&1 | head -c 60 || true)
MEM_MAX=$(cat /sys/fs/cgroup/memory.max 2>/dev/null || echo n/a)
MEM_CUR=$(cat /sys/fs/cgroup/memory.current 2>/dev/null || echo n/a)
CPU_MAX=$(cat /sys/fs/cgroup/cpu.max 2>/dev/null || echo n/a)
CPUS=$(nproc 2>/dev/null || echo n/a)
DISK=$(df -h / | tail -1 | tr -s ' ' | cut -d' ' -f2,5 || true)
KERNEL=$(uname -a)
printf 'arch=%s\naddr=%s\nexit_ip=%s\ntrace=%s\ngithub=%s\nmem_max=%s\nmem_cur=%s\ncpu_max=%s\nnproc=%s\ndisk=%s\nkernel=%s\n' "$(uname -m)" "$HOSTNAME" "$IP" "$TRACE" "$GETH" "$MEM_MAX" "$MEM_CUR" "$CPU_MAX" "$CPUS" "$DISK" "$KERNEL" > /www/index.html
echo "PROBE exit_ip=$IP mem=$MEM_MAX cpu=$CPU_MAX"
exec python3 -m http.server 3000 --directory /www --bind 0.0.0.0
