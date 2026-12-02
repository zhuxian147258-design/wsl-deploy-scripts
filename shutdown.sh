#!/bin/bash
cd "/mnt/c/deep seek/rec"
echo "=== compose down（保留数据卷） ==="
docker compose down 2>&1 | tail -6
echo "=== 剩余容器 ==="
docker ps -a --format '{{.Names}}\t{{.Status}}' | head -10
echo "=== 数据卷 ==="
docker volume ls --format '{{.Name}}' | grep yingke || echo "（无）"
echo "=== 媒体文件 ==="
ls runtime/media/videos 2>/dev/null | wc -l
