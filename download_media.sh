#!/bin/bash
cd "/mnt/c/deep seek/rec"
mkdir -p runtime/media
docker run --rm --network yingke_default \
  -v "/mnt/c/deep seek/rec/runtime/media:/app/runtime/media" \
  -e MYSQL_HOST=mysql -e MYSQL_PORT=3306 -e MYSQL_DATABASE=yingke \
  -e MYSQL_USER=root -e MYSQL_PASSWORD='CHANGE_ME' \
  -e REC_MODE=production -e BUSINESS_BACKEND=mysql -e MEDIA_DIRECTORY=runtime/media \
  yingke-app python -m scripts.download_videos 2>&1 | tail -15
ls -la runtime/media/videos 2>/dev/null | head -5
du -sh runtime/media 2>/dev/null
