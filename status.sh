#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== flink-submit logs ==="
docker compose logs --no-color flink-submit 2>&1 | tail -25
echo
echo "=== flink jobs ==="
curl -s http://127.0.0.1:8081/jobs/overview | head -c 1200; echo
echo "=== taskmanagers ==="
curl -s http://127.0.0.1:8081/taskmanagers | head -c 600; echo
echo
echo "=== app health ==="
curl -s -m 5 http://127.0.0.1:8000/api/health; echo
echo "=== app logs ==="
docker compose logs --no-color --tail 15 app 2>&1
