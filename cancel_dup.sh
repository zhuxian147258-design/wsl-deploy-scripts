#!/bin/bash
cd "/mnt/c/deep seek/rec"
NEW=$(grep '^FLINK_JOB_ID=' .env | cut -d= -f2)
echo "keep: $NEW"
curl -s http://127.0.0.1:8081/jobs/overview | tr ',' '\n' | grep -E '"jid"|"state"' | paste - - | sed 's/[{"]//g'
echo "--- cancel others ---"
for jid in $(curl -s http://127.0.0.1:8081/jobs/overview | grep -o '"jid":"[0-9a-f]*"' | sed 's/"jid":"//;s/"//'); do
  if [ "$jid" != "$NEW" ]; then
    echo "cancel $jid"
    curl -s -X PATCH "http://127.0.0.1:8081/jobs/$jid?mode=cancel" -o /dev/null -w '  http=%{http_code}\n'
  fi
done
sleep 3
echo "--- jobs now ---"
curl -s http://127.0.0.1:8081/jobs/overview | grep -o '"jid":"[0-9a-f]*"\|"state":"[A-Z]*"'
