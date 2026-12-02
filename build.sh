#!/bin/bash
cd "/mnt/c/deep seek/rec"
export DOCKER_BUILDKIT=1
echo "=== build start $(date +%H:%M:%S) ==="
docker compose build --progress=plain 2>&1 | tail -60
echo "=== build done $(date +%H:%M:%S) rc=$? ==="
docker images --format '{{.Repository}}:{{.Tag}}  {{.Size}}' | head -20
