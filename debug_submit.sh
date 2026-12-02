#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== overview from within network ==="
docker compose exec -T jobmanager curl -s http://jobmanager:8081/overview; echo
echo "=== overview from host ==="
curl -s http://127.0.0.1:8081/overview; echo
echo "=== flink-submit container net check ==="
docker compose run --rm --no-deps --entrypoint bash flink-submit -c 'getent hosts jobmanager; curl -s -o /dev/null -w "http=%{http_code}\n" http://jobmanager:8081/overview; curl -s http://jobmanager:8081/overview | head -c 400' 2>&1 | tail -10
