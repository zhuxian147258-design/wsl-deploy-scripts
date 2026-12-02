#!/bin/bash
for u in https://pypi.org/simple/ https://pypi.tuna.tsinghua.edu.cn/simple/ https://repo.maven.apache.org/maven2/ https://maven.aliyun.com/repository/public/ https://mixkit.co/ https://assets.mixkit.co/ ; do
  code=$(curl -s -o /dev/null -m 10 -w '%{http_code}' "$u" || echo ERR)
  echo "$code  $u"
done
echo "--- dockerhub mirror pull check ---"
docker pull -q mysql:8.0 2>&1 | tail -2
