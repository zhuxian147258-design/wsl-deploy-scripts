#!/bin/bash
cd "/mnt/c/deep seek/rec"
S=scripts/stack.sh
# 先取消全部旧作业，避免两份作业同时写同一组 stream_* 表
for jid in $(curl -s http://127.0.0.1:8081/jobs/overview | grep -o '"jid":"[0-9a-f]*"' | sed 's/"jid":"//;s/"//'); do
  echo "cancel $jid"; curl -s -X PATCH "http://127.0.0.1:8081/jobs/$jid?mode=cancel" -o /dev/null
done
sleep 5
bash "$S" submit 2>&1 | tail -4
NEW=$(grep '^FLINK_JOB_ID=' .env | cut -d= -f2)
for i in $(seq 1 20); do
  cp=$(curl -s "http://127.0.0.1:8081/jobs/$NEW/checkpoints" | sed -n 's/.*"completed":\([0-9]*\).*/\1/p')
  st=$(curl -s "http://127.0.0.1:8081/jobs/$NEW" | sed -n 's/.*"state":"\([A-Z]*\)".*/\1/p')
  echo "job=$NEW state=$st completed_checkpoints=$cp ($i)"
  [ "${cp:-0}" -ge 1 ] && break
  sleep 6
done
