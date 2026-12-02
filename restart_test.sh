#!/bin/bash
cd "/mnt/c/deep seek/rec"
S=scripts/stack.sh
echo "########## down ##########"
bash "$S" down 2>&1 | tail -8
echo "########## up ##########"
bash "$S" up 2>&1 | tail -25
echo "########## verify data ##########"
docker compose exec -T mysql mysql -uroot -pCHANGE_ME -N -B -e "SELECT 'stream_events',COUNT(*) FROM yingke.stream_events UNION ALL SELECT 'features',COUNT(*) FROM yingke.stream_user_item_features UNION ALL SELECT 'users',COUNT(*) FROM yingke.users UNION ALL SELECT 'videos',COUNT(*) FROM yingke.videos;" 2>/dev/null
echo "########## media ##########"
ls runtime/media/videos | wc -l
