#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== ps ==="
docker ps -a --format '{{.Names}}\t{{.Status}}'
echo "=== jobs ==="
curl -s -m 5 http://127.0.0.1:8081/jobs/overview; echo
echo "=== health ==="
curl -s -m 5 http://127.0.0.1:8000/api/health; echo
