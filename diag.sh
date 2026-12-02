#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== ps -a ==="
docker compose ps -a 2>&1
echo "=== inspect exit codes ==="
for c in yingke-jobmanager-1 yingke-taskmanager-1 yingke-kafka-1 yingke-app-1 yingke-mysql-1; do
  echo "--- $c"
  docker inspect -f 'status={{.State.Status}} exit={{.State.ExitCode}} oom={{.State.OOMKilled}} err={{.State.Error}}' "$c" 2>/dev/null || echo "missing"
done
echo "=== jobmanager log tail ==="
docker logs --tail 40 yingke-jobmanager-1 2>&1 | tail -40
echo "=== taskmanager log tail ==="
docker logs --tail 20 yingke-taskmanager-1 2>&1 | tail -20
echo "=== wsl mem ==="
free -m | head -3
echo "=== docker stats snapshot ==="
timeout 5 docker stats --no-stream --format '{{.Name}} {{.MemUsage}}' 2>&1 | head
