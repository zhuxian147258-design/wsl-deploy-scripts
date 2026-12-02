#!/bin/bash
cd "/mnt/c/deep seek/rec"
docker compose run --rm --no-deps flink-submit 2>&1 | grep -E 'Job ID|successfully submitted|ERROR|Could not' | tail -5
for i in $(seq 1 30); do
  j=$(curl -s -m 3 http://127.0.0.1:8081/jobs/overview)
  echo "$j" | head -c 300
  echo
  echo "$j" | grep -q '"state":"RUNNING"' && break
  sleep 4
done
