#!/bin/bash
set -u
cd "/mnt/c/deep seek/rec"

echo "=== docker via systemd ==="
systemctl enable --now docker >/dev/null 2>&1 || true
systemctl restart docker
sleep 6
systemctl is-active docker
docker version --format 'server={{.Server.Version}}'

echo "=== compose up ==="
docker compose up -d 2>&1 | tail -12

for i in $(seq 1 40); do
  k=$(docker inspect -f '{{.State.Health.Status}}' yingke-kafka-1 2>/dev/null || echo none)
  m=$(docker inspect -f '{{.State.Health.Status}}' yingke-mysql-1 2>/dev/null || echo none)
  echo "kafka=$k mysql=$m ($i)"
  [ "$k" = "healthy" ] && [ "$m" = "healthy" ] && break
  sleep 5
done

echo "=== wait for flink-submit ==="
for i in $(seq 1 30); do
  s=$(docker inspect -f '{{.State.Status}}' yingke-flink-submit-1 2>/dev/null || echo none)
  echo "flink-submit=$s ($i)"
  [ "$s" = "exited" ] && break
  sleep 5
done
docker compose logs --no-color --tail 15 flink-submit 2>&1
echo "=== jobs ==="
curl -s http://127.0.0.1:8081/jobs/overview; echo
