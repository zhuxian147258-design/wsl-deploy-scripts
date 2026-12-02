#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== start mysql ==="
docker compose up -d mysql 2>&1 | tail -3
for i in $(seq 1 60); do
  st=$(docker inspect -f '{{.State.Health.Status}}' yingke-mysql-1 2>/dev/null || echo none)
  echo "mysql health=$st ($i)"
  [ "$st" = "healthy" ] && break
  sleep 3
done
echo "=== schema init ==="
docker compose run --rm mysql-init 2>&1 | tail -15
echo "=== up all ==="
docker compose up -d 2>&1 | tail -20
sleep 20
docker compose ps 2>&1
