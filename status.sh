#!/bin/bash
# run hermes agent in docker

set -xe 

docker logs hermes
echo
docker ps | grep hermes
echo
docker exec -it hermes bash

