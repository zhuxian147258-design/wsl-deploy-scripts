#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== ps -a ==="
docker compose ps -a
echo "=== app inspect ==="
docker inspect -f 'status={{.State.Status}} exit={{.State.ExitCode}} oom={{.State.OOMKilled}} started={{.State.StartedAt}} finished={{.State.FinishedAt}}' yingke-app-1
echo "=== docker restarts ==="
systemctl show docker -p NRestarts -p ActiveEnterTimestamp
echo "=== oom ==="
dmesg | grep -iE 'out of memory|oom-kill|killed process' | tail -5
echo "=== mem ==="
free -m | head -3
echo "=== all containers mem ==="
timeout 10 docker stats --no-stream --format '{{.Name}} {{.MemUsage}} {{.CPUPerc}}' | sort
echo "=== kafka/flink alive? ==="
docker inspect -f 'kafka={{.State.Status}}' yingke-kafka-1
docker inspect -f 'jm={{.State.Status}}' yingke-jobmanager-1
docker inspect -f 'tm={{.State.Status}}' yingke-taskmanager-1
