#!/bin/bash
set -u
cd "/mnt/c/deep seek/rec"

echo "=== ensure docker running (no restart) ==="
systemctl start docker
for i in $(seq 1 30); do
  docker info >/dev/null 2>&1 && break
  sleep 2
done
docker info --format 'server={{.ServerVersion}}'

echo "=== compose up ==="
docker compose up -d --remove-orphans 2>&1 | tail -14

echo "=== wait health ==="
for i in $(seq 1 60); do
  k=$(docker inspect -f '{{.State.Health.Status}}' yingke-kafka-1 2>/dev/null || echo none)
  m=$(docker inspect -f '{{.State.Health.Status}}' yingke-mysql-1 2>/dev/null || echo none)
  a=$(docker inspect -f '{{.State.Status}}' yingke-app-1 2>/dev/null || echo none)
  echo "kafka=$k mysql=$m app=$a ($i)"
  [ "$k" = "healthy" ] && [ "$m" = "healthy" ] && [ "$a" = "running" ] && break
  sleep 5
done
docker compose ps
echo "=== flink job ==="
curl -s -m 5 http://127.0.0.1:8081/jobs/overview | head -c 500; echo
