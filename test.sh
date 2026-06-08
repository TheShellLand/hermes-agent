#!/bin/bash
# run hermes agent in docker

set -xe 

docker rm -f hermes

docker run \
  --name hermes \
  --rm -it \
  -p 9119:9119 \
  -p 8642:8642 \
  --shm-size=4g \
  -v hermes:/opt/data \
  -e HERMES_DASHBOARD=1 \
  -e HERMES_DASHBOARD_HOST=0.0.0.0 \
  -e HERMES_DASHBOARD_INSECURE=1 \
  -e GATEWAY_ALLOW_ALL_USERS=true \
  nousresearch/hermes-agent gateway run

docker logs hermes

docker ps | grep hermes

