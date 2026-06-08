#!/bin/bash
# run hermes agent in docker

set -xe 

cat run.sh

docker rm -f hermes >/dev/null || :

docker run -d \
  --name hermes \
  --restart always \
  --network agents \
  -p 81:9119 \
  -p 8642:8642 \
  --shm-size=4g \
  -v hermes:/opt/data \
  -e HERMES_DASHBOARD=1 \
  -e HERMES_DASHBOARD_HOST=0.0.0.0 \
  -e HERMES_DASHBOARD_INSECURE=1 \
  -e GATEWAY_ALLOW_ALL_USERS=true \
  -e API_SERVER_HOST=0.0.0.0 \
  -e API_SERVER_ENABLED=true \
  -e API_SERVER_KEY=`openssl rand -hex 32` \
  nousresearch/hermes-agent gateway run >/dev/null

docker logs hermes
echo
docker ps | grep hermes

