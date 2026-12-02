#!/bin/bash
set -eu
cd "/mnt/c/deep seek/rec"
echo "=== compose config check ==="
docker compose config --quiet && echo "compose config OK"
echo "=== services ==="
docker compose config --services
