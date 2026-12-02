#!/bin/bash
cd "/mnt/c/deep seek/rec"
JID=$(grep '^FLINK_JOB_ID=' .env | cut -d= -f2)
echo "job=$JID"
echo "--- checkpoints ---"
curl -s "http://127.0.0.1:8081/jobs/$JID/checkpoints" | head -c 260; echo
echo "--- overview ---"
curl -s "http://127.0.0.1:8081/jobs/overview" | head -c 260; echo
echo "--- stream tables ---"
docker compose exec -T mysql mysql -uroot -pCHANGE_ME -N -B -e "SELECT 'events',COUNT(*) FROM yingke.stream_events UNION ALL SELECT 'features',COUNT(*) FROM yingke.stream_user_item_features UNION ALL SELECT 'hotness',COUNT(*) FROM yingke.stream_item_hotness;" 2>/dev/null
