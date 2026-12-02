#!/bin/bash
# 停掉 systemd 对 docker 的管理，手动启动 dockerd（WSL 下 systemd 会周期性停启 docker.service）
set -u
systemctl stop docker.socket 2>/dev/null || true
systemctl stop docker 2>/dev/null || true
systemctl disable docker.socket 2>/dev/null || true
systemctl disable docker 2>/dev/null || true
systemctl mask docker.service docker.socket 2>/dev/null || true
pkill -x dockerd 2>/dev/null || true
sleep 2
mkdir -p /var/log
nohup /usr/bin/dockerd --host=unix:///var/run/docker.sock >/var/log/dockerd-manual.log 2>&1 &
disown || true
for i in $(seq 1 40); do
  if docker info >/dev/null 2>&1; then
    echo "dockerd ready pid=$(pgrep -x dockerd | head -1) at $(date +%H:%M:%S)"
    break
  fi
  sleep 1
done
docker version --format 'server={{.ServerVersion}}'
