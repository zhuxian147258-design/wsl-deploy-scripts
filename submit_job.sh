#!/bin/bash
cd "/mnt/c/deep seek/rec"
docker compose run --rm --no-deps flink-submit 2>&1 | tail -40
echo "=== jobs ==="
curl -s http://127.0.0.1:8081/jobs/overview
echo
