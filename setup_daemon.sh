#!/bin/bash
set -eu
mkdir -p /etc/docker
cat > /etc/docker/daemon.json <<'JSON'
{
  "registry-mirrors": [
    "https://docker.m.daocloud.io",
    "https://docker.1ms.run",
    "https://hub.rat.dev"
  ],
  "log-driver": "json-file",
  "log-opts": { "max-size": "20m", "max-file": "3" },
  "max-concurrent-downloads": 6
}
JSON
service docker restart >/dev/null 2>&1 || (pkill dockerd || true; sleep 2; nohup dockerd >/var/log/dockerd.log 2>&1 &)
sleep 5
docker info --format 'server={{.ServerVersion}} mirrors={{.RegistryConfig.Mirrors}}' 2>&1
echo '--- pull test ---'
timeout 120 docker pull hello-world 2>&1 | tail -5
