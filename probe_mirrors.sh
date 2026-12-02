#!/bin/bash
set -u
for u in https://registry-1.docker.io/v2/ https://docker.m.daocloud.io/v2/ https://docker.1ms.run/v2/ https://hub.rat.dev/v2/ https://dockerproxy.net/v2/ https://docker.1panel.live/v2/; do
  code=$(curl -s -o /dev/null -m 8 -w '%{http_code}' "$u" || echo ERR)
  echo "$code  $u"
done
echo "--- dns ---"
getent hosts registry-1.docker.io | head -3
