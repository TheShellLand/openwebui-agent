#!/bin/bash
# run open webui in docker

set -xe

docker pull ghcr.io/open-webui/open-webui 

docker rm -f openwebui >/dev/null

docker run -d \
  --name openwebui \
  --restart always \
  --network agents \
  -p 0.0.0.0:80:8080 \
  -v openwebui:/app/backend/data \
  -e HF_HUB_OFFLINE=1 \
  -e OLLAMA_BASE_URL=http://ollama-agent:11434 \
  ghcr.io/open-webui/open-webui >/dev/null

#docker run -d \
#  --name openwebui \
#  --restart always \
#  --gpus=all \
#  --network agents \
#  --add-host=host.docker.internal:host-gateway \
#  -p 0.0.0.0:80:8080 \
#  -v openwebui:/app/backend/data \
#  -e HF_HUB_OFFLINE=1 \
#  -e OLLAMA_BASE_URL=ollama-agent:11434 \
#  ghcr.io/open-webui/open-webui >/dev/null

docker logs openwebui
echo
docker ps | grep openwebui


