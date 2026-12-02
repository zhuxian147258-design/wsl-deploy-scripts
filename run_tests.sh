#!/bin/bash
cd "/mnt/c/deep seek/rec"
# infra/ 不在 app 镜像里（镜像只装运行时），测试 flink SQL 渲染时临时挂进去
docker compose run --rm --no-deps \
  -v "/mnt/c/deep seek/rec/infra:/app/infra:ro" \
  --entrypoint python app -m pytest backend/tests -q 2>&1 | tail -25
